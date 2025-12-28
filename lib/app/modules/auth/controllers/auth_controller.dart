import 'dart:async';

import 'package:beautysalon/app/services/social_auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/ui.dart';
import '../../../models/user_model.dart';
import '../../../repositories/user_repository.dart';
import '../../../routes/app_routes.dart';
import '../../../services/auth_service.dart';
import '../../../services/firebase_messaging_service.dart';
import '../../root/controllers/root_controller.dart';
import '../../../providers/firebase_provider.dart';

class AuthController extends GetxController {
  final Rx<User> currentUser = Get.find<AuthService>().user;
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  GlobalKey<FormState> registerFormKey = GlobalKey<FormState>();
  GlobalKey<FormState> forgotPasswordFormKey = GlobalKey<FormState>();
  final hidePassword = true.obs;
  final loading = false.obs;
  final smsSent = ''.obs;
  UserRepository _userRepository = UserRepository();

  AuthController() {
    // Constructor is now empty since fields are initialized directly
  }

  void login() async {
    Get.focusScope?.unfocus();
    if (loginFormKey.currentState?.validate() == true) {
      loginFormKey.currentState?.save();
      loading.value = true;
      try {
        await Get.find<FireBaseMessagingService>().setDeviceToken();
        currentUser.value = await _userRepository.login(currentUser.value);
        await _userRepository.signInWithEmailAndPassword(
          currentUser.value.email,
          currentUser.value.apiToken,
        );
        await Get.find<RootController>().changePage(0);
      } catch (e) {
        Get.showSnackbar(Ui.ErrorSnackBar(message: e.toString()));
      } finally {
        loading.value = false;
      }
    }
  }

  void register() async {
    Get.focusScope?.unfocus();
    if (registerFormKey.currentState?.validate() == true) {
      registerFormKey.currentState?.save();
      loading.value = true;
      try {
        await _userRepository.sendCodeToPhone();
        loading.value = false;
        await Get.toNamed(Routes.PHONE_VERIFICATION);
      } catch (e) {
        loading.value = false;
        String errorMessage = e.toString();

        // Handle rate limiting specifically
        if (errorMessage.contains('Too many verification attempts') ||
            errorMessage.contains('Too many attempts')) {
          final firebaseProvider = Get.find<FirebaseProvider>();
          final remainingTime = firebaseProvider.getRemainingWaitTime();
          if (remainingTime > 0) {
            final minutes = (remainingTime / 60).ceil();
            errorMessage =
                'Too many attempts. Please wait $minutes minutes before trying again.';
          }
        }

        Get.showSnackbar(Ui.ErrorSnackBar(message: errorMessage));
      }
    }
  }

  Future<void> verifyPhone() async {
    try {
      loading.value = true;
      await _userRepository.verifyPhone(smsSent.value);
      await Get.find<FireBaseMessagingService>().setDeviceToken();
      currentUser.value = await _userRepository.register(currentUser.value);
      await _userRepository.signUpWithEmailAndPassword(
        currentUser.value.email,
        currentUser.value.apiToken,
      );
      await Get.find<RootController>().changePage(0);
    } catch (e) {
      Get.back();
      Get.showSnackbar(Ui.ErrorSnackBar(message: e.toString()));
    } finally {
      loading.value = false;
    }
  }

  Future<void> resendOTPCode() async {
    await _userRepository.sendCodeToPhone();
  }

  void sendResetLink() async {
    Get.focusScope?.unfocus();
    if (forgotPasswordFormKey.currentState?.validate() == true) {
      forgotPasswordFormKey.currentState?.save();
      loading.value = true;
      try {
        await _userRepository.sendResetLinkEmail(currentUser.value);
        loading.value = false;
        Get.showSnackbar(
          Ui.SuccessSnackBar(
            message:
                "The Password reset link has been sent to your email: ".tr +
                currentUser.value.email,
          ),
        );
        Timer(Duration(seconds: 5), () {
          Get.offAndToNamed(Routes.LOGIN);
        });
      } catch (e) {
        Get.showSnackbar(Ui.ErrorSnackBar(message: e.toString()));
      } finally {
        loading.value = false;
      }
    }
  }

  void signInWithGoogle() async {
    loading.value = true;
    try {
      final socialAuthService = Get.find<SocialAuthService>();
      final user = await socialAuthService.signInWithGoogle();

      if (user != null) {
        print('Google Sign-In: User obtained successfully');

        // Set the user data and authentication state
        currentUser.value = user;
        currentUser.value.auth = true;

        // Save to storage
        await Get.find<AuthService>().saveUserData(currentUser.value);

        // Small delay to ensure services are initialized
        await Future.delayed(Duration(milliseconds: 500));

        // Navigate to home screen - simplified approach
        print('Attempting navigation to ROOT...');
        await Get.offAllNamed(Routes.ROOT);
        print('Navigation completed');

        // Get.showSnackbar(
        //   Ui.SuccessSnackBar(message: "Successfully signed in with Google".tr),
        // );

        print('Google Sign-In: Completed successfully');
      } else {
        Get.showSnackbar(
          Ui.ErrorSnackBar(message: "Google sign in was cancelled".tr),
        );
      }
    } catch (e) {
      print('Google Sign-In error: $e');
      Get.showSnackbar(Ui.ErrorSnackBar(message: e.toString()));
    } finally {
      loading.value = false;
    }
  }

  // Facebook Sign In
  void signInWithFacebook() async {
    loading.value = true;
    try {
      final socialAuthService = Get.find<SocialAuthService>();
      final user = await socialAuthService.signInWithFacebook();

      if (user != null) {
        currentUser.value = user;
        currentUser.value.auth = true;

        // Save to storage and update AuthService
        await Get.find<AuthService>().saveUserData(currentUser.value);

        await Get.find<FireBaseMessagingService>().setDeviceToken();

        await Get.offNamed(Routes.ROOT, arguments: 0);
        Get.showSnackbar(
          Ui.SuccessSnackBar(
            message: "Successfully signed in with Facebook".tr,
          ),
        );
      } else {
        Get.showSnackbar(
          Ui.ErrorSnackBar(message: "Facebook sign in was cancelled".tr),
        );
      }
    } catch (e) {
      Get.showSnackbar(Ui.ErrorSnackBar(message: e.toString()));
    } finally {
      loading.value = false;
    }
  }
}
