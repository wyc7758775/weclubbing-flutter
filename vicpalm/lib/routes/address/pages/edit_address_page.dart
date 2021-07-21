import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/edit_address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';

/// 编辑地址页
@GetXRouteGetPage(
    name: AddressPageKeys.editAddressPage, binding: AddressBinding)
class EditAddressPage extends StatelessWidget {
  final _editAddressController = Get.put(EditAddressController());
  final _customerAddress = Get.arguments as CustomerAddress;
  @override
  Widget build(BuildContext context) {
    _editAddressController.customerAddress = _customerAddress;

    return Scaffold(
      appBar: DSNavBar(
        onLeadingPress: () {
          Get.back<dynamic>();
        },
        title: DSText(
          data: '编辑地址',
          style: TextStyle(color: DSColors.black),
        ),
        actions: [
          DSTouchable(
              onPress: () {
                _editAddressController.saveAdder();
              },
              child: Row(
                children: [
                  DSText(
                    data: '保存',
                    style: TextStyle(color: DSColors.black, fontSize: 14),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                ],
              ))
        ],
      ),
      body: getContent(context),
    );
  }

  ///body 内容
  Widget getContent(BuildContext context) {
    return Column(
      children: [
        DSCell(
          titleWidget: Obx(
            () => DSField(
              value: _editAddressController.customerAddress.linkman,
              change: (val) {
                _editAddressController.customerAddress.linkman = val;
              },
            ),
          ),
        ),
        DSCell(
          titleWidget: DSField(
            value: _editAddressController.customerAddress.phone,
            change: (val) {
              _editAddressController.customerAddress.phone = val;
            },
          ),
        ),
        DSCell(
          titleWidget: DSText(
            data: '获取地址未实现',
            style: TextStyle(color: DSColors.black),
          ),
          rightIconWidget: DSTouchable(
            onPress: () {
              DSToast.show(text: '进入地图获取定位');
            },
            child: Row(
              children: [
                DSIcon(
                  icon: DSIcons.locationO,
                  color: DSColors.black,
                ),
                DSText(
                  data: '定位',
                  style: TextStyle(
                    color: DSColors.black,
                  ),
                )
              ],
            ),
          ),
        ),
        DSCell(
          titleWidget: DSField(
            value: _editAddressController.customerAddress.address,
            change: (val) {
              _editAddressController.customerAddress.address = val;
            },
          ),
        ),
        const SizedBox(
          height: 25,
        ),
        DSCell(
          titleWidget: DSText(
            data: '设置为默认地址',
            style: TextStyle(color: DSColors.black, fontSize: 16),
          ),
          rightIconWidget: Obx(
            () => DSSwitch(
              onChange: ({required bool value}) {
                _editAddressController.changeDefault(value);
              },
              value: _editAddressController.switchValues,
            ),
          ),
        ),
        DSCell(
          onPress: () {
            _editAddressController.deleteAddress();
          },
          titleWidget: DSText(
            data: '删除收货地址',
            style: TextStyle(color: DSColors.red),
          ),
        ),
      ],
    );
  }
}
