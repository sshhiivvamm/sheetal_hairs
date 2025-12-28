/*
 * File name: payment_details_widget.dart
 * Last modified: 2022.02.12 at 01:39:43
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/ui.dart';
import '../../../models/booking_model.dart';
import 'booking_row_widget.dart';

class PaymentDetailsWidget extends StatelessWidget {
  const PaymentDetailsWidget({
     Key? key,
    required Booking booking,
  })  : _booking = booking,
        super(key: key);

  final Booking _booking;

  @override
  Widget build(BuildContext context) {
    List<Widget> _paymentDetails = [
      Column(
        children: List.generate(_booking.taxes.length, (index) {
          var _tax = _booking.taxes.elementAt(index);
          return BookingRowWidget(
              descriptionFlex: 0,
              value: "",
              valueFlex: 0,
              valueStyle: TextStyle(),
              key: Key("tax_${_tax.id}"),
              description: _tax.name,
              child: Align(
                alignment: Alignment.centerRight,
                child: _tax.type == 'percent'
                    ? Text(_tax.value.toString() + '%', style: Get.textTheme.bodyLarge ?? TextStyle())
                    : Ui.getPrice(
                        _tax.value,
                        style: Get.textTheme.bodyLarge ?? TextStyle(),
                      ),
              ),
              hasDivider: (_booking.taxes.length - 1) == index);
        }),
      ),
      BookingRowWidget(
        descriptionFlex: 0,
        value: "",
        valueFlex: 0,
        valueStyle: TextStyle(),
        description: "Tax Amount".tr,
        child: Align(
          alignment: Alignment.centerRight,
          child: Ui.getPrice(_booking.getTaxesValue(), style: Get.textTheme.titleSmall ?? TextStyle()),
        ),
        hasDivider: false,
      ),
      BookingRowWidget(
          descriptionFlex: 0,
          value: "",
          valueFlex: 0,
          valueStyle: TextStyle(),
          description: "Subtotal".tr,
          child: Align(
            alignment: Alignment.centerRight,
            child: Ui.getPrice(_booking.getSubtotal(), style: Get.textTheme.titleSmall ?? TextStyle()),
          ),
          hasDivider: true),
      if ((_booking.getCouponValue() > 0))
        BookingRowWidget(
            descriptionFlex: 0,
            value: "",
            valueFlex: 0,
            valueStyle: TextStyle(),
            description: "Coupon".tr,
            child: Align(
              alignment: Alignment.centerRight,
              child: Wrap(
                children: [
                  Text(' - ', style: Get.textTheme.bodyLarge ?? TextStyle()),
                  Ui.getPrice(_booking.getCouponValue(), style: Get.textTheme.bodyLarge ?? TextStyle()),
                ],
              ),
            ),
            hasDivider: true),
      BookingRowWidget(
        descriptionFlex: 0,
        value: "",
        valueFlex: 0,
        valueStyle: TextStyle(),
        key: Key("total"),
        description: "Total Amount".tr,
        hasDivider: true,
        child: Align(
          alignment: Alignment.centerRight,
          child: Ui.getPrice(_booking.getTotal(), style: Get.textTheme.titleLarge ?? TextStyle()),
        ),
      ),
    ];
    _booking.eServices.forEach((_eService) {
      var _options = _booking.options.where((option) => option.eServiceId == _eService.id);
      _paymentDetails.insert(
        0,
        Wrap(
          children: [
            BookingRowWidget(
              descriptionFlex: 0,
              value: "",
              valueFlex: 0,
              valueStyle: TextStyle(),
              description: _eService.name,
              child: Align(
                alignment: Alignment.centerRight,
                child: Ui.getPrice(_eService.getPrice, style: Get.textTheme.titleSmall ?? TextStyle()),
              ),
              hasDivider: true,
            ),
            Column(
              children: List.generate(_options.length, (index) {
                var _option = _options.elementAt(index);
                return BookingRowWidget(
                    descriptionFlex: 0,
                    value: "",
                    valueFlex: 0,
                    valueStyle: TextStyle(),
                    key: Key("option_${_option.id}"),
                    description: _option.name,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Ui.getPrice(_option.price, style: Get.textTheme.bodyLarge ?? TextStyle()),
                    ),
                    hasDivider: (_options.length - 1) == index);
              }),
            ),
          ],
        ),
      );
    });
    return Column(
      children: _paymentDetails,
    );
  }
}
