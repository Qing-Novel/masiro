import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    DesktopLinkBridge.shared.attach(
      FlutterMethodChannel(
        name: "com.qingnovel.masiro/desktop_link",
        binaryMessenger: flutterViewController.engine.binaryMessenger
      )
    )
    DesktopLinkBridge.shared.attachShortcutChannel(
      FlutterMethodChannel(
        name: "com.qingnovel.masiro/desktop_shortcut",
        binaryMessenger: flutterViewController.engine.binaryMessenger
      )
    )
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
