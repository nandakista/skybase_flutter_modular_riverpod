import Flutter
import UIKit
import workmanager_apple

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

    // Register periodic task with BGTaskScheduler
    // This tells iOS about the background task and sets the minimum frequency
    WorkmanagerPlugin.registerPeriodicTask(
      withIdentifier: "stp.app.basecode.iOSBackgroundProcessingTask",
      frequency: NSNumber(value: 15 * 60) // 15 minutes (minimum allowed by iOS)
    )
    
    // Set plugin registrant callback for background isolate
    // This ensures all Flutter plugins are available when the background task runs
    WorkmanagerPlugin.setPluginRegistrantCallback { registry in
        GeneratedPluginRegistrant.register(with: registry)
    }
    
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
