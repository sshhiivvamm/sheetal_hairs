import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../providers/laravel_provider.dart';
import '../../global_widgets/tab_bar_widget.dart';
import '../controllers/help_controller.dart';
import '../widgets/faq_item_widget.dart';
import '../../../../common/ui.dart';

class HelpView extends GetView<HelpController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Get.theme.scaffoldBackgroundColor,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Get.theme.hintColor),
          bottom: controller.faqCategories.isEmpty
              ? TabBarLoadingWidget()
              : TabBarWidget(
                  tag: 'help',
                  initialSelectedId: controller.faqCategories.elementAt(0).id,
                  tabs: List.generate(controller.faqCategories.length, (index) {
                    var _category = controller.faqCategories.elementAt(index);
                    return ChipWidget(
                      backgroundColor: Get.theme.colorScheme.secondary
                          .withOpacity(0.2),
                      style:
                          Get.textTheme.bodyLarge?.merge(
                            TextStyle(color: Get.theme.colorScheme.secondary),
                          ) ??
                          TextStyle(color: Get.theme.colorScheme.secondary),
                      padding: EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 15,
                      ),
                      tag: 'help',
                      text: _category.name.tr,
                      id: _category.id,
                      onSelected: (id) {
                        controller.getFaqs(categoryId: id);
                      },
                    );
                  }),
                ),
          title: Text(
            "Help & Faq".tr,
            style: Get.textTheme.titleLarge!.merge(
              TextStyle(letterSpacing: 1.3, color: Get.theme.hintColor),
            ),
          ),
          automaticallyImplyLeading: false,
          leading: new IconButton(
            icon: new Icon(Icons.arrow_back_ios, color: Get.theme.hintColor),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            Get.find<LaravelApiClient>().forceRefresh();
            controller.refreshFaqs(
              showMessage: true,
              categoryId: Get.find<TabBarController>(
                tag: '/help',
              ).selectedId.value,
            );
            Get.find<LaravelApiClient>().unForceRefresh();
          },
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[
                Text("Help & Support".tr, style: Get.textTheme.headlineMedium),
                Text(
                  "Most frequently asked questions".tr,
                  style: Get.textTheme.labelSmall,
                ).paddingSymmetric(vertical: 5),
                ListView.separated(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  primary: false,
                  itemCount: controller.faqs.length,
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 15);
                  },
                  itemBuilder: (context, indexFaq) {
                    return FaqItemWidget(
                      faq: controller.faqs.elementAt(indexFaq),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
