import 'package:firebase_auth/firebase_auth.dart' as fba;
import 'package:get/get.dart';
import 'dart:async';

import '../services/auth_service.dart';

class FirebaseProvider extends GetxService {
  fba.FirebaseAuth _auth = fba.FirebaseAuth.instance;
  DateTime? _lastVerificationAttempt;
  int _attemptCount = 0;

  Future<FirebaseProvider> init() async {
    return this;
  }

  Future<bool> signInWithEmailAndPassword(String email, String password) async {
    try {
      fba.UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (result.user != null) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return await signUpWithEmailAndPassword(email, password);
    }
  }

  Future<bool> signUpWithEmailAndPassword(String email, String password) async {
    fba.UserCredential result = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    if (result.user != null) {
      return true;
    } else {
      return false;
    }
  }

  Future<void> verifyPhone(String smsCode) async {
    try {
      final fba.AuthCredential credential = fba.PhoneAuthProvider.credential(
        verificationId: Get.find<AuthService>().user.value.verificationId,
        smsCode: smsCode,
      );
      await fba.FirebaseAuth.instance.signInWithCredential(credential);
      Get.find<AuthService>().user.value.verifiedPhone = true;
    } catch (e) {
      Get.find<AuthService>().user.value.verifiedPhone = false;
      throw Exception(e.toString());
    }
  }

  // Check if we can attempt verification (rate limiting)
  bool _canAttemptVerification() {
    if (_lastVerificationAttempt == null) {
      return true;
    }

    final now = DateTime.now();
    final timeSinceLastAttempt = now.difference(_lastVerificationAttempt!);

    // Allow 1 attempt per minute, reset counter after 5 minutes
    if (timeSinceLastAttempt.inMinutes >= 5) {
      _attemptCount = 0;
      return true;
    }

    if (_attemptCount >= 3) {
      return false;
    }

    return timeSinceLastAttempt.inSeconds >= 60;
  }

  // Reset rate limiting (useful for testing or manual reset)
  void resetRateLimit() {
    _lastVerificationAttempt = null;
    _attemptCount = 0;
  }

  // Get remaining wait time in seconds
  int getRemainingWaitTime() {
    if (_lastVerificationAttempt == null || _attemptCount < 3) {
      return 0;
    }

    final now = DateTime.now();
    final timeSinceLastAttempt = now.difference(_lastVerificationAttempt!);
    final remainingMinutes = 5 - timeSinceLastAttempt.inMinutes;

    return remainingMinutes > 0 ? remainingMinutes * 60 : 0;
  }

  // Method to handle phone verification with rate limiting
  Future<void> sendCodeToPhoneWithRateLimit() async {
    if (!_canAttemptVerification()) {
      final remainingTime = getRemainingWaitTime();
      if (remainingTime > 0) {
        final minutes = (remainingTime / 60).ceil();
        throw Exception(
          'Too many verification attempts. Please wait $minutes minutes before trying again.',
        );
      }
    }

    try {
      _lastVerificationAttempt = DateTime.now();
      _attemptCount++;

      Get.find<AuthService>().user.value.verificationId = '';

      // Configure phone verification with reCAPTCHA
      await _auth.verifyPhoneNumber(
        phoneNumber: Get.find<AuthService>().user.value.phoneNumber,
        timeout: const Duration(seconds: 60),
        verificationCompleted: (fba.AuthCredential auth) async {
          // Auto verification completed
          Get.find<AuthService>().user.value.verifiedPhone = true;
        },
        verificationFailed: (fba.FirebaseAuthException e) {
          // Handle specific reCAPTCHA errors
          if (e.code == 'invalid-verification-code') {
            throw Exception('Invalid verification code. Please try again.');
          } else if (e.code == 'invalid-phone-number') {
            throw Exception(
              'Invalid phone number. Please check and try again.',
            );
          } else if (e.code == 'too-many-requests') {
            _attemptCount = 3; // Force wait
            throw Exception(
              'Too many attempts. Please wait 5 minutes before trying again.',
            );
          } else {
            throw Exception('Phone verification failed: ${e.message}');
          }
        },
        codeSent: (String verId, [int? forceCodeResent]) {
          Get.find<AuthService>().user.value.verificationId = verId;
        },
        codeAutoRetrievalTimeout: (String verId) {
          // Auto retrieval timeout
        },
      );
    } catch (e) {
      // Handle reCAPTCHA specific errors
      if (e.toString().contains('reCAPTCHA') ||
          e.toString().contains('application verifier')) {
        throw Exception(
          'Phone verification failed due to reCAPTCHA issues. Please try again.',
        );
      }
      throw Exception('Phone verification failed: ${e.toString()}');
    }
  }

  // Method to bypass rate limiting for development/testing
  Future<void> sendCodeToPhoneBypassRateLimit() async {
    try {
      Get.find<AuthService>().user.value.verificationId = '';

      await _auth.verifyPhoneNumber(
        phoneNumber: Get.find<AuthService>().user.value.phoneNumber,
        timeout: const Duration(seconds: 60),
        verificationCompleted: (fba.AuthCredential auth) async {
          Get.find<AuthService>().user.value.verifiedPhone = true;
        },
        verificationFailed: (fba.FirebaseAuthException e) {
          throw Exception('Phone verification failed: ${e.message}');
        },
        codeSent: (String verId, [int? forceCodeResent]) {
          Get.find<AuthService>().user.value.verificationId = verId;
        },
        codeAutoRetrievalTimeout: (String verId) {
          // Auto retrieval timeout
        },
      );
    } catch (e) {
      throw Exception('Phone verification failed: ${e.toString()}');
    }
  }

  Future<void> sendCodeToPhone() async {
    try {
      Get.find<AuthService>().user.value.verificationId = '';

      final fba.PhoneCodeAutoRetrievalTimeout autoRetrieve = (String verId) {
        // Auto retrieval timeout
      };

      final fba.PhoneCodeSent smsCodeSent =
          (String verId, [int? forceCodeResent]) {
                Get.find<AuthService>().user.value.verificationId = verId;
              }
              as fba.PhoneCodeSent;

      final fba.PhoneVerificationCompleted _verifiedSuccess =
          (fba.AuthCredential auth) async {
            // Auto verification completed
            Get.find<AuthService>().user.value.verifiedPhone = true;
          };

      final fba.PhoneVerificationFailed _verifyFailed =
          (fba.FirebaseAuthException e) {
            throw Exception(e.message ?? 'Phone verification failed');
          };

      // Use reCAPTCHA verification with better error handling
      await _auth.verifyPhoneNumber(
        phoneNumber: Get.find<AuthService>().user.value.phoneNumber,
        timeout: const Duration(seconds: 60),
        verificationCompleted: _verifiedSuccess,
        verificationFailed: _verifyFailed,
        codeSent: smsCodeSent,
        codeAutoRetrievalTimeout: autoRetrieve,
        forceResendingToken: null,
      );
    } catch (e) {
      // Handle reCAPTCHA errors specifically
      if (e.toString().contains('reCAPTCHA') ||
          e.toString().contains('application verifier')) {
        throw Exception('Phone verification failed. Please try again.');
      }
      throw Exception(e.toString());
    }
  }

  // Alternative method for phone verification without reCAPTCHA issues
  Future<void> sendCodeToPhoneAlternative() async {
    try {
      Get.find<AuthService>().user.value.verificationId = '';

      await _auth.verifyPhoneNumber(
        phoneNumber: Get.find<AuthService>().user.value.phoneNumber,
        timeout: const Duration(seconds: 60),
        verificationCompleted: (fba.AuthCredential auth) async {
          Get.find<AuthService>().user.value.verifiedPhone = true;
        },
        verificationFailed: (fba.FirebaseAuthException e) {
          throw Exception(e.message ?? 'Phone verification failed');
        },
        codeSent: (String verId, [int? forceCodeResent]) {
          Get.find<AuthService>().user.value.verificationId = verId;
        },
        codeAutoRetrievalTimeout: (String verId) {
          // Auto retrieval timeout
        },
      );
    } catch (e) {
      throw Exception('Phone verification failed: ${e.toString()}');
    }
  }

  // Method to handle phone verification with better reCAPTCHA handling
  Future<void> sendCodeToPhoneWithRecaptcha() async {
    try {
      Get.find<AuthService>().user.value.verificationId = '';

      // Configure phone verification with reCAPTCHA
      await _auth.verifyPhoneNumber(
        phoneNumber: Get.find<AuthService>().user.value.phoneNumber,
        timeout: const Duration(seconds: 60),
        verificationCompleted: (fba.AuthCredential auth) async {
          // Auto verification completed
          Get.find<AuthService>().user.value.verifiedPhone = true;
        },
        verificationFailed: (fba.FirebaseAuthException e) {
          // Handle specific reCAPTCHA errors
          if (e.code == 'invalid-verification-code') {
            throw Exception('Invalid verification code. Please try again.');
          } else if (e.code == 'invalid-phone-number') {
            throw Exception(
              'Invalid phone number. Please check and try again.',
            );
          } else if (e.code == 'too-many-requests') {
            throw Exception(
              'Too many attempts. Please wait before trying again.',
            );
          } else {
            throw Exception('Phone verification failed: ${e.message}');
          }
        },
        codeSent: (String verId, [int? forceCodeResent]) {
          Get.find<AuthService>().user.value.verificationId = verId;
        },
        codeAutoRetrievalTimeout: (String verId) {
          // Auto retrieval timeout
        },
      );
    } catch (e) {
      // Handle reCAPTCHA specific errors
      if (e.toString().contains('reCAPTCHA') ||
          e.toString().contains('application verifier')) {
        throw Exception(
          'Phone verification failed due to reCAPTCHA issues. Please try again.',
        );
      }
      throw Exception('Phone verification failed: ${e.toString()}');
    }
  }

  Future signOut() async {
    return await _auth.signOut();
  }
}
