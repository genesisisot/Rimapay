import 'package:flutter_test/flutter_test.dart';
import 'package:rimapay/core/config/app_links.dart';
import 'package:rimapay/core/router/app_router.dart';

void main() {
  group('authRedirect', () {
    test('signed-out user can open public routes', () {
      for (final path in ['/splash', '/welcome', '/auth', '/personal-account', '/forgot-password']) {
        expect(authRedirect(path: path, isSignedIn: false), isNull, reason: path);
      }
    });

    test('signed-out user is sent to login from protected routes', () {
      for (final path in ['/home', '/transfer', '/pin-verification', '/security/reset-pin', '/account-details', '/receipt']) {
        expect(authRedirect(path: path, isSignedIn: false), '/auth?mode=login', reason: path);
      }
    });

    test('signed-in user can open protected routes', () {
      expect(authRedirect(path: '/home', isSignedIn: true), isNull);
      expect(authRedirect(path: '/transfer', isSignedIn: true), isNull);
    });
  });

  group('AppLinks.forSupportDetail', () {
    test('maps support details to the right links', () {
      expect(AppLinks.forSupportDetail('support@rimamfb.ng'), AppLinks.supportMail);
      expect(AppLinks.forSupportDetail('+234 800 746 2729'), AppLinks.supportWhatsApp);
      expect(AppLinks.forSupportDetail('0800-RIMAPAY (0800-7462729)'), AppLinks.supportPhone);
      expect(AppLinks.forSupportDetail('Mon-Fri'), isNull);
    });

    test('policy pages are https', () {
      for (final u in [AppLinks.privacyPolicy, AppLinks.terms, AppLinks.deleteAccount]) {
        expect(u.scheme, 'https');
      }
    });
  });
}
