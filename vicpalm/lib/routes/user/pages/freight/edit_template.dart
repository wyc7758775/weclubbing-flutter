import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/freight_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/freight_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/freight/widgets/city_heck_box.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/freight/widgets/precision_limit_formatter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/state_manager.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

/// 新增/编辑/复制新建地址页
@GetXRouteGetPage(name: UserPageKeys.editTemplatePage, binding: FreightBinding)
class EditTemplatePage extends StatefulWidget {
  ///
  const EditTemplatePage({Key? key}) : super(key: key);

  @override
  _EditTemplatePageState createState() => _EditTemplatePageState();
}

class _EditTemplatePageState extends State<EditTemplatePage> {
  /// 控制器
  final controller = Get.find<FreightController>();

  /// 获取参数
  Map<String, Object>? pageName;

  ///
  late FerightEbtityList item;

  /// 模板名称
  final modeName = "".obs;

  /// 详细地址
  final address = ''.obs;

  ///
  final sourceProvinceCode = ''.obs;

  ///  发货地址城市Code
  final sourceCityCode = ''.obs;

  /// 发货地址地区code
  final sourceAreaCode = ''.obs;

  ///  请选择省/市/区
  final text = '请选择省/市/区'.obs;

  ///  买家付邮费计费方式 true按件收费  false按重量收费
  final chargeByPiece = true.obs;

  /// 标题样式
  TextStyle get _titleStyle => TextStyle(color: DSColors.black, fontSize: 16);

  /// 内容样式
  TextStyle get _contentStyle =>
      TextStyle(color: DSColors.black9, fontSize: 14);

  /// 内容样式-蓝色14
  TextStyle get _contentBlue14 => TextStyle(color: DSColors.blue, fontSize: 14);

  /// 内容样式-蓝色12
  TextStyle get _contentBlue12 => TextStyle(color: DSColors.blue, fontSize: 12);

  /// 提示样式
  TextStyle get _hintStyle => TextStyle(color: DSColors.black9, fontSize: 12);

  /// 红色提示样式
  TextStyle get _redStyle =>
      TextStyle(color: DSColors.red, fontSize: 10, fontWeight: FontWeight.bold);

  /// 标题加粗样式
  TextStyle get _titleBoldStyle => TextStyle(
      color: DSColors.black, fontSize: 16, fontWeight: FontWeight.bold);

  @override
  void initState() {
    super.initState();

    pageName = Get.arguments as Map<String, Object>;
    item = pageName!['item'] as FerightEbtityList;
    setState(() {
      modeName(item.name);
      address(item.sourceAddress.toString());
      sourceProvinceCode(item.sourceProvinceCode.toString());
      sourceCityCode(item.sourceCityCode.toString());
      sourceAreaCode(item.sourceAreaCode.toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    if (pageName == null) {
      return Container();
    }
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _getHead(context),
          const SizedBox(height: 10),
          _getFree(),
          const SizedBox(height: 10),
          _getPay(),
          _getNoSend(),
          _getSubButton(context),
        ],
      ),

      //     Column(
      //   mainAxisAlignment: MainAxisAlignment.end,
      //   children: [
      //     Container(
      //       width: 400,
      //       height: 100,
      //       child: inputText(editController: TextEditingController()),
      //     )
      //   ],
      // )

      // resizeToAvoidBottomInset: false,
      // body: SingleChildScrollView(
      //   child: Column(
      //     crossAxisAlignment: CrossAxisAlignment.start,
      //     children: [
      //       _getHead(context),
      //       const SizedBox(height: 10),
      //       _getFree(),
      //       const SizedBox(height: 10),
      //       _getPay(),
      //       _getNoSend(),
      //       _getSubButton(context),
      //     ],
      //   ),
      // ),
    );
    // return PageWidget(
    //   appBarColor: DSColors.white,
    //   leadingColor: DSColors.black,
    //   resizeToAvoidBottomInset: true,
    //   titleLabel: pageName!['name'].toString(),
    //   titleStyle: TextStyle(color: DSColors.black),
    //   body: EasyRefresh(
    //     onRefresh: () async {},
    //     child: Column(
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         _getHead(context),
    //         const SizedBox(height: 10),
    //         _getFree(),
    //         const SizedBox(height: 10),
    //         _getPay(),
    //         _getNoSend(),
    //         _getSubButton(context),
    //       ],
    //     ),
    //   ),
    // );
  }

  ///  头部
  Widget _getHead(BuildContext context) {
    switch (pageName!['name']) {
      case '新增运费模板':
        {
          int i = 0;
          for (final list in controller.freeCity) {
            list.isSelect = true;
            controller.freeCity[i] = list;
            i++;
          }
          controller.payCity.clear();
          controller.noSendCity.clear();
          return Container(
            padding: const EdgeInsets.fromLTRB(12, 20, 0, 12),
            color: DSColors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('模板名称', style: _titleStyle),
                Row(
                  children: [
                    Flexible(
                      child: TextField(
                        maxLength: 15,
                        onChanged: (val) {
                          modeName(val);
                        },
                        decoration: InputDecoration(
                          counterText: '',
                          border: InputBorder.none,
                          hintText: '例如：不包邮默认模板',
                          hintStyle: _contentStyle,
                        ),
                      ),
                    ),
                    Obx(
                      () => Text(
                        "${modeName.value.length}/15",
                        style: _hintStyle,
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
                Container(
                  height: 0.5,
                  color: DSColors.black26,
                  margin: const EdgeInsets.only(bottom: 10),
                ),
                Text('发货地', style: _titleStyle),
                const SizedBox(height: 10),
                DSTouchable(
                  onPress: () {
                    if (controller.cityData.isNotEmpty) {
                      DSPickerCascade.show(
                        level: 3,
                        textStyle: const TextStyle(fontSize: 10),
                        data: controller.cityData,
                        defaultIndexes: const [0, 0, 0],
                        onConfirm: (code, index) {
                          if (code.length == 3) {
                            sourceProvinceCode(code[0]);
                            sourceCityCode(code[1]);
                            sourceAreaCode(code[2]);
                          }
                          text("${controller.cityData[index[0]].name}-"
                              "${controller.cityData[index[0]].children![index[1]].name}-"
                              "${controller.cityData[index[0]].children![index[1]].children![index[2]].name}");
                        },
                      );
                    }
                  },
                  child: Row(
                    children: [
                      Obx(
                        () => Text(text.value, style: _titleStyle),
                      ),
                      Expanded(child: Container()),
                      Icon(Icons.arrow_forward_ios_rounded,
                          color: DSColors.black12),
                      const SizedBox(width: 12),
                    ],
                  ),
                ),
                Container(
                  height: 0.5,
                  color: DSColors.black26,
                  margin: const EdgeInsets.only(bottom: 10, top: 10),
                ),
                Row(
                  children: [
                    Text('详细地址', style: _titleStyle),
                    Expanded(child: Container()),
                    Text('发货地址不准确会影响物流进度', style: _hintStyle),
                    const SizedBox(width: 12),
                  ],
                ),
                Container(
                  height: 0.5,
                  color: DSColors.black26,
                  margin: const EdgeInsets.only(bottom: 10, top: 10),
                ),
                Container(
                  padding: const EdgeInsets.only(right: 12),
                  child: TextField(
                    maxLength: 20,
                    maxLines: 3,
                    onChanged: (val) {
                      address(val);
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: '例如：街道号、单元门牌',
                      hintStyle: _contentStyle,
                      counterStyle: _hintStyle,
                    ),
                  ),
                ),
              ],
            ),
          );
        }
      // case '编辑模板':
      //   {
      //     //初始化包邮区域
      //     if (item.freeShippAreaList != null) {
      //       controller.freeCity.clear();
      //       for (var list in item.freeShippAreaList!) {
      //         var city = City();
      //         city.name = list.provinceName;
      //         city.code = list.code;
      //         controller.freeCity.add(city);
      //       }
      //     }
      //     if (item.payAreaList != null) {
      //       controller.payCity.clear();
      //       for (var list in item.payAreaList!) {
      //         var city = City();
      //         city.name = list.provinceName;
      //         city.code = list.code;
      //         city.isSelect = false;
      //         controller.freeCity.add(city);
      //         city.proBasicNum = double.parse(list.proBasicNum.toString());
      //         city.basicPrice = double.parse(list.basicPrice.toString());
      //         city.increaseNum = double.parse(list.increaseNum.toString());
      //         city.increasePrice = double.parse(list.increasePrice.toString());
      //         var userPay = UserPay();
      //         userPay.city = city;
      //         controller.payCity.add(userPay);
      //         if (list.areaType == 2) {
      //           chargeByPiece(true);
      //         } else {
      //           chargeByPiece(false);
      //         }
      //       }
      //     }
      //     if (item.notlogisticAreaList != null) {
      //       controller.noSendCity.clear();
      //       for (var list in item.notlogisticAreaList!) {
      //         var city = City();
      //         city.name = list.provinceName;
      //         city.code = list.code;
      //         city.isSelect = false;
      //         controller.freeCity.add(city);
      //         controller.noSendCity.add(city);
      //       }
      //     }
      //     //城市选择器text
      //     text(
      //         "${item.sourceProvinceName}-${item.sourceCityName}-${item.sourceAreaName}");
      //     return Container(
      //       padding: const EdgeInsets.fromLTRB(12, 20, 0, 12),
      //       color: DSColors.white,
      //       child: Column(
      //         crossAxisAlignment: CrossAxisAlignment.start,
      //         children: [
      //           Text('模板名称', style: _titleStyle),
      //           Row(
      //             children: [
      //               Flexible(
      //                 child: TextField(
      //                   controller: TextEditingController()
      //                     ..text = item.name ?? '',
      //                   maxLength: 15,
      //                   onChanged: (val) {
      //                     modeName(val);
      //                   },
      //                   decoration: InputDecoration(
      //                     counterText: '',
      //                     border: InputBorder.none,
      //                     hintText: '例如：不包邮默认模板',
      //                     hintStyle: _contentStyle,
      //                   ),
      //                 ),
      //               ),
      //               Obx(
      //                 () => Text(
      //                   "${modeName.value.length}/15",
      //                   style: _hintStyle,
      //                 ),
      //               ),
      //               const SizedBox(width: 12),
      //             ],
      //           ),
      //           Container(
      //             height: 0.5,
      //             color: DSColors.black26,
      //             margin: const EdgeInsets.only(bottom: 10),
      //           ),
      //           Text('发货地', style: _titleStyle),
      //           const SizedBox(height: 10),
      //           Container(
      //             padding: const EdgeInsets.only(right: 12),
      //             child: TextField(
      //               controller: TextEditingController()..text = address.value,
      //               maxLength: 20,
      //               maxLines: 3,
      //               onChanged: (val) {
      //                 address(val);
      //               },
      //               decoration: InputDecoration(
      //                 border: InputBorder.none,
      //                 hintText: '例如：街道号、单元门牌',
      //                 hintStyle: _contentStyle,
      //                 counterStyle: _hintStyle,
      //               ),
      //             ),
      //           ),
      //           DSTouchable(
      //             onPress: () async {
      //               if (controller.cityData.isNotEmpty) {
      //                 DSPickerCascade.show(
      //                   level: 3,
      //                   textStyle: const TextStyle(fontSize: 10),
      //                   data: controller.cityData,
      //                   defaultIndexes: [0, 0, 0],
      //                   onConfirm: (code, index) {
      //                     if (code.length == 3) {
      //                       sourceProvinceCode(code[0]);
      //                       sourceCityCode(code[1]);
      //                       sourceAreaCode(code[2]);
      //                     }
      //                     text("${controller.cityData[index[0]].name}-"
      //                         "${controller.cityData[index[0]].children![index[1]].name}-"
      //                         "${controller.cityData[index[0]].children![index[1]].children![index[2]].name}");
      //                   },
      //                 );
      //               }
      //             },
      //             child: Row(
      //               children: [
      //                 Obx(
      //                   () => Text(text.value, style: _titleStyle),
      //                 ),
      //                 Expanded(child: Container()),
      //                 Icon(Icons.arrow_forward_ios, color: DSColors.black12),
      //                 const SizedBox(width: 12),
      //               ],
      //             ),
      //           ),
      //           Container(
      //             height: 0.5,
      //             color: DSColors.black26,
      //             margin: const EdgeInsets.only(bottom: 10, top: 10),
      //           ),
      //         ],
      //       ),
      //     );
      //   }
      // case '复制新建':
      //   {
      //     return Container(
      //       padding: const EdgeInsets.fromLTRB(12, 20, 0, 12),
      //       color: DSColors.white,
      //       child: Column(
      //         crossAxisAlignment: CrossAxisAlignment.start,
      //         children: [
      //           Text('模板名称', style: _titleStyle),
      //           Row(
      //             children: [
      //               Flexible(
      //                 child: TextField(
      //                   controller: TextEditingController()
      //                     ..text = item.name ?? '',
      //                   maxLength: 15,
      //                   onChanged: (val) {
      //                     modeName(val);
      //                   },
      //                   decoration: InputDecoration(
      //                     counterText: '',
      //                     border: InputBorder.none,
      //                     hintText: '例如：不包邮默认模板',
      //                     hintStyle: _contentStyle,
      //                   ),
      //                 ),
      //               ),
      //               Obx(
      //                 () => Text(
      //                   "${modeName.value.length}/15",
      //                   style: _hintStyle,
      //                 ),
      //               ),
      //               const SizedBox(width: 12),
      //             ],
      //           ),
      //           Container(
      //             height: 0.5,
      //             color: DSColors.black26,
      //             margin: const EdgeInsets.only(bottom: 10),
      //           ),
      //           Text('发货地', style: _titleStyle),
      //           const SizedBox(height: 10),
      //           Container(
      //             padding: const EdgeInsets.only(right: 12),
      //             child: TextField(
      //               controller: TextEditingController()..text = address.value,
      //               maxLength: 20,
      //               maxLines: 3,
      //               onChanged: (val) {
      //                 address(val);
      //               },
      //               decoration: InputDecoration(
      //                 border: InputBorder.none,
      //                 hintText: '例如：街道号、单元门牌',
      //                 hintStyle: _contentStyle,
      //                 counterStyle: _hintStyle,
      //               ),
      //             ),
      //           ),
      //           DSTouchable(
      //             onPress: () async {
      //               if (controller.cityData.isNotEmpty) {
      //                 DSPickerCascade.show(
      //                   level: 3,
      //                   textStyle: const TextStyle(fontSize: 10),
      //                   data: controller.cityData,
      //                   defaultIndexes: [0, 0, 0],
      //                   onConfirm: (code, index) {
      //                     if (code.length == 3) {
      //                       sourceProvinceCode(code[0]);
      //                       sourceCityCode(code[1]);
      //                       sourceAreaCode(code[2]);
      //                     }
      //                     text("${controller.cityData[index[0]].name}-"
      //                         "${controller.cityData[index[0]].children![index[1]].name}-"
      //                         "${controller.cityData[index[0]].children![index[1]].children![index[2]].name}");
      //                   },
      //                 );
      //               }
      //             },
      //             child: Row(
      //               children: [
      //                 Obx(
      //                   () => Text(text.value, style: _titleStyle),
      //                 ),
      //                 Expanded(child: Container()),
      //                 Icon(Icons.arrow_forward_ios, color: DSColors.black12),
      //                 const SizedBox(width: 12),
      //               ],
      //             ),
      //           ),
      //           Container(
      //             height: 0.5,
      //             color: DSColors.black26,
      //             margin: const EdgeInsets.only(bottom: 10, top: 10),
      //           ),
      //         ],
      //       ),
      //     );
      //   }
      default:
        {
          //初始化包邮区域
          if (item.freeShippAreaList != null) {
            controller.freeCity.clear();
            for (var list in item.freeShippAreaList!) {
              var city = City();
              city.name = list.provinceName;
              city.code = list.code;
              controller.freeCity.add(city);
            }
          }
          if (item.payAreaList != null) {
            controller.payCity.clear();
            for (var list in item.payAreaList!) {
              var city = City();
              city.name = list.provinceName;
              city.code = list.code;
              city.isSelect = false;
              controller.freeCity.add(city);
              city.proBasicNum = double.parse(list.proBasicNum.toString());
              city.basicPrice = double.parse(list.basicPrice.toString());
              city.increaseNum = double.parse(list.increaseNum.toString());
              city.increasePrice = double.parse(list.increasePrice.toString());
              var userPay = UserPay();
              userPay.city = city;
              controller.payCity.add(userPay);
              if (list.areaType == 2) {
                chargeByPiece(true);
              } else {
                chargeByPiece(false);
              }
            }
          }
          if (item.notlogisticAreaList != null) {
            controller.noSendCity.clear();
            for (var list in item.notlogisticAreaList!) {
              var city = City();
              city.name = list.provinceName;
              city.code = list.code;
              city.isSelect = false;
              controller.freeCity.add(city);
              controller.noSendCity.add(city);
            }
          }
          //城市选择器text
          text(
              "${item.sourceProvinceName}-${item.sourceCityName}-${item.sourceAreaName}");
          return Container(
            padding: const EdgeInsets.fromLTRB(12, 20, 0, 12),
            color: DSColors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('模板名称', style: _titleStyle),
                Row(
                  children: [
                    Flexible(
                      child: TextField(
                        controller: TextEditingController()
                          ..text = item.name ?? '',
                        maxLength: 15,
                        onChanged: (val) {
                          modeName(val);
                        },
                        decoration: InputDecoration(
                          counterText: '',
                          border: InputBorder.none,
                          hintText: '例如：不包邮默认模板',
                          hintStyle: _contentStyle,
                        ),
                      ),
                    ),
                    Obx(
                      () => Text(
                        "${modeName.value.length}/15",
                        style: _hintStyle,
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
                Container(
                  height: 0.5,
                  color: DSColors.black26,
                  margin: const EdgeInsets.only(bottom: 10),
                ),
                Text('发货地', style: _titleStyle),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.only(right: 12),
                  child: TextField(
                    controller: TextEditingController()..text = address.value,
                    maxLength: 20,
                    maxLines: 3,
                    onChanged: (val) {
                      address(val);
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: '例如：街道号、单元门牌',
                      hintStyle: _contentStyle,
                      counterStyle: _hintStyle,
                    ),
                  ),
                ),
                DSTouchable(
                  onPress: () async {
                    if (controller.cityData.isNotEmpty) {
                      DSPickerCascade.show(
                        level: 3,
                        textStyle: const TextStyle(fontSize: 10),
                        data: controller.cityData,
                        defaultIndexes: [0, 0, 0],
                        onConfirm: (code, index) {
                          if (code.length == 3) {
                            sourceProvinceCode(code[0]);
                            sourceCityCode(code[1]);
                            sourceAreaCode(code[2]);
                          }
                          text("${controller.cityData[index[0]].name}-"
                              "${controller.cityData[index[0]].children![index[1]].name}-"
                              "${controller.cityData[index[0]].children![index[1]].children![index[2]].name}");
                        },
                      );
                    }
                  },
                  child: Row(
                    children: [
                      Obx(
                        () => Text(text.value, style: _titleStyle),
                      ),
                      Expanded(child: Container()),
                      Icon(Icons.arrow_forward_ios, color: DSColors.black12),
                      const SizedBox(width: 12),
                    ],
                  ),
                ),
                Container(
                  height: 0.5,
                  color: DSColors.black26,
                  margin: const EdgeInsets.only(bottom: 10, top: 10),
                ),
              ],
            ),
          );
        }
    }
  }

  ///  包邮配送区域
  Widget _getFree() {
    return Container(
      color: DSColors.white,
      padding: const EdgeInsets.only(left: 12, top: 12, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DSText(data: '包邮配送区域', style: _titleBoldStyle),
          DSText(
            data: '当买家收货地址为包邮配送区域时，您将承担所有运费，买家不承担运费',
            style: _redStyle,
          ),
          Container(
            color: DSColors.black12,
            height: 0.5,
            margin: const EdgeInsets.only(top: 5, bottom: 15),
          ),
          Row(
            children: [
              DSTouchable(
                onPress: () {
                  int i = 0;
                  for (final list in controller.freeCity) {
                    list.isSelect = true;
                    controller.freeCity[i] = list;
                    i++;
                  }
                  controller.payCity.clear();
                  controller.noSendCity.clear();
                },
                child: DSText(
                  data: '全选',
                  style: _contentBlue14,
                ),
              ),
              const SizedBox(width: 10),
              DSTouchable(
                onPress: () {
                  controller.payCity.clear();
                  controller.noSendCity.clear();
                  final temp = <City>[];
                  for (final list in controller.freeCity) {
                    list.isSelect = !list.isSelect;
                    temp.add(list);
                    if (!list.isSelect) {
                      controller.payCity.add(UserPay()..city = list);
                    }
                  }
                  controller.freeCity.clear();
                  controller.freeCity.addAll(temp);
                },
                child: DSText(
                  data: '反选',
                  style: _contentBlue14,
                ),
              ),
              Expanded(child: Container()),
              Obx(() => RichText(
                    text: TextSpan(style: _hintStyle, children: <InlineSpan>[
                      const TextSpan(text: '已选择 '),
                      TextSpan(
                          text:
                              "${controller.freeCity.length - controller.payCity.length - controller.noSendCity.length}",
                          style: _contentBlue12),
                      const TextSpan(text: ' 个区域包邮'),
                    ]),
                  )),
              const SizedBox(width: 12),
            ],
          ),
          const SizedBox(height: 10),
          Obx(() {
            if (controller.freeCity.isNotEmpty) {
              return Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: controller.freeCity
                      .asMap()
                      .keys
                      .map((index) => DSCityCheckBox(
                          value: controller.freeCity[index].isSelect,
                          title: controller.freeCity[index].name ?? '',
                          onChanged: (val) {
                            if (val != null) {
                              controller.freeCity[index].isSelect = val;
                              //遍历买家付邮费区域、不发货区域 后删掉
                              if (val) {
                                int i = 0;
                                for (final list in controller.payCity) {
                                  if (list.city?.name ==
                                      controller.freeCity[index].name) {
                                    controller.payCity.removeAt(i);
                                    break;
                                  }
                                  i++;
                                }

                                int j = 0;
                                for (final list in controller.noSendCity) {
                                  if (list.name ==
                                      controller.freeCity[index].name) {
                                    controller.noSendCity.removeAt(j);
                                    break;
                                  }
                                  j++;
                                }
                              } else {
                                //  如果未选中把数据加到用户付费列表
                                controller.payCity.add(UserPay()
                                  ..city = controller.freeCity[index]);
                              }
                            }
                          }))
                      .toList());
            } else {
              return Container();
            }
          }),
        ],
      ),
    );
  }

  /// 买家付邮费区域
  Widget _getPay() {
    return Container(
      color: DSColors.white,
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const SizedBox(
                width: 12,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DSText(data: '买家付费区域', style: _titleBoldStyle),
                  DSText(
                    data: '当买家收货地址为包邮配送区域时，您将承担所有运费，买家不承担运费',
                    style: _redStyle,
                  ),
                  Obx(
                    () => Container(
                      color: DSColors.black12,
                      height: controller.payCity.isNotEmpty ? 0 : 0.5,
                      margin: const EdgeInsets.only(top: 5, bottom: 15),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Obx(() {
            if (controller.payCity.isNotEmpty) {
              return Column(
                children: [
                  Row(
                    children: [
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 140,
                        child: DSCheckbox(
                          value: chargeByPiece.value,
                          isDisable: chargeByPiece.value,
                          onChanged: (val) {
                            chargeByPiece(val);
                          },
                          unActiveView: Container(
                            width: 20,
                            height: 20,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: DSColors.white,
                              border: Border.all(color: DSColors.blue),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(15)),
                            ),
                          ),
                          activeView: Container(
                            width: 20,
                            height: 20,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: DSColors.white,
                              border: Border.all(color: DSColors.blue),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(15)),
                            ),
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                  color: DSColors.blue,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(5))),
                            ),
                          ),
                          disableView: Container(
                            width: 20,
                            height: 20,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: DSColors.white,
                              border: Border.all(color: DSColors.blue),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(15)),
                            ),
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                  color: DSColors.blue,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(5))),
                            ),
                          ),
                          padding: EdgeInsets.zero,
                          title: DSText(
                            data: '按件数计费',
                            style: _contentStyle,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 140,
                        child: DSCheckbox(
                          value: !chargeByPiece.value,
                          isDisable: !chargeByPiece.value,
                          onChanged: (val) {
                            chargeByPiece(!val!);
                          },
                          padding: EdgeInsets.zero,
                          unActiveView: Container(
                            width: 20,
                            height: 20,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: DSColors.white,
                              border: Border.all(color: DSColors.blue),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(15)),
                            ),
                          ),
                          disableView: Container(
                            width: 20,
                            height: 20,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: DSColors.white,
                              border: Border.all(color: DSColors.blue),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(15)),
                            ),
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                  color: DSColors.blue,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(5))),
                            ),
                          ),
                          activeView: Container(
                            width: 20,
                            height: 20,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: DSColors.white,
                              border: Border.all(color: DSColors.blue),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(15)),
                            ),
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                  color: DSColors.blue,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(5))),
                            ),
                          ),
                          title: DSText(
                            data: '按重量计费',
                            style: _contentStyle,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 5,
                    color: DSColors.color_F8,
                    margin:
                        const EdgeInsets.only(top: 10, bottom: 10, left: 12),
                  ),
                  _getSumList(),
                ],
              );
            } else {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DSText(data: '    无', style: _contentBlue14),
                  Container(
                    height: 10,
                    color: DSColors.black12,
                    margin: const EdgeInsets.only(top: 10),
                  ),
                ],
              );
            }
          }),
        ],
      ),
    );
  }

  /// 不配送区域
  Widget _getNoSend() {
    return Container(
      color: DSColors.white,
      child: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 5),
                    DSText(data: '不配送区域', style: _titleBoldStyle),
                    DSText(
                      data: '收货地址为不配送区域的买家将无法购买该运费模板绑定的商品',
                      style: TextStyle(color: DSColors.black9, fontSize: 10),
                    ),
                    Container(
                      height: 1,
                      color: DSColors.black,
                      margin: const EdgeInsets.only(top: 5, bottom: 10),
                    ),
                  ],
                ),
              ],
            ),
            if (controller.noSendCity.isEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const SizedBox(width: 12),
                      DSText(data: '无', style: _contentBlue14),
                    ],
                  ),
                  Container(
                    height: 10,
                    color: DSColors.black12,
                    margin: const EdgeInsets.only(top: 10),
                  ),
                ],
              ),
            if (controller.noSendCity.isNotEmpty)
              ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.noSendCity.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      padding: const EdgeInsets.only(left: 12, top: 10),
                      color: DSColors.white,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              DSText(
                                style: _contentBlue14,
                                data: controller.noSendCity[index].name,
                              ),
                              Expanded(child: Container()),
                              DSTouchable(
                                onPress: () {
                                  // 遍历包邮列表 属性isSelect变为true
                                  int i = 0;
                                  for (final list in controller.freeCity) {
                                    if (list.name ==
                                        controller.noSendCity[index].name) {
                                      list.isSelect = true;
                                      controller.freeCity[i] = list;
                                    }
                                    i++;
                                  }
                                  controller.noSendCity.removeAt(index);
                                },
                                child: DSText(
                                  data: '变为包邮',
                                  style: _contentBlue12,
                                ),
                              ),
                              Container(
                                height: 15,
                                width: 1,
                                color: DSColors.black12,
                                margin:
                                    const EdgeInsets.only(left: 5, right: 5),
                              ),
                              DSTouchable(
                                onPress: () {
                                  //把不配送区域 移动到买家付费列表
                                  controller.payCity.add(UserPay()
                                    ..city = controller.noSendCity[index]);
                                  controller.noSendCity.removeAt(index);
                                },
                                child: DSText(
                                  data: '变为买家付款',
                                  style: _contentBlue12,
                                ),
                              ),
                              const SizedBox(width: 12),
                            ],
                          ),
                          Container(
                            color: DSColors.black12,
                            height: 0.5,
                            margin: const EdgeInsets.only(top: 10),
                          ),
                        ],
                      ),
                    );
                  })
          ],
        ),
      ),
    );
  }

  /// 保存按钮区域
  Widget _getSubButton(BuildContext context) {
    return Container(
        alignment: Alignment.center,
        height: 150,
        color: DSColors.white,
        child: DSTouchable(
          onPress: () {
            var map = {
              'name': modeName.value,
              'sourceAddress': address.value,
              'sourceProvinceCode': sourceProvinceCode.value,
              'sourceCityCode': sourceCityCode.value,
              'sourceAreaCode': sourceAreaCode.value,
              'chargeType': chargeByPiece.value ? "2" : "1",
            };
            if (pageName!['name'] == '编辑模板') {
              map.addAll({'code': item.code ?? ''});
            }
            controller.submit(map);
          },
          child: Container(
            width: MediaQuery.of(context).size.width - 24,
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: DSColors.color_3970f7,
              borderRadius: const BorderRadius.all(Radius.circular(25)),
            ),
            child: DSText(
              data: '保存',
              style: TextStyle(color: DSColors.white),
            ),
          ),
        ));
  }

  /// 买家付费列表
  Widget _getSumList() {
    return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.payCity.length,
        itemBuilder: (BuildContext context, int index) {
          int basicPrice =
              controller.payCity[index].city?.basicPrice!.toInt() ?? 0;
          int increasePrice =
              controller.payCity[index].city?.increasePrice!.toInt() ?? 0;
          return Container(
            // height: 200,
            margin: const EdgeInsets.only(bottom: 10),
            color: DSColors.white,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.only(left: 12),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          DSText(
                            data: controller.payCity[index].city?.name,
                            style: _contentBlue14,
                          ),
                          Expanded(child: Container()),
                          DSTouchable(
                              onPress: () {
                                controller.noSendCity
                                    .add(controller.payCity[index].city!);
                                controller.payCity.removeAt(index);
                              },
                              child: Row(
                                children: [
                                  DSIcon(
                                    icon: DSIcons.delete,
                                    color: DSColors.black9,
                                  ),
                                  const SizedBox(width: 5),
                                  DSText(
                                    data: '移入不配送',
                                    style: _contentBlue12,
                                  ),
                                ],
                              )),
                          const SizedBox(width: 12),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const DSText(data: "商品在"),
                          inputText(
                              editController:
                                  controller.payCity[index].basicNumController!
                                    ..text = controller
                                            .payCity[index].city?.proBasicNum!
                                            .toInt()
                                            .toString() ??
                                        '',
                              isNum: chargeByPiece.value),
                          DSText(data: chargeByPiece.value ? "件内" : "公斤内"),
                          inputText(
                            editController:
                                controller.payCity[index].basicPriceController!
                                  ..text = (basicPrice / 100).toString(),
                            isNum: false,
                          ),
                          const DSText(data: "元"),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const DSText(data: "每增加"),
                          inputText(
                            editController:
                                controller.payCity[index].increaseNumController!
                                  ..text = controller
                                          .payCity[index].city?.increaseNum!
                                          .toInt()
                                          .toString() ??
                                      "",
                            isNum: chargeByPiece.value,
                          ),
                          DSText(
                              data: chargeByPiece.value ? "件，增加运费" : "公斤，增加运费"),
                          inputText(
                              editController: controller
                                  .payCity[index].increasePriceController!
                                ..text = (increasePrice / 100).toString(),
                              isNum: false),
                          const DSText(data: "元"),
                        ],
                      ),
                      Container(
                        height: 0.5,
                        color: DSColors.black12,
                        margin: const EdgeInsets.only(
                          top: 5,
                          bottom: 10,
                        ),
                      ),
                      if (chargeByPiece.value)
                        Row(
                          children: [
                            const DSText(data: "单次满"),
                            inputText(
                                editController: controller
                                    .payCity[index].freePostageNumController!
                                  ..text = controller
                                          .payCity[index].city?.freePostageNum!
                                          .toString() ??
                                      ''),
                            const DSText(data: "件，变为包邮 "),
                            DSText(data: " (选填)", style: _hintStyle),
                          ],
                        ),
                    ],
                  ),
                ),
                // if (index)
                Container(
                  height: 10,
                  width: MediaQuery.of(context).size.width,
                  color: DSColors.black12,
                  margin: const EdgeInsets.only(top: 10),
                ),
              ],
            ),
          );
        });
  }

  ///   controller控制器  num，true数字 false小数 index
  Widget inputText({
    required TextEditingController editController,
    bool? isNum = true,
  }) {
    return Container(
      height: 40,
      width: 90,
      margin: const EdgeInsets.only(left: 5, right: 5),
      child: TextField(
        controller: editController,
        maxLength: 6,
        inputFormatters: isNum!
            ? [FilteringTextInputFormatter.allow(RegExp("[0-9]"))]
            : [PrecisionLimitFormatter(2)],
        decoration: InputDecoration(
          counterText: '',
          contentPadding: const EdgeInsets.only(left: 5),
          border: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(5)),
            borderSide: BorderSide(
              color: DSColors.black12,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(5)),
            borderSide: BorderSide(
              color: DSColors.black12,
            ),
          ),
        ),
      ),
    );
  }
}
