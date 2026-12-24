import Flutter
import UIKit

@_silgen_name("isar_get_error")
private func isar_get_error(_ err: UInt32) -> UnsafeMutablePointer<CChar>?

public class IsarFlutterLibsPlugin: NSObject, FlutterPlugin {
    public static func register(with registrar: FlutterPluginRegistrar) {
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        result(nil)
    }

    public func dummyMethodToEnforceBundling() {
        // dummy calls to prevent tree shaking
        _ = isar_get_error(0)
    }
}
