import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/edit_address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';

/// 编辑地址页
@GetXRouteGetPage(
    name: AddressPageKeys.editAddressPage, binding: AddressBinding)
class EditAddressPage extends StatelessWidget {
  ///  控制器
  final _editAddressController = Get.find<EditAddressController>();

  ///  获取上个页面的传参
  final _customerAddress = Get.arguments as CustomerAddress;

  ///  初始化文本控制器
  final _textController = TextEditingController();

  ///
  EditAddressPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    _editAddressController.customerAddress = _customerAddress;
    _textController.text = _editAddressController.customerAddress.address ?? '';
    return PageWidget(
      titleLabel: '编辑地址',
      body: Container(
          margin: const EdgeInsets.only(top: 12), child: getContent(context)),
      backgroundColor: DSColors.color_F8,
      action: [
        DSTouchable(
            onPress: () {
              _editAddressController.deleteAddress();
            },
            child: Row(
              children: [
                Text(
                  '删除',
                  style:
                      TextStyle(color: DSColors.main_color_blue, fontSize: 16),
                ),
              ],
            ))
      ],
    );
  }

  ///body 内容
  Widget getContent(BuildContext context) {
    return Column(
      children: [
        Container(
            padding: const EdgeInsets.only(right: 12),
            color: DSColors.white,
            child: Row(
              children: [
                Text(
                  '收货人',
                  style: TextStyle(color: DSColors.black3, fontSize: 16),
                ),
                Obx(
                  () => TextField(
                    controller: TextEditingController()
                      ..text =
                          _editAddressController.customerAddress.linkman ?? '',
                    decoration: const InputDecoration(border: InputBorder.none),
                    onChanged: (val) {
                      _editAddressController.customerAddress.linkman = val;
                    },
                  ),
                ),
              ],
            )),
        const DSDivider(),
        Container(
          height: 50,
          color: DSColors.white,
          padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
          child: TextField(
            controller: TextEditingController()
              ..text = _editAddressController.customerAddress.phone ?? '',
            onChanged: (val) {
              _editAddressController.customerAddress.phone = val;
            },
          ),
        ),
        const DSDivider(),
        Container(
          color: DSColors.white,
          height: 50,
          child: Row(
            children: [
              const SizedBox(width: 12),
              Expanded(
                child: Obx(() => DSTouchable(
                      onPress: () {
                        //创建焦点以防止键盘遮盖住地址选择器
                        FocusScope.of(context).requestFocus(FocusNode());
                        DSPickerCascade.show(
                          level: 3,
                          textStyle: const TextStyle(fontSize: 10),
                          data: _editAddressController.cityData,
                          onConfirm: (code, index) {
                            var temp = _editAddressController.customerAddress;
                            temp.provinceName =
                                _editAddressController.cityData[index[0]].name;
                            temp.provinceCode = code[0].toString();
                            temp.cityName = _editAddressController
                                .cityData[index[0]].children![index[1]].name;
                            temp.cityCode = code[1].toString();
                            temp.areaName = _editAddressController
                                .cityData[index[0]]
                                .children![index[1]]
                                .children![index[2]]
                                .name;
                            temp.areaCode = code[2].toString();
                            _editAddressController.customerAddress = temp;
                          },
                        );
                      },
                      child: Row(
                        children: [
                          DSText(
                              style: TextStyle(
                                  color: DSColors.black, fontSize: 14),
                              data:
                                  "${_editAddressController.customerAddress.provinceName}"
                                  "${_editAddressController.customerAddress.cityName}"
                                  "${_editAddressController.customerAddress.areaName}"),
                        ],
                      ),
                    )),
              ),
              Expanded(child: Container()),
              DSTouchable(
                onPress: locationPicker,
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
                    ),
                    const SizedBox(width: 12)
                  ],
                ),
              ),
              const SizedBox(width: 12),
            ],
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
              _editAddressController.saveAdder();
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

  /// 选则地址
  void locationPicker() {
    Get.toNamed<dynamic>(AddressPageKeys.locationPicker)!.then((dynamic value) {
      if (value != null) {
        value = value as AmapPoisPois;
        var temp = _editAddressController.customerAddress;
        temp.provinceName = value.pname;
        temp.provinceCode = value.pcode;
        temp.cityName = value.cityname;
        temp.cityCode = value.citycode;
        temp.areaName = value.adname;
        temp.areaCode = value.adcode;
        _editAddressController.customerAddress = temp;
      }
    });
  }
}
