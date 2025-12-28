/*
 * File name: booking_view.dart
 * Last modified: 2022.05.19 at 12:10:11
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:url_launcher/url_launcher_string.dart';

import '../../../../common/map.dart';
import '../../../../common/ui.dart';
import '../../../models/booking_model.dart';
import '../../../providers/laravel_provider.dart';
import '../../global_widgets/booking_address_chip_widget.dart';
import '../controllers/booking_controller.dart';
import '../widgets/booking_actions_widget.dart';
import '../widgets/booking_at_salon_actions_widget.dart';
import '../widgets/booking_row_widget.dart';
import '../widgets/booking_til_widget.dart';
import '../widgets/booking_title_bar_widget.dart';
import '../widgets/payment_details_widget.dart';

class BookingView extends GetView<BookingController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: (controller.booking.value.atSalon ?? false)
          ? BookingAtSalonActionsWidget()
          : BookingActionsWidget(),
      body: RefreshIndicator(
        onRefresh: () async {
          Get.find<LaravelApiClient>().forceRefresh();
          controller.refreshBooking(showMessage: true);
          Get.find<LaravelApiClient>().unForceRefresh();
        },
        child: CustomScrollView(
          primary: true,
          shrinkWrap: false,
          slivers: <Widget>[
            SliverAppBar(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              expandedHeight: 390,
              elevation: 0,
              floating: true,
              iconTheme: IconThemeData(color: Get.theme.primaryColor),
              centerTitle: true,
              automaticallyImplyLeading: false,
              leading: new IconButton(
                icon: new Icon(
                  Icons.arrow_back_ios,
                  color: Get.theme.hintColor,
                ),
                onPressed: () => Navigator.pop(context),
              ),
              bottom: buildBookingTitleBarWidget(controller.booking),
              flexibleSpace: Obx(() {
                return FlexibleSpaceBar(
                  collapseMode: CollapseMode.parallax,
                  background: MapsUtil.getStaticMaps(
                    controller.booking.value.address.getLatLng(),
                    height: 600,
                    size: '700x600',
                    zoom: 14,
                  ),
                );
              }).marginOnly(bottom: 80),
            ),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  buildContactSalon(controller.booking.value),
                  Obx(() {
                    return BookingTilWidget(
                      horizontalPadding: 0,
                      title: Text(
                        "Booking Details".tr,
                        style: Get.textTheme.titleSmall,
                      ),
                      actions: [
                        Text(
                          "#" + (controller.booking.value.id ?? ''),
                          style: Get.textTheme.titleSmall,
                        ),
                      ],
                      content: Column(
                        children: [
                          BookingRowWidget(
                            value: "",
                            valueStyle: TextStyle(),
                            // key: Key(""),
                            descriptionFlex: 1,
                            valueFlex: 2,
                            description: "Status".tr,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  padding: const EdgeInsets.only(
                                    right: 12,
                                    left: 12,
                                    top: 6,
                                    bottom: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(5),
                                    ),
                                    color: Get.theme.focusColor.withOpacity(
                                      0.1,
                                    ),
                                  ),
                                  child: Text(
                                    controller.booking.value.status.status,
                                    overflow: TextOverflow.clip,
                                    maxLines: 1,
                                    softWrap: true,
                                    style: Get.textTheme.bodySmall,
                                  ),
                                ),
                              ],
                            ),
                            hasDivider: true,
                          ),
                          BookingRowWidget(
                            descriptionFlex: 0,
                            value: "",
                            valueFlex: 0,
                            valueStyle: TextStyle(),
                            // key: Key(""),
                            description: "Payment Status".tr,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  padding: const EdgeInsets.only(
                                    right: 12,
                                    left: 12,
                                    top: 6,
                                    bottom: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(5),
                                    ),
                                    color: Get.theme.focusColor.withOpacity(
                                      0.1,
                                    ),
                                  ),
                                  child: Text(
                                    controller
                                            .booking
                                            .value
                                            .payment
                                            .paymentStatus
                                            .status ??
                                        "Not Paid".tr,
                                    style: Get.textTheme.bodySmall,
                                  ),
                                ),
                              ],
                            ),
                            hasDivider: true,
                          ),
                          BookingRowWidget(
                            descriptionFlex: 0,
                            value: "",
                            valueFlex: 0,
                            valueStyle: TextStyle(),
                            // key: Key(""),
                            description: "Payment Method".tr,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  padding: const EdgeInsets.only(
                                    right: 12,
                                    left: 12,
                                    top: 6,
                                    bottom: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(5),
                                    ),
                                    color: Get.theme.focusColor.withOpacity(
                                      0.1,
                                    ),
                                  ),
                                  child: Text(
                                    controller
                                            .booking
                                            .value
                                            .payment
                                            .paymentMethod
                                            .getName() ??
                                        "",
                                    style: Get.textTheme.bodySmall,
                                  ),
                                ),
                              ],
                            ),
                            hasDivider: true,
                          ),
                          BookingRowWidget(
                            descriptionFlex: 0,
                            hasDivider: false,
                            value: "",
                            valueFlex: 0,
                            valueStyle: TextStyle(),
                            // key: Key(""),
                            description: "Hint".tr,
                            child: Ui.removeHtml(
                              controller.booking.value.hint,
                              alignment: Alignment.centerRight,
                              textAlign: TextAlign.end,
                              style: TextStyle(),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  Obx(() {
                    return BookingTilWidget(
                      title: Text(
                        "Booking Date & Time".tr,
                        style: Get.textTheme.titleSmall,
                      ),
                      actions: [
                        Container(
                          padding: const EdgeInsets.only(
                            right: 12,
                            left: 12,
                            top: 6,
                            bottom: 6,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(5)),
                            color: Get.theme.focusColor.withOpacity(0.1),
                          ),
                          child: Obx(
                            () => Text(
                              controller.getTime(),
                              style: Get.textTheme.bodyMedium,
                            ),
                          ),
                        ),
                      ],
                      content: Column(
                        children: [
                          BookingRowWidget(
                            valueStyle: TextStyle(),
                            valueFlex: 1,
                            value: "",
                            descriptionFlex: 1,
                            description: "Booking At".tr,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Obx(
                                () => Text(
                                  DateFormat(
                                    'd, MMMM y  HH:mm',
                                    Get.locale.toString(),
                                  ).format(controller.booking.value.bookingAt),
                                  style: Get.textTheme.bodySmall,
                                ),
                              ),
                            ),
                            hasDivider:
                                controller.booking.value.startAt != null ||
                                controller.booking.value.endsAt != null,
                          ),
                          BookingRowWidget(
                            valueStyle: TextStyle(),
                            valueFlex: 1,
                            value: "",
                            descriptionFlex: 1,
                            description: "Started At".tr,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                DateFormat(
                                  'd, MMMM y  HH:mm',
                                  Get.locale.toString(),
                                ).format(controller.booking.value.startAt),
                                style: Get.textTheme.bodySmall,
                                textAlign: TextAlign.end,
                              ),
                            ),
                            hasDivider: false,
                          ),
                          BookingRowWidget(
                            valueStyle: TextStyle(),
                            valueFlex: 1,
                            value: "",
                            descriptionFlex: 1,
                            description: "Ended At".tr,
                            hasDivider: false,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                DateFormat(
                                  'd, MMMM y  HH:mm',
                                  Get.locale.toString(),
                                ).format(controller.booking.value.endsAt),
                                style: Get.textTheme.bodySmall,
                                textAlign: TextAlign.end,
                              ),
                            ),
                          ),
                        ],
                      ),

                      horizontalPadding: 0,
                    );
                  }),
                  Obx(() {
                    return BookingTilWidget(
                      horizontalPadding: 0,
                      title: Text(
                        "Pricing".tr,
                        style: Get.textTheme.titleSmall,
                      ),
                      content: PaymentDetailsWidget(
                        booking: controller.booking.value,
                      ),
                      actions: [],
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  BookingTitleBarWidget buildBookingTitleBarWidget(Rx<Booking> _booking) {
    return BookingTitleBarWidget(
      title: Obx(() {
        return Row(
          children: [
            Flexible(
              fit: FlexFit.tight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _booking.value.salon.name ?? '',
                    style:
                        Get.textTheme.headlineMedium?.merge(
                          TextStyle(height: 1.1),
                        ) ??
                        TextStyle(height: 1.1),
                    overflow: TextOverflow.fade,
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.badge_outlined, color: Get.theme.focusColor),
                      SizedBox(width: 8),
                      Text(
                        _booking.value.employee.name,
                        style: Get.textTheme.bodyLarge ?? TextStyle(),
                        maxLines: 1,
                        overflow: TextOverflow.fade,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.place_outlined, color: Get.theme.focusColor),
                      SizedBox(width: 5),
                      Flexible(
                        child: BookingAddressChipWidget(
                          booking: _booking.value,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: 80,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat(
                      'HH:mm',
                      Get.locale.toString(),
                    ).format(_booking.value.bookingAt),
                    maxLines: 1,
                    style:
                        Get.textTheme.bodyMedium?.merge(
                          TextStyle(
                            color: Get.theme.colorScheme.secondary,
                            height: 1.4,
                          ),
                        ) ??
                        TextStyle(
                          color: Get.theme.colorScheme.secondary,
                          height: 1.4,
                        ),
                    softWrap: false,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.fade,
                  ),
                  Text(
                    DateFormat(
                      'dd',
                      Get.locale.toString(),
                    ).format(_booking.value.bookingAt),
                    maxLines: 1,
                    style:
                        Get.textTheme.displaySmall?.merge(
                          TextStyle(
                            color: Get.theme.colorScheme.secondary,
                            height: 1,
                          ),
                        ) ??
                        TextStyle(
                          color: Get.theme.colorScheme.secondary,
                          height: 1,
                        ),
                    softWrap: false,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.fade,
                  ),
                  Text(
                    DateFormat(
                      'MMM',
                      Get.locale.toString(),
                    ).format(_booking.value.bookingAt),
                    maxLines: 1,
                    style:
                        Get.textTheme.bodyMedium?.merge(
                          TextStyle(
                            color: Get.theme.colorScheme.secondary,
                            height: 1,
                          ),
                        ) ??
                        TextStyle(
                          color: Get.theme.colorScheme.secondary,
                          height: 1,
                        ),
                    softWrap: false,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.fade,
                  ),
                ],
              ),
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.secondary.withOpacity(0.2),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 6),
            ),
          ],
        );
      }),
    );
  }

  Container buildContactSalon(Booking _booking) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: Ui.getBoxDecoration(),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Contact Salon".tr, style: Get.textTheme.titleSmall),
                Text(
                  _booking.salon.phoneNumber ?? '',
                  style: Get.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 5,
            children: [
              MaterialButton(
                onPressed: () {
                  launchUrlString("tel:${_booking.salon.phoneNumber ?? ''}");
                },
                height: 44,
                minWidth: 44,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                color: Get.theme.colorScheme.secondary.withOpacity(0.2),
                child: Icon(
                  Icons.phone_android_outlined,
                  color: Get.theme.colorScheme.secondary,
                ),
                elevation: 0,
              ),
              MaterialButton(
                onPressed: () {
                  controller.startChat();
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                color: Get.theme.colorScheme.secondary.withOpacity(0.2),
                padding: EdgeInsets.zero,
                height: 44,
                minWidth: 44,
                child: Icon(
                  Icons.chat_outlined,
                  color: Get.theme.colorScheme.secondary,
                ),
                elevation: 0,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
