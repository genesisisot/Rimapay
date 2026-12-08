import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/storage_service.dart';
import '../../l10n/generated/app_localizations.g.dart' show AppL10n, lookupAppL10n;
import 'language_provider.dart';
import '../services/biometric_service.dart';
import '../network/dio_client.dart';
import '../services/secure_store.dart';
import '../../features/auth/data/auth_api_service.dart';
import '../../features/auth/data/auth_dtos.dart';
import '../network/api_response.dart';
import '../../features/profile/data/profile_api_service.dart';
import '../../features/profile/data/accounts_api_service.dart';

enum TierLevel { tier0, tier1, tier2, tier3 }
enum AccountType { underbanking, basic, premium, business }

class User {
  final String id;
  final String email;
  final String? firstName;
  final String? lastName;
  final String? phoneNumber;
  final AccountType accountType;
  final TierLevel tierLevel;
  final bool isVerified;
  final bool bvnVerified;
  final double balance;
  final String? profileImageUrl;
  final bool hasBiometricEnabled; // ADDED: Biometric support
  final String? accountNumber;
  
  User({
    required this.id,
    required this.email,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    required this.accountType,
    required this.tierLevel,
    required this.isVerified,
    required this.bvnVerified,
    this.balance = 0.0,
    this.profileImageUrl,
    this.hasBiometricEnabled = false, // ADDED: Default to false
    this.accountNumber,
  });
  
  String get displayName {
    if (firstName != null && lastName != null) {
      return '$firstName $lastName';
    }
    if (firstName != null) return firstName!;
    if (lastName != null) return lastName!;
    return email.split('@').first;
  }
  
  String get initials {
    if (firstName != null && lastName != null) {
      return '${firstName![0]}${lastName![0]}'.toUpperCase();
    }
    if (firstName != null) return firstName![0].toUpperCase();
    return email[0].toUpperCase();
  }
  
  String get formattedBalance => '₦${NumberFormat('#,##0.00').format(balance)}';
  
  Map<String, String> get tierLimits {
    switch (tierLevel) {
      case TierLevel.tier0:
        return {
          'daily': '₦5,000',
          'monthly': '₦20,000',
        };
      case TierLevel.tier1:
        return {
          'daily': '₦50,000',
          'monthly': '₦200,000',
        };
      case TierLevel.tier2:
        return {
          'daily': '₦200,000',
          'monthly': '₦1,000,000',
        };
      case TierLevel.tier3:
        return {
          'daily': '₦5,000,000',
          'monthly': '₦20,000,000',
        };
    }
  }
  
  String get tierName {
    switch (tierLevel) {
      case TierLevel.tier0:
        return 'Underbanking Account';
      case TierLevel.tier1:
        return 'Basic Tier';
      case TierLevel.tier2:
        return 'Standard Tier';
      case TierLevel.tier3:
        return 'Premium Tier';
    }
  }
  
  User copyWith({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    AccountType? accountType,
    TierLevel? tierLevel,
    bool? isVerified,
    bool? bvnVerified,
    double? balance,
    String? profileImageUrl,
    bool? hasBiometricEnabled,
    String? accountNumber,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      accountType: accountType ?? this.accountType,
      tierLevel: tierLevel ?? this.tierLevel,
      isVerified: isVerified ?? this.isVerified,
      bvnVerified: bvnVerified ?? this.bvnVerified,
      balance: balance ?? this.balance,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      hasBiometricEnabled: hasBiometricEnabled ?? this.hasBiometricEnabled,
      accountNumber: accountNumber ?? this.accountNumber,
    );
  }

  // ADDED: Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'accountType': accountType.toString(),
      'tierLevel': tierLevel.toString(),
      'isVerified': isVerified,
      'bvnVerified': bvnVerified,
      'balance': balance,
      'profileImageUrl': profileImageUrl,
      'hasBiometricEnabled': hasBiometricEnabled,
      'accountNumber': accountNumber,
    };
  }

  // ADDED: Create from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      phoneNumber: json['phoneNumber'],
      accountType: AccountType.values.firstWhere(
        (e) => e.toString() == json['accountType'],
        orElse: () => AccountType.basic,
      ),
      tierLevel: TierLevel.values.firstWhere(
        (e) => e.toString() == json['tierLevel'],
        orElse: () => TierLevel.tier1,
      ),
      isVerified: json['isVerified'] ?? false,
      bvnVerified: json['bvnVerified'] ?? false,
      balance: (json['balance'] ?? 0.0).toDouble(),
      profileImageUrl: json['profileImageUrl'],
      hasBiometricEnabled: json['hasBiometricEnabled'] ?? false,
      accountNumber: json['accountNumber'],
    );
  }
}

class AuthProvider extends ChangeNotifier {
  /// User-facing strings in the language the user picked. Providers have no
  /// BuildContext, so look the saved language up directly.
  static Future<AppL10n> _t() async =>
      lookupAppL10n(Locale(await LanguageNotifier.readSavedLanguageCode()));

  /// When the balance was last confirmed by the server (shown on Home).
  DateTime? _lastBalanceUpdate;
  DateTime? get lastBalanceUpdate => _lastBalanceUpdate;

  User? _user;
  bool _isLoading = false;
  String? _error;
  String? _errorMessage; // ADDED: For biometric errors
  bool _profileFetched = false;
  bool _pinCreated = true;
  bool _isFetchingBalance = false;
  
  User? get user => _user;
  User? get currentUser => _user; // ADDED: Alias for compatibility
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get errorMessage => _errorMessage; // ADDED: For biometric errors
  bool get profileFetched => _profileFetched;
  bool get pinCreated => _pinCreated;
  bool get isFetchingBalance => _isFetchingBalance;
  
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      // Check if user is stored locally
      final userData = await StorageService.getUser();
      if (userData != null) {
        _user = userData;
        unawaited(fetchAccounts());
      }
    } catch (e) {
      debugPrint('AuthProvider: $e');
      _error = (await _t()).errGeneric;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      // Mock user data
      _user = User(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        firstName: 'John',
        lastName: 'Doe',
        phoneNumber: '+2348123456789',
        accountType: AccountType.basic,
        tierLevel: TierLevel.tier1,
        isVerified: true,
        bvnVerified: true,
        balance: 125450.75,
        hasBiometricEnabled: false, // ADDED: Default biometric state
      );
      
      await StorageService.saveUser(_user!);
      return true;
    } catch (e) {
      debugPrint('AuthProvider: $e');
      _error = (await _t()).errGeneric;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  /// Real login against the RIMA Identity API (`POST /api/auth/login`).
  /// Supply phoneNumber OR email plus the password the user set during
  /// onboarding. On success the access/refresh tokens and user are persisted.
  Future<bool> loginWithCredentials({
    String? phoneNumber,
    String? email,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final deviceId = await StorageService.getDeviceId();
      final res = await AuthApiService().login(LoginRequest(
        phoneNumber: phoneNumber,
        email: email,
        password: password,
        deviceId: deviceId,
      ));
      if (res.isSuccess && res.data != null) {
        final d = res.data!;
        await StorageService.saveTokens(
          accessToken: d.token,
          refreshToken: d.refreshToken,
        );
        _pinCreated = d.pinCreated;
        _user = User(
          id: d.userId ?? '',
          email: d.email ?? (email ?? ''),
          firstName: d.firstName,
          lastName: d.lastName,
          phoneNumber: phoneNumber,
          accountType: AccountType.basic,
          tierLevel: TierLevel.tier1,
          isVerified: d.emailConfirmed,
          bvnVerified: false,
        );
        await StorageService.saveUser(_user!);
        if (await SecureStore.isBiometricLoginEnabled()) {
          await SecureStore.saveBiometricUser(_user!.toJson());
        }
        unawaited(fetchAccounts());
        return true;
      }
      _error = res.errorMessage ?? 'Login failed. Please try again.';
      return false;
    } catch (e) {
      debugPrint('AuthProvider: $e');
      _error = (await _t()).errGeneric;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Fetches real account balance + account number from Accounts API.
  ///
  /// Pass [silent] for background refreshes (polling, app-resume,
  /// pull-to-refresh) so the balance shimmer isn't flashed on every tick —
  /// the balance simply updates in place when it changes.
  Future<void> fetchAccounts({bool silent = false}) async {
    if (!silent) {
      _isFetchingBalance = true;
      notifyListeners();
    }
    try {
      final accounts = await AccountsApiService().getAllAccounts();
      if (accounts.isNotEmpty && _user != null) {
        final acct = accounts.first;
        final changed = acct.balance != _user!.balance ||
            acct.accountNumber != _user!.accountNumber;
        _user = _user!.copyWith(
          balance: acct.balance,
          accountNumber: acct.accountNumber,
        );
        await StorageService.saveUser(_user!);
        _lastBalanceUpdate = DateTime.now();
        if (silent && changed) notifyListeners();
      }
    } finally {
      if (!silent) {
        _isFetchingBalance = false;
        notifyListeners();
      }
    }
  }

  /// POST /api/auth/forgot-password — request a password reset code by email or phone.
  /// Returns the response message string (e.g. face-verification prompt) on success, null on failure.
  Future<String?> forgotPassword({String? email, String? phoneNumber}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final res = await AuthApiService().forgotPassword(
        email: email,
        phoneNumber: phoneNumber,
      );
      if (res.isSuccess) return res.data;
      _error = res.errorMessage;
      return null;
    } catch (e) {
      debugPrint('AuthProvider: $e');
      _error = (await _t()).errGeneric;
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// POST /api/auth/verify-face-reset — second step of password reset.
  /// Returns a new session token on success (for use with reset-password), null on failure.
  Future<String?> verifyFaceReset({
    required String sessionToken,
    required String faceImage,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final res = await AuthApiService().verifyFaceReset(
        VerifyFaceResetRequest(sessionToken: sessionToken, faceImage: faceImage),
      );
      if (res.isSuccess) return res.data;
      _error = res.errorMessage;
      return null;
    } catch (e) {
      debugPrint('AuthProvider: $e');
      _error = (await _t()).errGeneric;
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// POST /api/auth/reset-password — set a new password using the reset code + session token.
  Future<bool> resetPassword({
    required String sessionToken,
    required String resetCode,
    required String newPassword,
    required String confirmPassword,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final res = await AuthApiService().resetPassword(ResetPasswordRequest(
        sessionToken: sessionToken,
        resetCode: resetCode,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
      ));
      if (res.isSuccess) return true;
      _error = res.errorMessage ?? 'Could not reset password.';
      return false;
    } catch (e) {
      debugPrint('AuthProvider: $e');
      _error = (await _t()).errGeneric;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// GET /api/auth/verify-email — confirm an email address with its token.
  Future<bool> verifyEmail({
    required String token,
    required String email,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final res = await AuthApiService().verifyEmail(token: token, email: email);
      if (res.isSuccess) return true;
      _error = res.errorMessage ?? 'Could not verify email.';
      return false;
    } catch (e) {
      debugPrint('AuthProvider: $e');
      _error = (await _t()).errGeneric;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register(String email, String password, String firstName, String lastName, String phoneNumber) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      _user = User(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        firstName: firstName,
        lastName: lastName,
        phoneNumber: phoneNumber,
        accountType: AccountType.basic,
        tierLevel: TierLevel.tier1,
        isVerified: false,
        bvnVerified: false,
        balance: 0.0,
        hasBiometricEnabled: false, // ADDED: Default biometric state
      );
      
      await StorageService.saveUser(_user!);
      return true;
    } catch (e) {
      debugPrint('AuthProvider: $e');
      _error = (await _t()).errGeneric;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void setUnderbankingUser() {
    _user = User(
      id: 'underbanking_user',
      email: 'underbanking@rimapay.com',
      firstName: 'Guest',
      lastName: 'User',
      accountType: AccountType.underbanking,
      tierLevel: TierLevel.tier0,
      isVerified: false,
      bvnVerified: false,
      balance: 0.0,
      hasBiometricEnabled: false, // ADDED: Default biometric state
    );
    StorageService.saveUser(_user!);
    notifyListeners();
  }
  
  /// Save user data directly from onboarding (bypasses login).
  Future<void> saveOnboardingUser({
    required String phoneNumber,
    String? firstName,
    String? lastName,
    String? email,
    String? accountNumber,
    String? identityUserId,
  }) async {
    _user = User(
      id: identityUserId ?? phoneNumber,
      email: email ?? '',
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneNumber,
      accountType: AccountType.basic,
      tierLevel: TierLevel.tier1,
      isVerified: true,
      bvnVerified: true,
      accountNumber: accountNumber,
    );
    await StorageService.saveUser(_user!);
    notifyListeners();
  }

  void setPinCreated() {
    _pinCreated = true;
  }

  /// Signs out. The session is revoked on the server and the tokens wiped,
  /// unless biometric login is on (mobile only): fingerprint login works by
  /// reusing the saved refresh token, so only that token survives (in the
  /// OS keystore); the access token is always dropped.
  ///
  /// [wipeAll] (account deletion) also clears the refresh token and every
  /// biometric secret, whatever the biometric setting.
  Future<void> logout({bool wipeAll = false}) async {
    final keepForBiometrics = !wipeAll &&
        !kIsWeb && await SecureStore.isBiometricLoginEnabled();
    if (keepForBiometrics) {
      await StorageService.clearAccessToken();
    } else {
      try {
        await AuthApiService().logout().timeout(const Duration(seconds: 5));
      } catch (_) {
        // Best effort: the local tokens are wiped either way.
      }
      await StorageService.clearTokens();
    }
    _user = null;
    _error = null;
    _errorMessage = null; // ADDED: Clear biometric errors
    _pinCreated = true;
    await StorageService.clearUser();
    notifyListeners();
  }

  /// Biometric login: once the fingerprint check has passed, restores the
  /// last signed-in user and refreshes the saved session — no password needed.
  Future<bool> loginWithBiometrics() async {
    _error = null;
    final snapshot = await SecureStore.getBiometricUser();
    final refresh = await StorageService.getRefreshToken();
    if (snapshot == null || refresh == null || refresh.isEmpty) {
      _error = (await _t()).errBioNeedsPassword;
      return false;
    }

    _isLoading = true;
    notifyListeners();
    try {
      final ok = await DioClient.instance.refreshSession();
      if (!ok) {
        _error = (await _t()).errSessionExpired;
        return false;
      }
      _user = User.fromJson(snapshot);
      _pinCreated = true;
      await StorageService.saveUser(_user!);
      unawaited(fetchAccounts());
      return true;
    } catch (_) {
      _error = (await _t()).errBioLoginFailed;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// DELETE /api/auth/delete-account
  Future<ApiResponse<void>> deleteAccount() async {
    final res = await AuthApiService().deleteAccount();
    if (res.isSuccess) {
      await SecureStore.setBiometricLogin(false);
      await SecureStore.setBiometricTxn(false);
      await logout(wipeAll: true);
    }
    return res;
  }

  /// Fetches the user's profile details from the Profile API and updates
  /// the stored [User] with the real name (fixes existing users who
  /// onboarded before the name-propagation fix).
  Future<void> fetchProfileFromApi() async {
    if (_profileFetched || _user == null) return;
    _profileFetched = true;
    try {
      final profile = await ProfileApiService().getMyProfile();
      if (profile != null) {
        _user = _user!.copyWith(
          firstName: profile.firstName ?? _user!.firstName,
          lastName: profile.lastName ?? _user!.lastName,
          profileImageUrl: profile.profilePictureUrl ?? _user!.profileImageUrl,
        );
        await StorageService.saveUser(_user!);
        notifyListeners();
      }
    } catch (_) {
      // Silently ignore – the dashboard will show "User" as fallback.
    }
  }
  
  void updateBalance(double newBalance) {
    if (_user != null) {
      _user = _user!.copyWith(balance: newBalance);
      StorageService.saveUser(_user!);
      notifyListeners();
    }
  }
  
  void updateTier(TierLevel newTier) {
    if (_user != null) {
      _user = _user!.copyWith(tierLevel: newTier);
      StorageService.saveUser(_user!);
      notifyListeners();
    }
  }
  
  void updateProfile({
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? profileImageUrl,
  }) {
    if (_user != null) {
      _user = _user!.copyWith(
        firstName: firstName,
        lastName: lastName,
        phoneNumber: phoneNumber,
        profileImageUrl: profileImageUrl,
      );
      StorageService.saveUser(_user!);
      notifyListeners();
    }
  }

  // ADDED: Enable biometric authentication
  Future<bool> enableBiometric() async {
    if (_user == null) {
      _errorMessage = (await _t()).errSessionExpired;
      return false;
    }

    _errorMessage = null;
    notifyListeners();

    try {
      // Check if biometric is available
      final isAvailable = await BiometricService.isAvailable();
      if (!isAvailable) {
        _errorMessage = (await _t()).errBioUnavailable;
        notifyListeners();
        return false;
      }

      // Check if biometric is enabled/enrolled
      final isEnabled = await BiometricService.isEnabled();
      if (!isEnabled) {
        _errorMessage = (await _t()).errBioNotEnrolled;
        notifyListeners();
        return false;
      }

      // Test biometric authentication
      final result = await BiometricService.authenticateForLogin();
      
      if (result == AuthResult.success) {
        _user = _user!.copyWith(hasBiometricEnabled: true);
        await StorageService.saveUser(_user!);
        notifyListeners();
        return true;
      } else {
        _errorMessage = BiometricService.getAuthResultMessage(result);
        notifyListeners();
        return false;
      }
    } catch (e) {
      debugPrint('enableBiometric: $e');
      _errorMessage = (await _t()).errBioToggleFailed;
      notifyListeners();
      return false;
    }
  }

  // ADDED: Disable biometric authentication
  Future<bool> disableBiometric() async {
    if (_user == null) {
      _errorMessage = (await _t()).errSessionExpired;
      return false;
    }

    try {
      _user = _user!.copyWith(hasBiometricEnabled: false);
      await StorageService.saveUser(_user!);
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('disableBiometric: $e');
      _errorMessage = (await _t()).errBioToggleFailed;
      notifyListeners();
      return false;
    }
  }

  // ADDED: Toggle biometric authentication
  Future<bool> toggleBiometric(bool enable) async {
    if (enable) {
      return await enableBiometric();
    } else {
      return await disableBiometric();
    }
  }

  // ADDED: Check if user can use biometric login
  Future<bool> canUseBiometricLogin() async {
    if (_user == null || !_user!.hasBiometricEnabled) {
      return false;
    }

    try {
      final isAvailable = await BiometricService.isAvailable();
      final isEnabled = await BiometricService.isEnabled();
      return isAvailable && isEnabled;
    } catch (e) {
      return false;
    }
  }

  // ADDED: Biometric login
  Future<bool> biometricLogin() async {
    if (!await canUseBiometricLogin()) {
      _errorMessage = (await _t()).errBioUnavailable;
      notifyListeners();
      return false;
    }

    try {
      final result = await BiometricService.authenticateForLogin();
      
      if (result == AuthResult.success) {
        // User is already loaded, just return success
        return true;
      } else {
        _errorMessage = BiometricService.getAuthResultMessage(result);
        notifyListeners();
        return false;
      }
    } catch (e) {
      debugPrint('biometricLogin: $e');
      _errorMessage = (await _t()).errBioLoginFailed;
      notifyListeners();
      return false;
    }
  }

  // ADDED: Clear error messages
  void clearError() {
    _error = null;
    _errorMessage = null;
    notifyListeners();
  }
}