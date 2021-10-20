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

export 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';

/// 编辑地址页
@GetXRouteGetPage(
    name: AddressPageKeys.editAddressPage, binding: AddressBinding)
class EditAddressPage extends StatelessWidget {
  ///  控制器
  final _editAddressController = Get.put(EditAddressController());

  ///  获取上个页面的传参
  final _customerAddress = Get.arguments as CustomerAddress;

  ///  初始化文本控制器
  final _textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    _editAddressController.customerAddress = _customerAddress;
    _textController.text = _editAddressController.customerAddress.address ?? '';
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
                    style: TextStyle(color: DSColors.black9, fontSize: 14),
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
        Container(
          padding: const EdgeInsets.only(top: 20),
          color: DSColors.white,
          child: Obx(
            () => DSField(
              value: _editAddressController.customerAddress.linkman,
              change: (val) {
                _editAddressController.customerAddress.linkman = val;
              },
            ),
          ),
        ),
        const DSDivider(),
        Container(
          height: 50,
          color: DSColors.white,
          padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
          child: DSField(
            value: _editAddressController.customerAddress.phone,
            change: (val) {
              _editAddressController.customerAddress.phone = val;
            },
          ),
        ),
        const DSDivider(),
        Container(
          color: DSColors.white,
          padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
          child: DSCell(
            onPress: () {
              DSToast.show(text: '弹出城市省市区（县）选择器');
            },
            titleWidget: const DSText(data: '弹出城市省市区（县）选择器'),
            rightIconWidget: DSTouchable(
              onPress: () {
                DSToast.show(text: '地图选坐标，未实现');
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
                      fontSize: 14,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
        Container(
          height: 90,
          color: DSColors.white,
          // padding: const EdgeInsets.only(left: 5.0),
          // alignment: Alignment.topLeft,
          child: TextField(
            controller: _textController,
            maxLines: 3,
            // maxLength: 100,
            decoration: InputDecoration(
              hintText: "详细地址",
              hintStyle: TextStyle(color: DSColors.black12, fontSize: 15),
              border: const OutlineInputBorder(
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (val) {
              _editAddressController.customerAddress.address = val;
            },
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Container(
          height: 50,
          color: DSColors.white,
          child: Row(
            children: [
              const SizedBox(
                width: 10,
              ),
              DSText(
                data: '设置为默认地址',
                style: TextStyle(color: DSColors.black, fontSize: 14),
              ),
              Expanded(child: Container()),
              Obx(
                () => DSSwitch(
                  onChange: ({required bool value}) {
                    _editAddressController.changeDefault(value);
                  },
                  value: _editAddressController.switchValues,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
            ],
          ),
        ),
        const DSDivider(),
        SizedBox(
          height: 50,
          child: DSCell(
            onPress: () {
              _editAddressController.deleteAddress();
            },
            border: false,
            titleWidget: DSText(
              data: '删除收货地址',
              style: TextStyle(color: DSColors.red, fontSize: 14),
            ),
          ),
        ),
      ],
    );
  }
}
