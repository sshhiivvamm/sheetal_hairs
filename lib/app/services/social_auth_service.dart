import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

import '../models/user_model.dart';
import '../models/media_model.dart';

class SocialAuthService extends GetxService {
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);

  Future<SocialAuthService> init() async {
    return this;
  }

  // Google Sign In - Pure implementation like reference project
  Future<User?> signInWithGoogle() async {
    try {
      print('Starting Google Sign In...');

      // Trigger the authentication flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        print('Google Sign In cancelled by user');
        return null;
      }

      print('Google Sign In successful for: ${googleUser.email}');

      // Create user model directly from Google data (no Firebase Auth)
      User user = User();
      user.name = googleUser.displayName ?? '';
      user.email = googleUser.email;
      user.auth = true;

      // Set avatar if photo URL exists
      if (googleUser.photoUrl != null) {
        user.avatar = Media();
        user.avatar?.url = googleUser.photoUrl!;
        user.avatar?.thumb = googleUser.photoUrl!;
      }

      // Set required fields for social login
      user.phoneNumber = '+10000000000';
      user.password = 'google_login_${DateTime.now().millisecondsSinceEpoch}';
      user.verifiedPhone = true;
      user.apiToken = 'google_token_${DateTime.now().millisecondsSinceEpoch}';

      print('Google Sign In completed successfully - Pure implementation');
      print('User object created: ${user.email}, auth: ${user.auth}');

      return user;
    } catch (e) {
      print('Google sign in failed: $e');
      throw Exception('Google sign in failed: $e');
    }
  }

  // Facebook Sign In - Simplified
  Future<User?> signInWithFacebook() async {
    try {
      // Trigger the sign-in flow
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      if (result.status == LoginStatus.success) {
        // Get user data from Facebook
        final userData = await FacebookAuth.instance.getUserData(
          fields: "name,email,picture.width(200)",
        );

        // Create user model from Facebook data
        User user = User();
        user.name = userData['name'] ?? '';
        user.email = userData['email'] ?? '';
        user.auth = true;

        // Set avatar if photo URL exists
        String? photoUrl = userData['picture']?['data']?['url'];
        if (photoUrl != null) {
          user.avatar = Media();
          user.avatar?.url = photoUrl;
          user.avatar?.thumb = photoUrl;
        }

        // Set required fields for social login
        user.phoneNumber = '+10000000000';
        user.password =
            'facebook_login_${DateTime.now().millisecondsSinceEpoch}';
        user.verifiedPhone = true;
        user.apiToken =
            'facebook_token_${DateTime.now().millisecondsSinceEpoch}';

        print('Facebook Sign In completed successfully - Pure implementation');

        return user;
      } else {
        throw Exception('Facebook login failed: ${result.status}');
      }
    } catch (e) {
      throw Exception('Facebook sign in failed: $e');
    }
  }

  // Sign Out - Simplified
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await FacebookAuth.instance.logOut();
    } catch (e) {
      print('Sign out error: $e');
    }
  }

  // Check if user is signed in to any social platform
  bool get isSignedIn => false; // Simplified - always return false
}
