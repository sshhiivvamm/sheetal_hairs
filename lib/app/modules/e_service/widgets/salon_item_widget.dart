import 'dart:math';

import 'package:beautysalon/common/ui.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';

import '../../../models/salon_model.dart';

class SalonItemWidget extends StatelessWidget {
  final Salon salon;

  SalonItemWidget({Key? key, required this.salon}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            child: CachedNetworkImage(
              height: 65,
              width: 65,
              fit: BoxFit.cover,
              imageUrl: salon.firstImageThumb,
              placeholder: (context, url) => Image.asset(
                'assets/img/loading.gif',
                fit: BoxFit.cover,
                height: 65,
                width: 65,
              ),
              errorWidget: (context, url, error) => Icon(Icons.error_outline),
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  salon.name,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                  maxLines: 2,
                  style: Theme.of(context).textTheme.bodyMedium!.merge(
                    TextStyle(
                      color: Theme.of(context).hintColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Html(
                  data: (salon.description ?? '').length > 80
                      ? '${(salon.description ?? '').substring(0, 80)}...'
                      : (salon.description ?? ''),

                  shrinkWrap: true,
                  style: {
                    '': Style(
                      height: Height(1.3),
                      textAlign: TextAlign.center,
                      color: Theme.of(context).hintColor.withOpacity(0.8),
                      fontSize: FontSize(25),
                      fontStyle: FontStyle.normal,
                    ),
                  },
                ),
                SizedBox(height: 8),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.secondary.withOpacity(0.9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  salon.rate.toStringAsFixed(1),
                  style: Theme.of(context).textTheme.bodySmall!.merge(
                    TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(width: 4),
                Icon(
                  Icons.star,
                  color: Theme.of(context).primaryColor,
                  size: 14,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
