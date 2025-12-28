import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../global_widgets/tab_bar_widget.dart';
import '../controllers/settings_controller.dart';
import '../../../../common/ui.dart';

class SettingsView extends GetView<SettingsController> {
  final _navigatorKey = Get.nestedKey(1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Settings".tr,
          style: Get.textTheme.titleLarge ?? TextStyle(),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: new IconButton(
          icon: new Icon(Icons.arrow_back_ios, color: Get.theme.hintColor),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
        bottom: TabBarWidget(
          initialSelectedId: 0,
          tag: 'settings',
          tabs: [
            ChipWidget(
              backgroundColor: Get.theme.colorScheme.secondary.withOpacity(0.2),
              style:
                  Get.textTheme.bodyLarge?.merge(
                    TextStyle(color: Get.theme.colorScheme.secondary),
                  ) ??
                  TextStyle(color: Get.theme.colorScheme.secondary),
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 15),
              tag: 'settings',
              text: "Languages".tr,
              id: 0,
              onSelected: (id) {
                controller.changePage(id);
              },
            ),
            ChipWidget(
              backgroundColor: Get.theme.colorScheme.secondary.withOpacity(0.2),
              style:
                  Get.textTheme.bodyLarge?.merge(
                    TextStyle(color: Get.theme.colorScheme.secondary),
                  ) ??
                  TextStyle(color: Get.theme.colorScheme.secondary),
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 15),
              tag: 'settings',
              text: "Profile".tr,
              id: 1,
              onSelected: (id) {
                controller.changePage(id);
              },
            ),
            ChipWidget(
              backgroundColor: Get.theme.colorScheme.secondary.withOpacity(0.2),
              style:
                  Get.textTheme.bodyLarge?.merge(
                    TextStyle(color: Get.theme.colorScheme.secondary),
                  ) ??
                  TextStyle(color: Get.theme.colorScheme.secondary),
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 15),
              tag: 'settings',
              text: "Addresses".tr,
              id: 2,
              onSelected: (id) {
                controller.changePage(id);
              },
            ),
            ChipWidget(
              backgroundColor: Get.theme.colorScheme.secondary.withOpacity(0.2),
              style:
                  Get.textTheme.bodyLarge?.merge(
                    TextStyle(color: Get.theme.colorScheme.secondary),
                  ) ??
                  TextStyle(color: Get.theme.colorScheme.secondary),
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 15),
              tag: 'settings',
              text: "Theme Mode".tr,
              id: 3,
              onSelected: (id) {
                controller.changePage(id);
              },
            ),
          ],
        ),
      ),
      body: WillPopScope(
        onWillPop: () async {
          if (_navigatorKey!.currentState!.canPop()) {
            _navigatorKey.currentState!.pop();
            return false;
          }
          return true;
        },
        child: Navigator(
          key: _navigatorKey,
          initialRoute: Routes.SETTINGS_LANGUAGE,
          onGenerateRoute: controller.onGenerateRoute,
        ),
      ),
    );
  }
}
