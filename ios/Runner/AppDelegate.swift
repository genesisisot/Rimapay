import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  /// Opaque cover that hides account data in the app switcher snapshot and
  /// while the screen is being recorded, mirrored or AirPlayed (the iOS
  /// counterpart of Android's FLAG_SECURE; iOS has no API to block a
  /// still screenshot).
  private var privacyCover: UIView?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    NotificationCenter.default.addObserver(
      self,
      selector: #selector(screenCaptureChanged),
      name: UIScreen.capturedDidChangeNotification,
      object: nil
    )
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  override func applicationWillResignActive(_ application: UIApplication) {
    showPrivacyCover()
    super.applicationWillResignActive(application)
  }

  override func applicationDidBecomeActive(_ application: UIApplication) {
    super.applicationDidBecomeActive(application)
    updateCoverForCapture()
  }

  @objc private func screenCaptureChanged() {
    updateCoverForCapture()
  }

  private func updateCoverForCapture() {
    let captured = window?.screen.isCaptured ?? false
    if captured || UIApplication.shared.applicationState != .active {
      showPrivacyCover()
    } else {
      hidePrivacyCover()
    }
  }

  private func showPrivacyCover() {
    guard privacyCover == nil, let window = window else { return }
    let cover = UIView(frame: window.bounds)
    cover.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    cover.backgroundColor = .systemBackground

    let label = UILabel()
    label.text = "Rima MFB"
    label.font = .systemFont(ofSize: 24, weight: .semibold)
    label.textColor = .label
    label.translatesAutoresizingMaskIntoConstraints = false
    cover.addSubview(label)
    NSLayoutConstraint.activate([
      label.centerXAnchor.constraint(equalTo: cover.centerXAnchor),
      label.centerYAnchor.constraint(equalTo: cover.centerYAnchor),
    ])

    window.addSubview(cover)
    privacyCover = cover
  }

  private func hidePrivacyCover() {
    privacyCover?.removeFromSuperview()
    privacyCover = nil
  }
}
