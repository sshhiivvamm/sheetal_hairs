import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/ui.dart';
import '../../../providers/laravel_provider.dart';
import '../../../services/settings_service.dart';
import '../../global_widgets/circular_loading_widget.dart';
import '../controllers/address_controller.dart';

class AddressesView extends GetView<AddressController> {
  final bool hideAppBar;

  AddressesView({this.hideAppBar = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: hideAppBar
            ? null
            : AppBar(
                title: Text(
                  "My Addresses".tr,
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
              ),
        body: RefreshIndicator(
          onRefresh: () async {
            Get.find<LaravelApiClient>().forceRefresh();
            await controller.refreshAddresses(showMessage: true);
            Get.find<LaravelApiClient>().unForceRefresh();
          },
          child: Obx(() {
            return ListView(
              primary: true,
              children: [
                if (controller.addresses.isEmpty) CircularLoadingWidget(height: 300),
                if (controller.addresses.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Text(
                        "No addresses found".tr,
                        style: Get.textTheme.bodyLarge ?? TextStyle(),
                      ),
                    ),
                  ),
                if (controller.addresses.isNotEmpty)
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 5),
                    margin: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    decoration: Ui.getBoxDecoration(),
                    child: Column(
                      children: List.generate(controller.addresses.length, (index) {
                        var _address = controller.addresses.elementAt(index);
                        return Obx(() {
                          return RadioListTile(
                            value: _address,
                            groupValue: Get.find<SettingsService>().address.value,
                            activeColor: Get.theme.colorScheme.secondary,
                            onChanged: (value) {
                              Get.find<SettingsService>().address.value = value!;
                            },
                            title: Text(_address.description, style: Get.textTheme.bodyMedium ?? TextStyle()),
                            subtitle: Text(_address.address, style: Get.textTheme.labelSmall ?? TextStyle()),
                          ).paddingSymmetric(vertical: 10);
                        });
                      }).toList(),
                    ),
                  )
              ],
            );
          }),
        ));
  }
}
