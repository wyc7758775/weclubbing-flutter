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
class EditAddressPage extends StatefulWidget {
  ///
  const EditAddressPage({Key? key}) : super(key: key);

  @override
  _EditAddressPageState createState() => _EditAddressPageState();
}

class _EditAddressPageState extends State<EditAddressPage> {
  ///  控制器
  final _editAddressController = Get.find<EditAddressController>();

  ///  获取上个页面的传参
  final _customerAddress = Get.arguments as CustomerAddress;

  ///  初始化文本控制器
  final _textController = TextEditingController();

  ///  初始化文本控制器
  final _nameController = TextEditingController();

  ///  初始化文本控制器
  final _phoneController = TextEditingController();

  ///  小标题字体样式
  TextStyle get title1 => TextStyle(color: DSColors.black3, fontSize: 16);

  ///  内容字体样式
  TextStyle get content => TextStyle(color: DSColors.black3, fontSize: 16);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _editAddressController.customerAddress = _customerAddress;
    _textController.text = _editAddressController.customerAddress.address ?? "";
    _nameController.text = _editAddressController.customerAddress.linkman ?? "";
    _phoneController.text = _editAddressController.customerAddress.phone ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: '编辑地址',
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
      body: Container(
          margin: const EdgeInsets.only(top: 12), child: getContent(context)),
    );
  }

  ///body 内容
  Widget getContent(BuildContext context) {
    return Container(
      color: DSColors.color_F8,
      child: Column(
        children: [
          Container(
            color: DSColors.white,
            height: 48,
            child: Row(
              children: [
                const SizedBox(width: 12),
                Text('收货人', style: title1),
                const SizedBox(width: 40),
                Expanded(
                  child: TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                        border: InputBorder.none, counterText: ''),
                    maxLength: 8,
                    onChanged: (val) {
                      _editAddressController.customerAddress.linkman = val;
                    },
                  ),
                ),
              ],
            ),
          ),
          fenGeXian,
          Container(
              height: 48,
              color: DSColors.white,
              padding: const EdgeInsets.fromLTRB(12, 0, 0, 0),
              child: Row(
                children: [
                  Text('手机号码', style: title1),
                  const SizedBox(width: 24),
                  Expanded(
                    child: TextField(
                      controller: _phoneController,
                      maxLength: 11,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                          border: InputBorder.none, counterText: ''),
                      onChanged: (val) {
                        _editAddressController.customerAddress.phone = val;
                      },
                    ),
                  ),
                ],
              )),
          fenGeXian,
          Container(
            color: DSColors.white,
            height: 48,
            padding: const EdgeInsets.fromLTRB(12, 0, 0, 0),
            child: Row(
              children: [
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
                              temp.provinceName = _editAddressController
                                  .cityData[index[0]].name;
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
                            Text('所在地区', style: title1),
                            const SizedBox(width: 24),
                            Flexible(
                              child: Text(
                                "${_editAddressController.customerAddress.provinceName}"
                                "${_editAddressController.customerAddress.cityName}"
                                "${_editAddressController.customerAddress.areaName}",
                                style: content,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                      )),
                ),
                DSImage.asset('assets/images/icon_forward@3x.png',
                    width: 16, height: 16),
                const SizedBox(width: 16),
              ],
            ),
          ),
          fenGeXian,
          Container(
              height: 94,
              color: DSColors.white,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                      padding: const EdgeInsets.only(top: 12, left: 12),
                      child: Text('详细地址', style: title1)),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(0, 13, 51, 0),
                      child: TextField(
                        controller: _textController,
                        maxLines: 2,
                        // maxLength: 100,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          hintText: "详细地址",
                          hintStyle:
                              TextStyle(color: DSColors.black6, fontSize: 16),
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onChanged: (val) {
                          _editAddressController.customerAddress.address = val;
                        },
                      ),
                    ),
                  ),
                  DSTouchable(
                      onPress: () {
                        locationPicker();
                      },
                      child: Container(
                        padding: const EdgeInsets.only(top: 26, right: 12),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            DSImage.asset(
                              'assets/images/icon_location@3x.png',
                              width: 20,
                              height: 20,
                            ),
                            Text(
                              '定位',
                              style: TextStyle(
                                  color: DSColors.black9, fontSize: 16),
                            ),
                          ],
                        ),
                      ))
                ],
              )),
          Container(
            height: 48,
            margin: const EdgeInsets.fromLTRB(12, 12, 12, 24),
            child: Row(
              children: [
                Text(
                  '设置为默认地址',
                  style: title1,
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
              ],
            ),
          ),
          DSTouchable(
              onPress: () {
                _editAddressController.saveAdder();
              },
              child: Container(
                height: 44,
                width: MediaQuery.of(context).size.width - 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: DSColors.main_color_blue,
                    borderRadius: const BorderRadius.all(Radius.circular(22))),
                child: Text(
                  '保存',
                  style: TextStyle(color: DSColors.white, fontSize: 16),
                ),
              )),
        ],
      ),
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
        _textController.text = value.address ?? '';
        temp.address = value.address;
        _editAddressController.customerAddress = temp;
      }
    });
  }

  ///  分割线
  Widget get fenGeXian => Container(height: 1, color: DSColors.color_F8);
}

// class EditAddressPage extends StatelessWidget {
//   ///  控制器
//   final _editAddressController = Get.find<EditAddressController>();
//
//   ///  获取上个页面的传参
//   final _customerAddress = Get.arguments as CustomerAddress;
//
//   ///  初始化文本控制器
//   final _textController = TextEditingController();
//
//   ///  初始化文本控制器
//   final _nameController = TextEditingController();
//
//   ///  初始化文本控制器
//   final _phoneController = TextEditingController();
//
//   ///
//   EditAddressPage({Key? key}) : super(key: key);
//
//   ///  小标题字体样式
//   TextStyle get title1 => TextStyle(color: DSColors.black3, fontSize: 16);
//
//   ///  内容字体样式
//   TextStyle get content => TextStyle(color: DSColors.black3, fontSize: 16);
//
//   @override
//   Widget build(BuildContext context) {
//     _editAddressController.customerAddress = _customerAddress;
//     _textController.text = _editAddressController.customerAddress.address ?? "";
//     _nameController.text = _editAddressController.customerAddress.linkman ?? "";
//     _phoneController.text = _editAddressController.customerAddress.phone ?? "";
//     return PageWidget(
//       titleLabel: '编辑地址',
//       body: Container(
//           margin: const EdgeInsets.only(top: 12), child: getContent(context)),
//       backgroundColor: DSColors.color_F8,
//       action: [
//         DSTouchable(
//             onPress: () {
//               _editAddressController.deleteAddress();
//             },
//             child: Row(
//               children: [
//                 Text(
//                   '删除',
//                   style:
//                       TextStyle(color: DSColors.main_color_blue, fontSize: 16),
//                 ),
//               ],
//             ))
//       ],
//     );
//   }
//
//   ///body 内容
//   Widget getContent(BuildContext context) {
//     return Container(
//       color: DSColors.color_F8,
//       child: Column(
//         children: [
//           Container(
//             color: DSColors.white,
//             height: 48,
//             child: Row(
//               children: [
//                 const SizedBox(width: 12),
//                 Text('收货人', style: title1),
//                 const SizedBox(width: 40),
//                 Expanded(
//                   child: TextField(
//                     controller: _nameController,
//                     decoration: const InputDecoration(
//                         border: InputBorder.none, counterText: ''),
//                     maxLength: 8,
//                     onChanged: (val) {
//                       _editAddressController.customerAddress.linkman = val;
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           fenGeXian,
//           Container(
//               height: 48,
//               color: DSColors.white,
//               padding: const EdgeInsets.fromLTRB(12, 0, 0, 0),
//               child: Row(
//                 children: [
//                   Text('手机号码', style: title1),
//                   const SizedBox(width: 24),
//                   Expanded(
//                     child: TextField(
//                       controller: _phoneController,
//                       maxLength: 11,
//                       keyboardType: TextInputType.phone,
//                       decoration: const InputDecoration(
//                           border: InputBorder.none, counterText: ''),
//                       onChanged: (val) {
//                         _editAddressController.customerAddress.phone = val;
//                       },
//                     ),
//                   ),
//                 ],
//               )),
//           fenGeXian,
//           Container(
//             color: DSColors.white,
//             height: 48,
//             padding: const EdgeInsets.fromLTRB(12, 0, 0, 0),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Obx(() => DSTouchable(
//                         onPress: () {
//                           //创建焦点以防止键盘遮盖住地址选择器
//                           FocusScope.of(context).requestFocus(FocusNode());
//                           DSPickerCascade.show(
//                             level: 3,
//                             textStyle: const TextStyle(fontSize: 10),
//                             data: _editAddressController.cityData,
//                             onConfirm: (code, index) {
//                               var temp = _editAddressController.customerAddress;
//                               temp.provinceName = _editAddressController
//                                   .cityData[index[0]].name;
//                               temp.provinceCode = code[0].toString();
//                               temp.cityName = _editAddressController
//                                   .cityData[index[0]].children![index[1]].name;
//                               temp.cityCode = code[1].toString();
//                               temp.areaName = _editAddressController
//                                   .cityData[index[0]]
//                                   .children![index[1]]
//                                   .children![index[2]]
//                                   .name;
//                               temp.areaCode = code[2].toString();
//                               _editAddressController.customerAddress = temp;
//                             },
//                           );
//                         },
//                         child: Row(
//                           children: [
//                             Text('所在地区', style: title1),
//                             const SizedBox(width: 24),
//                             Flexible(
//                               child: Text(
//                                 "${_editAddressController.customerAddress.provinceName}"
//                                 "${_editAddressController.customerAddress.cityName}"
//                                 "${_editAddressController.customerAddress.areaName}",
//                                 style: content,
//                                 overflow: TextOverflow.ellipsis,
//                                 maxLines: 1,
//                               ),
//                             ),
//                           ],
//                         ),
//                       )),
//                 ),
//                 DSImage.asset('assets/images/icon_forward@3x.png',
//                     width: 16, height: 16),
//                 const SizedBox(width: 16),
//               ],
//             ),
//           ),
//           fenGeXian,
//           Container(
//               height: 94,
//               color: DSColors.white,
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   Container(
//                       padding: const EdgeInsets.only(top: 12, left: 12),
//                       child: Text('详细地址', style: title1)),
//                   const SizedBox(width: 24),
//                   Expanded(
//                     child: Container(
//                       padding: const EdgeInsets.fromLTRB(0, 13, 51, 0),
//                       child: TextField(
//                         controller: _textController,
//                         maxLines: 2,
//                         // maxLength: 100,
//                         decoration: InputDecoration(
//                           contentPadding: EdgeInsets.zero,
//                           hintText: "详细地址",
//                           hintStyle:
//                               TextStyle(color: DSColors.black6, fontSize: 16),
//                           border: const OutlineInputBorder(
//                             borderSide: BorderSide.none,
//                           ),
//                         ),
//                         onChanged: (val) {
//                           _editAddressController.customerAddress.address = val;
//                         },
//                       ),
//                     ),
//                   ),
//                   DSTouchable(
//                       onPress: () {
//                         locationPicker();
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.only(top: 26, right: 12),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             DSImage.asset(
//                               'assets/images/icon_location@3x.png',
//                               width: 20,
//                               height: 20,
//                             ),
//                             Text(
//                               '定位',
//                               style: TextStyle(
//                                   color: DSColors.black9, fontSize: 16),
//                             ),
//                           ],
//                         ),
//                       ))
//                 ],
//               )),
//           Container(
//             height: 48,
//             margin: const EdgeInsets.fromLTRB(12, 12, 12, 24),
//             child: Row(
//               children: [
//                 Text(
//                   '设置为默认地址',
//                   style: title1,
//                 ),
//                 Expanded(child: Container()),
//                 Obx(
//                   () => DSSwitch(
//                     onChange: ({required bool value}) {
//                       _editAddressController.changeDefault(value);
//                     },
//                     value: _editAddressController.switchValues,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           DSTouchable(
//               onPress: () {
//                 _editAddressController.saveAdder();
//               },
//               child: Container(
//                 height: 44,
//                 width: MediaQuery.of(context).size.width - 24,
//                 alignment: Alignment.center,
//                 decoration: BoxDecoration(
//                     color: DSColors.main_color_blue,
//                     borderRadius: const BorderRadius.all(Radius.circular(22))),
//                 child: Text(
//                   '保存',
//                   style: TextStyle(color: DSColors.white, fontSize: 16),
//                 ),
//               )),
//         ],
//       ),
//     );
//   }
//
//   /// 选则地址
//   void locationPicker() {
//     Get.toNamed<dynamic>(AddressPageKeys.locationPicker)!
//         .then((dynamic value) async {
//       final list = _editAddressController.allCity;
//       if (value != null) {
//         value = value as AmapPoisPois;
//         var pIndex =
//             list.indexWhere((element) => element.txCode == value.adcode);
//         var aIndex =
//             list.indexWhere((element) => element.txCode == value.pcode);
//         var cIndex =
//             list.indexWhere((element) => element.name == value.cityname);
//         var temp = _editAddressController.customerAddress;
//         temp.provinceName = list[aIndex].name;
//         temp.provinceCode = list[aIndex].code;
//         temp.cityName = list[cIndex].name;
//         temp.cityCode = list[cIndex].code;
//         temp.areaName = list[pIndex].name;
//         temp.areaCode = list[pIndex].code;
//         _textController.text = value.address ?? '';
//         temp.address = value.address;
//         _editAddressController.customerAddress = temp;
//       }
//     });
//   }
//
//   ///  分割线
//   Widget get fenGeXian => Container(height: 1, color: DSColors.color_F8);
// }
