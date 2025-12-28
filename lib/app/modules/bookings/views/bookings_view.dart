import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../providers/laravel_provider.dart';
import '../../../services/settings_service.dart';
import '../../global_widgets/notifications_button_widget.dart';
import '../../global_widgets/tab_bar_widget.dart';
import '../controllers/bookings_controller.dart';
import '../widgets/bookings_list_widget.dart';

class BookingsView extends GetView<BookingsController> {
  @override
  Widget build(BuildContext context) {
    controller.initScrollController();
    return Scaffold(
      body: RefreshIndicator(
          onRefresh: () async {
            Get.find<LaravelApiClient>().forceRefresh();
            controller.refreshBookings(showMessage: true, statusId: controller.currentStatus.value);
            Get.find<LaravelApiClient>().unForceRefresh();
          },
          child: CustomScrollView(
            controller: controller.scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            shrinkWrap: false,
            slivers: <Widget>[
              Obx(() {
                return SliverAppBar(
                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  expandedHeight: 120,
                  elevation: 0.5,
                  floating: false,
                  iconTheme: IconThemeData(color: Get.theme.primaryColor),
                  title: Text(
                    Get.find<SettingsService>().setting.value.appName,
                    style: Get.textTheme.titleLarge,
                  ),
                  centerTitle: true,
                  automaticallyImplyLeading: false,
                  leading: new IconButton(
                    icon: new Icon(Icons.sort, color: Colors.black87),
                    onPressed: () => {Scaffold.of(context).openDrawer()},
                  ),
                  actions: [NotificationsButtonWidget(iconColor: Colors.black,labelColor: Colors.white,)],
                  bottom: controller.bookingStatuses.isEmpty
                      ? TabBarLoadingWidget()
                      : TabBarWidget(
                          tag: 'bookings',
                          initialSelectedId: controller.bookingStatuses.elementAt(0).id,
                          tabs: List.generate(controller.bookingStatuses.length, (index) {
                            var _status = controller.bookingStatuses.elementAt(index);
                            return ChipWidget(
                              backgroundColor: Get.theme.colorScheme.secondary.withOpacity(0.2),
                              style: Get.textTheme.bodyLarge?.merge(TextStyle(color: Get.theme.colorScheme.secondary)) ?? TextStyle(color: Get.theme.colorScheme.secondary),
                              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 15),
                              tag: 'bookings',
                              text: _status.status,
                              id: _status.id,
                              onSelected: (id) {
                                controller.changeTab(id);
                              },
                            );
                          }),
                        ),
                );
              }),
              SliverToBoxAdapter(
                child: Wrap(
                  children: [
                    BookingsListWidget(),
                  ],
                ),
              ),
            ],
          )),
    );
  }
}
