import Foundation
import AVFoundation

class AudioRecorder {

    private var audioEngine: AVAudioEngine!
    private var audioFile: AVAudioFile?
    private let inputNode: AVAudioInputNode

    enum RecordingError: Error {
        case fileCreationError
        case recordingStartError
    }

    init() {
        // Initialize audioEngine and inputNode here to avoid force unwrapping later
        self.audioEngine = AVAudioEngine()
        self.inputNode = audioEngine.inputNode
    }

    func startRecording() throws {
        // Stop and reset the engine before starting
        if audioEngine.isRunning {
            audioEngine.stop()
            audioEngine.reset()
        }

        let recordingFormat = inputNode.outputFormat(forBus: 0)

        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let fileName = "recording-\(Date().timeIntervalSince1970).m4a"
        let audioFileURL = documentsPath.appendingPathComponent(fileName)

        do {
            audioFile = try AVAudioFile(forWriting: audioFileURL, settings: recordingFormat.settings)
        } catch {
            throw RecordingError.fileCreationError
        }

        inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { (buffer, when) in
            do {
                try self.audioFile?.write(from: buffer)
            } catch {
                // This is happening in a background thread, so a simple print is often the best we can do.
                print("Error writing buffer to file: \(error)")
            }
        }

        do {
            try audioEngine.start()
        } catch {
            throw RecordingError.recordingStartError
        }
    }

    func stopRecording() {
        if audioEngine.isRunning {
            audioEngine.stop()
            inputNode.removeTap(onBus: 0)
            audioFile = nil // This implicitly closes the file
        }
    }
}
