import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/edit_address_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';

export 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';

/// 新增地址页
@GetXRouteGetPage(name: AddressPageKeys.addAddressPage, binding: AddressBinding)
class AddAddressPage extends StatelessWidget {
  final _editAddressController = Get.put(EditAddressController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DSNavBar(
        onLeadingPress: () {
          Get.back<dynamic>();
        },
        title: DSText(
          data: '新增地址',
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
    // ignore: avoid_unnecessary_containers
    return Container(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 20),
            color: DSColors.white,
            child: Column(
              children: [
                DSField(
                  value: _editAddressController.customerAddress.linkman,
                  hint: '收货人',
                  change: (val) {
                    _editAddressController.customerAddress.linkman = val;
                  },
                ),
                const DSDivider(),
                Container(
                  height: 50,
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                  child: TextField(
                    onChanged: (val) {
                      _editAddressController.customerAddress.phone = val;
                    },
                    decoration: InputDecoration(
                      hintText: "手机号码",
                      hintStyle:
                          TextStyle(color: DSColors.black12, fontSize: 15),
                      border: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                    keyboardType: TextInputType.number, //限定数字键盘
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                    ],
                  ),
                ),
                const DSDivider(),
                Container(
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
                SizedBox(
                  height: 90,
                  // padding: const EdgeInsets.only(left: 5.0),
                  // alignment: Alignment.topLeft,
                  child: TextField(
                    maxLines: 3,
                    // maxLength: 100,
                    decoration: InputDecoration(
                      hintText: "详细地址",
                      hintStyle:
                          TextStyle(color: DSColors.black12, fontSize: 15),
                      border: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (val) {
                      _editAddressController.customerAddress.address = val;
                    },
                  ),
                ),
              ],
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
        ],
      ),
    );
  }
}
