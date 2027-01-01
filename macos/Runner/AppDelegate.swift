import Cocoa
import FlutterMacOS

@main
class AppDelegate: FlutterAppDelegate {
  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return true
  }

  override func application(_ application: NSApplication, open urls: [URL]) {
    for url in urls {
      DesktopLinkBridge.shared.open(url)
    }
  }
}


final class DesktopLinkBridge {
  static let shared = DesktopLinkBridge()

  private var channel: FlutterMethodChannel?
  private var shortcutChannel: FlutterMethodChannel?
  private var pendingLink: String?

  func attach(_ channel: FlutterMethodChannel) {
    self.channel = channel
    channel.setMethodCallHandler { [weak self] call, result in
      if call.method == "getInitialLink" {
        let link = self?.pendingLink
        self?.pendingLink = nil
        result(link)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
    if let pending = pendingLink {
      pendingLink = nil
      channel.invokeMethod("onLink", arguments: pending)
    }
  }

  func attachShortcutChannel(_ channel: FlutterMethodChannel) {
    shortcutChannel = channel
    channel.setMethodCallHandler { call, result in
      if call.method == "setFileIcon",
        let args = call.arguments as? [String: Any],
        let file = args["path"] as? String,
        let icon = args["icon"] as? String,
        let image = NSImage(contentsOfFile: icon) {
        NSWorkspace.shared.setIcon(image, forFile: file)
        result(nil)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
  }

  func open(_ url: URL) {
    let link = url.absoluteString
    if let channel = channel {
      channel.invokeMethod("onLink", arguments: link)
    } else {
      pendingLink = link
    }
  }
}
