import 'package:url_launcher/url_launcher.dart';

/// Public policy pages and support contacts (Play Store requires the policy
/// pages to be reachable from inside the app).
class AppLinks {
  AppLinks._();

  static const String _site = 'https://rimapay.vercel.app';
  static final Uri privacyPolicy = Uri.parse('$_site/privacy');
  static final Uri terms = Uri.parse('$_site/terms');
  static final Uri deleteAccount = Uri.parse('$_site/delete-account');

  static const String supportEmail = 'support@rimabank.ng';
  static final Uri supportPhone = Uri.parse('tel:+2349161404758');
  static final Uri supportWhatsApp = Uri.parse('https://wa.me/2349161404758');
  static final Uri supportMail = Uri.parse('mailto:$supportEmail');

  /// Maps a support row (title as shown, e.g. "WhatsApp", and its detail)
  /// to the link that opens it.
  static Uri? forSupport(String title, String detail) {
    if (detail.contains('@')) return supportMail;
    if (title.toLowerCase().contains('whatsapp')) return supportWhatsApp;
    if (detail.startsWith('+234')) return supportPhone;
    return null;
  }

  /// Opens [uri] outside the app (browser, dialler, mail, WhatsApp).
  static Future<bool> open(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }
}
