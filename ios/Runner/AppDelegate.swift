import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

    // Register the DeviceInfoPlugin
        if let controller = window?.rootViewController as? FlutterViewController {
          let channel = FlutterMethodChannel(
            name: "com.example.facerecognition_flutter/device_info",
            binaryMessenger: controller.binaryMessenger
          )
          channel.setMethodCallHandler { call, result in
            if call.method == "getDeviceId" {
              self.handleDeviceIdRequest(result: result)
            } else {
              result(FlutterMethodNotImplemented)
            }
          }
        }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func handleDeviceIdRequest(result: FlutterResult) {
      if let identifierForVendor = UIDevice.current.identifierForVendor?.uuidString {
        result(identifierForVendor)
      } else {
        result("unknown_ios_id")
      }
    }

}
