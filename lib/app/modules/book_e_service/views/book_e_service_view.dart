/*
 * File name: book_e_service_view.dart
 * Last modified: 2022.03.11 at 23:35:29
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'package:cached_network_image/cached_network_image.dart';
import 'package:date_picker_timeline/date_picker_timeline.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../common/ui.dart';
import '../../../models/address_model.dart' show Address;
import '../../../models/booking_model.dart';
import '../../../providers/laravel_provider.dart';
import '../../../routes/app_routes.dart';
import '../../../services/settings_service.dart';
import '../../global_widgets/block_button_widget.dart';
import '../../global_widgets/tab_bar_widget.dart';
import '../../global_widgets/text_field_widget.dart';
import '../controllers/book_e_service_controller.dart';

class BookEServiceView extends GetView<BookEServiceController> {
  final TabBarController tabController = Get.put(
    TabBarController(),
    tag: 'hours',
    permanent: true,
  );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Book the Service".tr,
            style: context.textTheme.headlineSmall,
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          leading: new IconButton(
            icon: new Icon(Icons.arrow_back_ios, color: Get.theme.hintColor),
            onPressed: () => Navigator.pop(context),
          ),
          elevation: 0,
        ),
        bottomNavigationBar: buildBlockButtonWidget(controller.booking.value),
        body: RefreshIndicator(
          onRefresh: () async {
            Get.find<LaravelApiClient>().forceRefresh();
            // await controller.onInit();
            Get.find<LaravelApiClient>().unForceRefresh();
          },
          child: ListView(
            children: [
              Container(
                decoration: Ui.getBoxDecoration(),
                margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Choose employee'.tr, style: Get.textTheme.bodyLarge),
                    SizedBox(height: 10),
                    ListView.separated(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      primary: false,
                      padding: EdgeInsets.zero,
                      itemCount:
                          controller.booking.value.salon.employees.length,
                      separatorBuilder: (context, index) {
                        return SizedBox(height: 6);
                      },
                      itemBuilder: (context, index) {
                        var _employee = controller.booking.value.salon.employees
                            .elementAt(index);
                        return GestureDetector(
                          onTap: () {
                            Get.find<TabBarController>(
                              tag: 'hours',
                            ).selectedId.value = "";
                            controller.selectEmployee(_employee);
                          },
                          child: Obx(() {
                            return Container(
                              padding: EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Stack(
                                    alignment: AlignmentDirectional.center,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(10),
                                        ),
                                        child: CachedNetworkImage(
                                          height: 42,
                                          width: 42,
                                          fit: BoxFit.cover,
                                          imageUrl: _employee.avatar.thumb,
                                          placeholder: (context, url) =>
                                              Image.asset(
                                                'assets/img/loading.gif',
                                                fit: BoxFit.cover,
                                                height: 42,
                                                width: 42,
                                              ),
                                          errorWidget: (context, url, error) =>
                                              Icon(Icons.error_outline),
                                        ),
                                      ),
                                      Container(
                                        height: 42,
                                        width: 42,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(10),
                                          ),
                                          color: Get.theme.colorScheme.secondary
                                              .withOpacity(
                                                controller.isCheckedEmployee(
                                                      _employee,
                                                    )
                                                    ? 0.8
                                                    : 0,
                                              ),
                                        ),
                                        child: Icon(
                                          Icons.check,
                                          size: 28,
                                          color: Theme.of(context).primaryColor
                                              .withOpacity(
                                                controller.isCheckedEmployee(
                                                      _employee,
                                                    )
                                                    ? 1
                                                    : 0,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      _employee.name,
                                      style: controller.getTitleTheme(
                                        _employee,
                                      ),
                                    ).paddingOnly(bottom: 5),
                                  ),
                                ],
                              ),
                            );
                          }),
                        );
                      },
                    ),
                  ],
                ),
              ),
              Container(
                decoration: Ui.getBoxDecoration(),
                margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: DatePicker(
                        DateTime.now(),
                        width: 60,
                        height: 90,
                        daysCount: 30,
                        controller: controller.datePickerController,
                        initialSelectedDate: DateTime.now(),
                        selectionColor: Get.theme.colorScheme.secondary,
                        selectedTextColor: Get.theme.primaryColor,
                        locale: Get.locale.toString(),
                        onDateChange: (date) async {
                          if (!Get.isRegistered<TabBarController>(
                            tag: 'hours',
                          )) {
                            Get.put(
                              TabBarController(),
                              tag: 'hours',
                              permanent: true,
                            );
                          }
                          Get.find<TabBarController>(
                            tag: 'hours',
                          ).selectedId.value = "";
                          await controller.getTimes(date: date);
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 10,
                        bottom: 5,
                        left: 20,
                        right: 20,
                      ),
                      child: Text(
                        "Morning".tr,
                        style: Get.textTheme.bodyMedium,
                      ),
                    ),
                    Obx(() {
                      if (controller.morningTimes.isEmpty) {
                        return TabBarLoadingWidget();
                      } else {
                        return TabBarWidget(
                          initialSelectedId: "",
                          tag: 'hours',
                          tabs: List.generate(controller.morningTimes.length, (
                            index,
                          ) {
                            final _time = controller.morningTimes
                                .elementAt(index)
                                .elementAt(0);
                            bool _available = controller.morningTimes
                                .elementAt(index)
                                .elementAt(1);
                            if (_available) {
                              return ChipWidget(
                                backgroundColor: Get.theme.colorScheme.secondary
                                    .withOpacity(0.2),
                                style:
                                    Get.textTheme.bodyLarge?.merge(
                                      TextStyle(
                                        color: Get.theme.colorScheme.secondary,
                                      ),
                                    ) ??
                                    TextStyle(
                                      color: Get.theme.colorScheme.secondary,
                                    ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 15,
                                ),
                                tag: 'hours',
                                text: DateFormat(
                                  'HH:mm',
                                ).format(DateTime.parse(_time).toLocal()),
                                id: _time,
                                onSelected: (id) {
                                  controller.booking.update((val) {
                                    val?.bookingAt = DateTime.parse(
                                      id,
                                    ).toLocal();
                                  });
                                },
                              );
                            } else {
                              return RawChip(
                                elevation: 0,
                                label: Text(
                                  DateFormat(
                                    'HH:mm',
                                  ).format(DateTime.parse(_time).toLocal()),
                                  style: Get.textTheme.bodySmall,
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 15,
                                ),
                                backgroundColor: Get.theme.focusColor
                                    .withOpacity(0.1),
                                selectedColor: Get.theme.colorScheme.secondary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                showCheckmark: false,
                                pressElevation: 0,
                              ).marginSymmetric(horizontal: 5);
                            }
                          }),
                        );
                      }
                    }),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 10,
                        bottom: 5,
                        left: 20,
                        right: 20,
                      ),
                      child: Text(
                        "Afternoon".tr,
                        style: Get.textTheme.bodyMedium,
                      ),
                    ),
                    Obx(() {
                      if (controller.afternoonTimes.isEmpty) {
                        return TabBarLoadingWidget();
                      } else {
                        return TabBarWidget(
                          initialSelectedId: "",
                          tag: 'hours',
                          tabs: List.generate(
                            controller.afternoonTimes.length,
                            (index) {
                              final _time = controller.afternoonTimes
                                  .elementAt(index)
                                  .elementAt(0);
                              bool _available = controller.afternoonTimes
                                  .elementAt(index)
                                  .elementAt(1);
                              if (_available) {
                                return ChipWidget(
                                  backgroundColor: Get
                                      .theme
                                      .colorScheme
                                      .secondary
                                      .withOpacity(0.2),
                                  style:
                                      Get.textTheme.bodyLarge?.merge(
                                        TextStyle(
                                          color:
                                              Get.theme.colorScheme.secondary,
                                        ),
                                      ) ??
                                      TextStyle(
                                        color: Get.theme.colorScheme.secondary,
                                      ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 5,
                                    vertical: 15,
                                  ),
                                  tag: 'hours',
                                  text: DateFormat(
                                    'HH:mm',
                                  ).format(DateTime.parse(_time).toLocal()),
                                  id: _time,
                                  onSelected: (id) {
                                    controller.booking.update((val) {
                                      val?.bookingAt = DateTime.parse(
                                        id,
                                      ).toLocal();
                                    });
                                  },
                                );
                              } else {
                                return RawChip(
                                  elevation: 0,
                                  label: Text(
                                    DateFormat(
                                      'HH:mm',
                                    ).format(DateTime.parse(_time).toLocal()),
                                    style: Get.textTheme.bodySmall,
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 5,
                                    vertical: 15,
                                  ),
                                  backgroundColor: Get.theme.focusColor
                                      .withOpacity(0.1),
                                  selectedColor:
                                      Get.theme.colorScheme.secondary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  showCheckmark: false,
                                  pressElevation: 0,
                                ).marginSymmetric(horizontal: 5);
                              }
                            },
                          ),
                        );
                      }
                    }),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 10,
                        bottom: 5,
                        left: 20,
                        right: 20,
                      ),
                      child: Text(
                        "Evening".tr,
                        style: Get.textTheme.bodyMedium,
                      ),
                    ),
                    Obx(() {
                      if (controller.eveningTimes.isEmpty) {
                        return TabBarLoadingWidget();
                      } else {
                        return TabBarWidget(
                          initialSelectedId: "",
                          tag: 'hours',
                          tabs: List.generate(controller.eveningTimes.length, (
                            index,
                          ) {
                            final _time = controller.eveningTimes
                                .elementAt(index)
                                .elementAt(0);
                            bool _available = controller.eveningTimes
                                .elementAt(index)
                                .elementAt(1);
                            if (_available) {
                              return ChipWidget(
                                backgroundColor: Get.theme.colorScheme.secondary
                                    .withOpacity(0.2),
                                style:
                                    Get.textTheme.bodyLarge?.merge(
                                      TextStyle(
                                        color: Get.theme.colorScheme.secondary,
                                      ),
                                    ) ??
                                    TextStyle(
                                      color: Get.theme.colorScheme.secondary,
                                    ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 15,
                                ),
                                tag: 'hours',
                                text: DateFormat(
                                  'HH:mm',
                                ).format(DateTime.parse(_time).toLocal()),
                                id: _time,
                                onSelected: (id) {
                                  controller.booking.update((val) {
                                    val?.bookingAt = DateTime.parse(
                                      id,
                                    ).toLocal();
                                  });
                                },
                              );
                            } else {
                              return RawChip(
                                elevation: 0,
                                label: Text(
                                  DateFormat(
                                    'HH:mm',
                                  ).format(DateTime.parse(_time).toLocal()),
                                  style: Get.textTheme.bodySmall,
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 15,
                                ),
                                backgroundColor: Get.theme.focusColor
                                    .withOpacity(0.1),
                                selectedColor: Get.theme.colorScheme.secondary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                showCheckmark: false,
                                pressElevation: 0,
                              ).marginSymmetric(horizontal: 5);
                            }
                          }),
                        );
                      }
                    }),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 10,
                        bottom: 5,
                        left: 20,
                        right: 20,
                      ),
                      child: Text("Night".tr, style: Get.textTheme.bodyMedium),
                    ),
                    Obx(() {
                      if (controller.nightTimes.isEmpty) {
                        return TabBarLoadingWidget();
                      } else {
                        return TabBarWidget(
                          initialSelectedId: "",
                          tag: 'hours',
                          tabs: List.generate(controller.nightTimes.length, (
                            index,
                          ) {
                            final _time = controller.nightTimes
                                .elementAt(index)
                                .elementAt(0);
                            bool _available = controller.nightTimes
                                .elementAt(index)
                                .elementAt(1);
                            if (_available) {
                              return ChipWidget(
                                backgroundColor: Get.theme.colorScheme.secondary
                                    .withOpacity(0.2),
                                style:
                                    Get.textTheme.bodyLarge?.merge(
                                      TextStyle(
                                        color: Get.theme.colorScheme.secondary,
                                      ),
                                    ) ??
                                    TextStyle(
                                      color: Get.theme.colorScheme.secondary,
                                    ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 15,
                                ),
                                tag: 'hours',
                                text: DateFormat(
                                  'HH:mm',
                                ).format(DateTime.parse(_time).toLocal()),
                                id: _time,
                                onSelected: (id) {
                                  controller.booking.update((val) {
                                    val?.bookingAt = DateTime.parse(
                                      id,
                                    ).toLocal();
                                  });
                                },
                              );
                            } else {
                              return RawChip(
                                elevation: 0,
                                label: Text(
                                  DateFormat(
                                    'HH:mm',
                                  ).format(DateTime.parse(_time).toLocal()),
                                  style: Get.textTheme.bodySmall,
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 15,
                                ),
                                backgroundColor: Get.theme.focusColor
                                    .withOpacity(0.1),
                                selectedColor: Get.theme.colorScheme.secondary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                showCheckmark: false,
                                pressElevation: 0,
                              ).marginSymmetric(horizontal: 5);
                            }
                          }),
                        );
                      }
                    }),
                  ],
                ),
              ),

              Obx(() {
                if (!controller.booking.value.canBookingAtSalon)
                  return SizedBox();

                // 🧠 Ensure salon address is set if default selected
                if (controller.atSalon.value &&
                    controller.booking.value.address == null) {
                  controller.booking.update((val) {
                    val?.address = Address(
                      id: '',
                      address: controller.booking.value.salon.address.address,
                      latitude: controller.booking.value.salon.address.latitude,
                      longitude:
                          controller.booking.value.salon.address.longitude,
                    );
                  });
                }

                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: Ui.getBoxDecoration(
                    color: controller.getColor(controller.atSalon.value),
                  ),
                  child: Theme(
                    data: ThemeData(
                      radioTheme: RadioThemeData(
                        fillColor: WidgetStateProperty.resolveWith<Color>(
                          (states) => Get.theme.primaryColor,
                        ),
                      ),
                    ),
                    child: RadioListTile(
                      value: true,
                      groupValue: controller.atSalon.value,
                      onChanged: (value) {
                        controller.toggleAtSalon(value);
                        controller.booking.update((val) {
                          val?.address = Address(
                            id: '',
                            address:
                                controller.booking.value.salon.address.address,
                            latitude:
                                controller.booking.value.salon.address.latitude,
                            longitude: controller
                                .booking
                                .value
                                .salon
                                .address
                                .longitude,
                          );
                        });
                      },
                      title: Text(
                        "At Salon".tr,
                        style: controller.getTextTheme(
                          controller.atSalon.value,
                        ),
                      ).paddingSymmetric(vertical: 20),
                    ),
                  ),
                );
              }),

              Obx(() {
                if (!controller.booking.value.canBookingAtCustomerAddress)
                  return SizedBox();

                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: Ui.getBoxDecoration(
                    color: controller.getColor(!controller.atSalon.value),
                  ),
                  child: Theme(
                    data: ThemeData(
                      radioTheme: RadioThemeData(
                        fillColor: WidgetStateProperty.resolveWith<Color>((
                          states,
                        ) {
                          return Get.theme.primaryColor;
                        }),
                      ),
                    ),
                    child: RadioListTile(
                      value: false,
                      groupValue: controller.atSalon.value,
                      onChanged: (value) {
                        controller.toggleAtSalon(value);

                        if (controller.addresses.isNotEmpty) {
                          final firstAddress = controller.addresses.first;
                          controller.booking.update((val) {
                            val?.address = firstAddress;
                          });
                          Get.find<SettingsService>().address.value =
                              firstAddress;
                          print("User Address: ${firstAddress.address}");
                        }
                      },
                      title: Text(
                        "At your address".tr,
                        style: controller.getTextTheme(
                          !controller.atSalon.value,
                        ),
                      ).paddingSymmetric(vertical: 20),
                    ),
                  ),
                );
              }),

              Obx(() {
                return AnimatedOpacity(
                  opacity: controller.atSalon.value ? 0 : 1,
                  duration: Duration(milliseconds: 300),
                  child: AnimatedContainer(
                    height: controller.atSalon.value ? 0 : 230,
                    duration: Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: controller.atSalon.value ? 0 : 10,
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: controller.atSalon.value ? 0 : 20,
                    ),
                    decoration: Ui.getBoxDecoration(),
                    child: ListView(
                      primary: false,
                      shrinkWrap: true,
                      children: [
                        Row(
                          children: [
                            SizedBox(width: 20),
                            Expanded(
                              child: Text(
                                "Your Addresses".tr,
                                style: Get.textTheme.bodyLarge,
                              ),
                            ),
                            SizedBox(width: 4),
                            MaterialButton(
                              padding: EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 14,
                              ),
                              onPressed: () {
                                Get.toNamed(Routes.SETTINGS_ADDRESS_PICKER);
                              },
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              color: Get.theme.colorScheme.secondary
                                  .withOpacity(0.1),
                              child: Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 6,
                                children: [
                                  Text(
                                    "New".tr,
                                    style: Get.textTheme.titleMedium,
                                  ),
                                  Icon(
                                    Icons.my_location,
                                    color: Get.theme.colorScheme.secondary,
                                    size: 20,
                                  ),
                                ],
                              ),
                              elevation: 0,
                            ),
                            SizedBox(width: 20),
                          ],
                        ),
                        SizedBox(height: 10),
                        Obx(() {
                          if (controller.addresses.isEmpty) {
                            return TabBarLoadingWidget();
                          } else {
                            return TabBarWidget(
                              initialSelectedId: "",
                              tag: 'addresses',
                              tabs: List.generate(controller.addresses.length, (
                                index,
                              ) {
                                final _address = controller.addresses.elementAt(
                                  index,
                                );
                                return ChipWidget(
                                  backgroundColor: Get
                                      .theme
                                      .colorScheme
                                      .secondary
                                      .withOpacity(0.2),
                                  style:
                                      Get.textTheme.bodyLarge?.merge(
                                        TextStyle(
                                          color:
                                              Get.theme.colorScheme.secondary,
                                        ),
                                      ) ??
                                      TextStyle(
                                        color: Get.theme.colorScheme.secondary,
                                      ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 5,
                                    vertical: 15,
                                  ),
                                  tag: 'addresses',
                                  text: _address.getDescription,
                                  id: index,
                                  onSelected: (id) {
                                    controller.booking.update((val) {
                                      val!.address = _address;
                                    });
                                    Get.find<SettingsService>().address.value =
                                        _address;
                                  },
                                );
                              }),
                            );
                          }
                        }),
                        SizedBox(height: 15),
                        Row(
                          children: [
                            SizedBox(width: 20),
                            Icon(
                              Icons.place_outlined,
                              color: Get.theme.focusColor,
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Obx(() {
                                return Text(
                                  controller.booking.value.address.address ??
                                      "Select an address".tr,
                                  style: Get.textTheme.bodyMedium,
                                );
                              }),
                            ),
                            SizedBox(width: 20),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
              TextFieldWidget(
                onChanged: (input) => controller.booking.value.hint = input,
                hintText:
                    "Is there anything else you would like us to know?".tr,
                labelText: "Hint".tr,
                iconData: Icons.description_outlined,
              ),
              TextFieldWidget(
                onChanged: (input) {
                  // Update booking reactively
                  controller.booking.update((val) {
                    if (val?.coupon != null) val!.coupon.code = input;
                  });
                },

                hintText: "COUPON01".tr,
                labelText: "Coupon Code".tr,
                iconData: Icons.confirmation_number_outlined,
                style: Get.textTheme.bodyMedium ?? TextStyle(),
                suffixIcon: MaterialButton(
                  onPressed: () {
                    controller.validateCoupon();
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  color: Get.theme.focusColor.withOpacity(0.1),
                  child: Text("Apply".tr, style: Get.textTheme.bodyLarge),
                  elevation: 0,
                ).marginSymmetric(vertical: 4),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildBlockButtonWidget(Booking _booking) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: Get.theme.primaryColor,
        borderRadius: BorderRadius.all(Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Get.theme.focusColor.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Obx(() {
        return Row(
          children: [
            Expanded(
              child: BlockButtonWidget(
                text: Stack(
                  alignment: AlignmentDirectional.centerEnd,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        "Continue".tr,
                        textAlign: TextAlign.center,
                        style:
                            Get.textTheme.headlineSmall?.merge(
                              TextStyle(color: Get.theme.primaryColor),
                            ) ??
                            TextStyle(color: Get.theme.primaryColor),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Get.theme.primaryColor,
                      size: 20,
                    ),
                  ],
                ),
                color: Get.theme.colorScheme.secondary,
                onPressed: () {
          

                  final isRegistered = Get.isRegistered<TabBarController>(
                    tag: 'hours',
                  );

                  if (!isRegistered) {
                    Get.put(TabBarController(), tag: 'hours', permanent: true);
                  }

                  final tabController = Get.find<TabBarController>(
                    tag: 'hours',
                  );

                  if (tabController.selectedId.value.isNotEmpty) {
                    Get.toNamed(Routes.BOOKING_SUMMARY);
                  }
                },
              ),
            ),
            SizedBox(width: 20),
            Wrap(
              direction: Axis.vertical,
              spacing: 2,
              children: [
                Text("Subtotal".tr, style: Get.textTheme.bodySmall),
                Ui.getPrice(
                  controller.booking.value.getSubtotal() -
                      controller.booking.value.getCouponValue(),
                  style: Get.textTheme.headlineSmall,
                ),
              ],
            ),
          ],
        );
      }),
    );
  }
}
