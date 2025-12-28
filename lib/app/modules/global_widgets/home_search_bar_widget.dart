/*
 * File name: home_search_bar_widget.dart
 * Last modified: 2022.02.10 at 15:02:14
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'package:beautysalon/app/repositories/category_repository.dart';
import 'package:beautysalon/app/repositories/e_service_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_routes.dart';
import '../search/controllers/search_controller.dart';
import '../search/controllers/search_controller.dart' as search_controller;
import 'filter_bottom_sheet_widget.dart';

class HomeSearchBarWidget extends StatelessWidget implements PreferredSize {
  final controller = Get.find<search_controller.SearchController>();

  Widget buildSearchBar() {
    if (controller.heroTag.value.isEmpty) {
      controller.heroTag.value = UniqueKey().toString();
    }
    return Hero(
      tag: controller.heroTag,
      child: Container(
        margin: EdgeInsets.only(left: 20, right: 20, bottom: 16),
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Get.theme.primaryColor,
          border: Border.all(color: Get.theme.focusColor.withOpacity(0.2)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: GestureDetector(
          onTap: () {
            Get.toNamed(Routes.SEARCH, arguments: controller.heroTag.value);
          },
          child: Row(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(right: 12, left: 0),
                child: Icon(
                  Icons.search,
                  color: Get.theme.colorScheme.secondary,
                ),
              ),
              Expanded(
                child: Text(
                  "Search for salon service...".tr,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.fade,
                  style: Get.textTheme.bodySmall,
                ),
              ),
              SizedBox(width: 8),
              GestureDetector(
                // onTap: () async {
                //   await Future.delayed(Duration(milliseconds: 200));
                //   Get.bottomSheet(
                //     FilterBottomSheetWidget(),
                //     isScrollControlled: true,
                //   );
                // },
                onTap: () async {
                  await Future.delayed(Duration(milliseconds: 200));

                  // 1️⃣ Ensure repositories are registered
                  Get.put(CategoryRepository());
                  Get.put(EServiceRepository());

                  // 2️⃣ Ensure SearchController initialized
                  final searchCtrl = Get.put(
                    search_controller.SearchController(),
                  );

                  // 3️⃣ Fetch categories & services
                  await searchCtrl.refreshSearch();

                  // 4️⃣ Open bottom sheet
                  Get.bottomSheet(
                    FilterBottomSheetWidget(),
                    isScrollControlled: true,
                  );
                },

                //  {
                //   Get.bottomSheet(
                //     FilterBottomSheetWidget(),
                //     isScrollControlled: true,
                //   );
                // },
                child: Container(
                  padding: const EdgeInsets.only(
                    right: 10,
                    left: 10,
                    top: 10,
                    bottom: 10,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    color: Get.theme.focusColor.withOpacity(0.1),
                  ),
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 4,
                    children: [
                      Text("Filter".tr, style: Get.textTheme.bodyMedium),
                      Icon(
                        Icons.filter_list,
                        color: Get.theme.hintColor,
                        size: 21,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return buildSearchBar();
  }

  @override
  Widget get child => buildSearchBar();

  @override
  Size get preferredSize => new Size(Get.width, 80);
}
