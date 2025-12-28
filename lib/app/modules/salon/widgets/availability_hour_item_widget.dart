/*
 * File name: availability_hour_item_widget.dart
 * Last modified: 2022.03.14 at 19:14:30
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AvailabilityHourItemWidget extends StatelessWidget {
  const AvailabilityHourItemWidget({
    super.key,
    required this.availabilityHour,
    required this.isClosed, required List<String> data,
  });

  final MapEntry<String, List<String>> availabilityHour;
  final List<String> isClosed;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            children: [
                  Text(availabilityHour.key.tr).paddingSymmetric(vertical: 5),
                ] +
                List.generate(isClosed.length, (index) {
                  return Text(
                    isClosed.elementAt(index),
                    style: Get.textTheme.labelSmall ?? TextStyle(),
                  );
                }),
            crossAxisAlignment: CrossAxisAlignment.start,
          ),
        ),
        Column(
          children: List.generate(availabilityHour.value.length, (index) {
            return Container(
              margin: EdgeInsets.symmetric(vertical: 3),
              width: 125,
              child: Text(
                availabilityHour.value.elementAt(index),
                style: Get.textTheme.bodyLarge ?? TextStyle(),
                textAlign: TextAlign.center,
              ),
              decoration: BoxDecoration(
                color: Get.theme.focusColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            );
          }),
          //mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
        ),
      ],
    );
  }
}
