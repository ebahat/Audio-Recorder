# Build and Run Instructions for MeetingRecorder

You have all the necessary source code files. Follow these steps to create an Xcode project, build, and run the application.

## 1. Create a New Xcode Project

1.  Open Xcode.
2.  Go to **File > New > Project...**.
3.  In the template selector, choose the **macOS** tab, and select the **App** template. Click **Next**.
4.  For the **Product Name**, enter `MeetingRecorder`.
5.  For **Interface**, choose **Storyboard**.
6.  For **Life Cycle**, choose **AppKit App Delegate**.
7.  For **Language**, choose **Swift**.
8.  Make sure **Use Core Data** is **unchecked**.
9.  Click **Next**, choose a location to save your project, and click **Create**.

## 2. Prepare the Project

1.  In the Project Navigator (the left-hand pane), you will see a folder named `MeetingRecorder`.
2.  Xcode creates some default files we don't need. Select and delete the following files. When prompted, choose **Move to Trash**.
    *   `AppDelegate.swift` (we have our own)
    *   `ViewController.swift`
    *   `Main.storyboard`
    *   `Assets.xcassets`

## 3. Add the Generated Files

1.  Now, you need to add the files that were generated. You can find them in the `MeetingRecorder` directory in your repository.
2.  Drag the following files from your Finder into the `MeetingRecorder` folder in the Xcode Project Navigator:
    *   `main.swift`
    *   `AppDelegate.swift`
    *   `AudioRecorder.swift`
3.  When you drop the files, a dialog will appear. Make sure **Copy items if needed** is checked, and that `MeetingRecorder` is added to the targets. Click **Finish**.

## 4. Configure the `Info.plist`

1.  Xcode created its own `Info.plist` file. We need to replace its contents with the one we generated.
2.  In the Project Navigator, find the `Info.plist` file.
3.  Right-click on it and choose **Open As > Source Code**.
4.  Delete all the content in the file.
5.  Open the `MeetingRecorder/Info.plist` file that was generated, copy its content, and paste it into the `Info.plist` file in Xcode.

## 5. Build and Run

1.  You are now ready to build and run the application.
2.  Click the **Play** button in the top-left corner of the Xcode window (or press **Cmd+R**).
3.  The application should compile and run. You won't see a window or a Dock icon (because of the `LSUIElement` setting in `Info.plist`). Instead, a new microphone icon will appear in your menu bar.

## 6. Using the Application

1.  Click the microphone icon in the menu bar.
2.  Select **Start Recording**. The first time you do this, macOS will prompt you for microphone access. You must grant permission for the app to work.
3.  A recording will start. The file will be saved in your **Documents** folder with a name like `recording-1678886400.12345.m4a`.
4.  Click the icon again and select **Stop Recording** to finish.
5.  Select **Quit** to close the application.

## Important Notes

*   **System Audio:** This version of the application **only records from the microphone**. It does not capture system audio (the output from other applications like Zoom or Teams). Capturing system audio on macOS is a complex task that typically requires installing a virtual audio device.
*   **Global Keyboard Shortcuts:** The keyboard shortcuts (`r`, `s`, `q`) only work when the menu is open. Implementing true global keyboard shortcuts that work from any application is a more advanced topic not covered in this initial version.

---
This concludes the setup. You should now have a functional menu bar application for recording microphone audio.
