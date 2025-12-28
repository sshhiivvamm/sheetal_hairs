import 'package:beautysalon/app/modules/auth/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class SocialLoginButtonsWidget extends GetView<AuthController> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Divider with "OR" text
        Row(
          children: [
            Expanded(
              child: Divider(
                color: Get.theme.focusColor.withOpacity(0.3),
                thickness: 1,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "OR".tr,
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: Get.theme.focusColor.withOpacity(0.7),
                ),
              ),
            ),
            Expanded(
              child: Divider(
                color: Get.theme.focusColor.withOpacity(0.3),
                thickness: 1,
              ),
            ),
          ],
        ),
        SizedBox(height: 20),

        // Social Login Buttons
        Row(
          children: [
            // Google Sign In Button
            Expanded(
              child: Container(
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: () => controller.signInWithGoogle(),
                  icon: SvgPicture.asset(
                    'assets/img/google_icon.svg',
                    height: 24,
                    width: 24,
                    placeholderBuilder: (context) {
                      return Icon(
                        Icons.g_mobiledata,
                        size: 24,
                        color: Colors.red,
                      );
                    },
                  ),
                  label: Text(
                    "Google".tr,
                    style: Get.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: Get.theme.focusColor.withOpacity(0.3),
                      width: 1,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(width: 16),

            // // Facebook Sign In Button
            Expanded(
              child: Container(
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: () => controller.signInWithFacebook(),
                  icon: SvgPicture.asset(
                    'assets/img/facebook_icon.svg',
                    height: 24,
                    width: 24,
                    placeholderBuilder: (context) {
                      return Icon(Icons.facebook, size: 24, color: Colors.blue);
                    },
                  ),
                  label: Text(
                    "Facebook".tr,
                    style: Get.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: Get.theme.focusColor.withOpacity(0.3),
                      width: 1,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
