import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}

let controller = window?.rootViewController as! FlutterViewController
let channel = FlutterMethodChannel(name: "com.maksim.football/channel", binaryMessenger: controller.binaryMessenger)

channel.setMethodCallHandler { call, result in
  if call.method == "saveMatch" {
    guard let args = call.arguments as? [String: Any],
          let homeTeam = args["homeTeam"] as? String,
          let awayTeam = args["awayTeam"] as? String,
          let matchTimeStr = args["matchTime"] as? String,
          let matchTime = ISO8601DateFormatter().date(from: matchTimeStr) else {
      result(FlutterError(code: "INVALID_ARGUMENTS", message: "Missing match data", details: nil))
      return
    }

    let match = MatchData(homeTeam: homeTeam, awayTeam: awayTeam, matchTime: matchTime)
    let containerURL = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: "group.com.maksim.football")
    let fileURL = containerURL?.appendingPathComponent("match.json")

    if let data = try? JSONEncoder().encode(match) {
      try? data.write(to: fileURL!)
      result(nil)
    } else {
      result(FlutterError(code: "WRITE_FAILED", message: "Failed to write match data", details: nil))
    }
  }
}
