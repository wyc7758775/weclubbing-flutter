import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/edit_address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';

/// 地址
class GoodsAddress extends GetView<AddressController> {
  ///
  GoodsAddress({Key? key, required this.goods}) : super(key: key);

  ///
  final GetGoodsInfoResponseData goods;

  ///
  final goodsController = Get.find<GoodsInfoController>();

  ///
  final userController = Get.find<UserController>();

  ///
  final _editAddressController = Get.find<EditAddressController>();

  ///
  final nameController = TextEditingController();

  ///
  final phoneController = TextEditingController();

  ///
  final addController = TextEditingController();

  /// 收货地址标题
  TextStyle get title1 => TextStyle(fontSize: 14, color: DSColors.black3);

  /// 收货地址内容
  TextStyle get content => TextStyle(fontSize: 14, color: DSColors.black3);
  @override
  Widget build(BuildContext context) {
    /// 收货人
    final String name = controller.customerChooseAddress.linkman ?? "";

    /// 手机
    final String phone = controller.customerChooseAddress.phone ?? "";

    /// 地址
    final String address = controller.customerChooseAddress.address ?? "";

    /// 是否支持退货
    final _returnAble = goods.product?.returnAble == 1 ? "支持退货退款" : "不支持退货退款";

    nameController.text = userController.userInfo.name ?? '';
    phoneController.text = userController.userInfo.phone ?? '';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      color: DSColors.white,
      child: Column(
        children: [
          name != ""
              ? Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "收货地址",
                          style:
                              TextStyle(fontSize: 14, color: DSColors.black3),
                        ),
                        DSTouchable(
                          onPress: () {
                            Get.toNamed<dynamic>(
                              AddressPageKeys.receivingAddressPage,
                              parameters: {"needBack": "false"},
                            );
                          },
                          child: Row(
                            children: [
                              Text(
                                "地址管理",
                                style: TextStyle(
                                    fontSize: 14, color: DSColors.black3),
                              ),
                              Icon(Icons.keyboard_arrow_right,
                                  color: DSColors.black6, size: 18)
                            ],
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                name,
                                style: TextStyle(
                                    color: DSColors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(
                                phone,
                                style: TextStyle(
                                    color: DSColors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "${controller.customerChooseAddress.provinceName}"
                                  "${controller.customerChooseAddress.cityName}"
                                  "${controller.customerChooseAddress.areaName}"
                                  "$address",
                                  style: TextStyle(
                                    color: DSColors.black6,
                                    fontSize: 12,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : inPut(context),
          Row(
            children: [
              Text(
                _returnAble,
                style: TextStyle(fontSize: 14, color: DSColors.black),
              )
            ],
          )
        ],
      ),
    );
  }

  ///  地址输入区域
  Widget inPut(BuildContext context) {
    return Container(
      color: DSColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("收货地址", style: content),
          addItem("姓名：", nameController),
          addItem("手机号：", phoneController, TextInputType.phone),
          Row(
            children: [
              DSTouchable(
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
                      temp.areaName = _editAddressController.cityData[index[0]]
                          .children![index[1]].children![index[2]].name;
                      temp.areaCode = code[2].toString();
                      _editAddressController.customerAddress = temp;
                    },
                  );
                },
                child: Row(
                  children: [
                    Text("省 市 区:", style: title1),
                    const SizedBox(width: 12),
                    SizedBox(
                        width: 200,
                        child: Flexible(
                            child: Obx(() => Text(
                                _editAddressController
                                            .customerAddress.provinceName ==
                                        null
                                    ? '请选择所在地址'
                                    : "${_editAddressController.customerAddress.provinceName}"
                                        "${_editAddressController.customerAddress.cityName}"
                                        "${_editAddressController.customerAddress.areaName}",
                                style: content)))),
                  ],
                ),
              ),
              Expanded(child: Container()),
              DSTouchable(
                  onPress: () {
                    locationPicker();
                  },
                  child: Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 20),
                      Text('定位', style: content),
                    ],
                  ))
            ],
          ),
          addItem("详细地址：", addController),
          SizedBox(
              height: 30,
              child: DSCheckbox(
                padding: EdgeInsets.zero,
                value: true,
                title: Text("记录并保存到\"我的收货地址\"", style: title1),
              )),
        ],
      ),
    );
  }

  ///  地址item
  Widget addItem(String title, TextEditingController controller,
      [TextInputType? type]) {
    return Row(
      children: [
        Text(title, style: title1),
        Flexible(
          child: TextField(
            controller: controller,
            textAlign: TextAlign.right,
            decoration: const InputDecoration(
                border: InputBorder.none, counterText: ''),
            keyboardType: type,
            maxLength: type != null ? 11 : 10,
          ),
        ),
      ],
    );
  }

  /// 选则地址
  void locationPicker() {
    Get.toNamed<dynamic>(AddressPageKeys.locationPicker)!
        .then((dynamic value) async {
      final list = _editAddressController.allCity;
      if (value != null) {
        value = value as AmapPoisPois;
        var pIndex =
            list.indexWhere((element) => element.txCode == value.adcode);
        var aIndex =
            list.indexWhere((element) => element.txCode == value.pcode);
        var cIndex =
            list.indexWhere((element) => element.name == value.cityname);
        var temp = _editAddressController.customerAddress;
        temp.provinceName = list[aIndex].name;
        temp.provinceCode = list[aIndex].code;
        temp.cityName = list[cIndex].name;
        temp.cityCode = list[cIndex].code;
        temp.areaName = list[pIndex].name;
        temp.areaCode = list[pIndex].code;
        addController.text = value.address ?? '';
        temp.address = value.address;
        _editAddressController.customerAddress = temp;
      }
    });
  }
}
