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

  group('AppLinks.forSupport', () {
    test('maps support rows to the right links', () {
      expect(AppLinks.forSupport('Email', 'support@rimabank.ng'), AppLinks.supportMail);
      expect(AppLinks.forSupport('WhatsApp', '+234 916 140 4758'), AppLinks.supportWhatsApp);
      expect(AppLinks.forSupport('Call Us', '+234 916 140 4758'), AppLinks.supportPhone);
      expect(AppLinks.forSupport('Hours', 'Mon-Fri'), isNull);
    });

    test('policy pages are https', () {
      for (final u in [AppLinks.privacyPolicy, AppLinks.terms, AppLinks.deleteAccount]) {
        expect(u.scheme, 'https');
      }
    });
  });
}
