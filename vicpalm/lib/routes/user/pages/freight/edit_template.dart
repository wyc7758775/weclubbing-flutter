import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/freight_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/freight_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/freight/widgets/city_heck_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/state_manager.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

/// 新增/编辑/复制新建地址页
@GetXRouteGetPage(name: UserPageKeys.editTemplatePage, binding: FreightBinding)
class EditTemplatePage extends GetView<FreightController> {
  /// 获取参数
  Map<String, String> pageName = Get.arguments as Map<String, String>;

  /// 模板名称
  final modeName = ''.obs;

  /// 详细地址
  final address = ''.obs;

  ///  买家付邮费计费方式 0按件收费  1按重量收费
  final way = 0;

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
  Widget build(BuildContext context) {
    return PageWidget(
      appBarColor: DSColors.white,
      leadingColor: DSColors.black,
      titleLabel: pageName['name'],
      titleStyle: TextStyle(color: DSColors.black),
      body: EasyRefresh(
        onRefresh: () async {},
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _getHead(context),
            const SizedBox(height: 10),
            _getFree(),
            const SizedBox(height: 10),
            _getPay(),
            const SizedBox(height: 10),
            _getSubButton(context),
          ],
        ),
      ),
    );
  }

  ///  头部
  Widget _getHead(BuildContext context) {
    switch (pageName['name']) {
      case '新增运费模板':
        {
          return Container(
            padding: const EdgeInsets.fromLTRB(12, 20, 0, 12),
            color: DSColors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DSText(data: '模板名称', style: _titleStyle),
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
                      () => DSText(
                        data: "${modeName.value.length}/15",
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
                DSText(data: '发货地', style: _titleStyle),
                const SizedBox(height: 10),
                DSTouchable(
                  onPress: () {
                    DSToast.show(text: '请选择省/市/区');
                  },
                  child: Row(
                    children: [
                      DSText(data: '请选择省/市/区', style: _titleStyle),
                      Expanded(child: Container()),
                      DSIcon(icon: DSIcons.arrow, color: DSColors.black12),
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
                    DSText(data: '详细地址', style: _titleStyle),
                    Expanded(child: Container()),
                    DSText(data: '发货地址不准确会影响物流进度', style: _hintStyle),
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

      case '更新运费模板':
        {
          return Container();
        }
      default:
        {
          return Container();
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
                  DSToast.show(text: '全选');
                },
                child: DSText(
                  data: '全选',
                  style: _contentBlue14,
                ),
              ),
              const SizedBox(width: 10),
              DSTouchable(
                onPress: () {
                  DSToast.show(text: '反选');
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
                          text: controller.freeCity.length.toString(),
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
                          title: controller.freeCity[index].name,
                          onChanged: (val) {
                            if (val != null) {
                              controller.freeCity[index].isSelect = val;
                              if (val) {
                                int i = 0;
                                for (final list in controller.payCity) {
                                  if (list.name ==
                                      controller.freeCity[index].name) {
                                    break;
                                  }
                                  i++;
                                }
                                controller.payCity.removeAt(i);
                                controller.payCity.forEach((element) {
                                  print(element.name);
                                });
                              } else {
                                //  如果未选中把数据加到用户付费列表
                                print("不选");
                                controller.payCity
                                    .add(controller.freeCity[index]);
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
      padding: const EdgeInsets.only(left: 12, top: 12, bottom: 20),
      child: Column(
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
          Obx(() {
            if (controller.payCity.isNotEmpty) {
              return Container(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 150,
                          color: DSColors.color_F8,
                          child: DSCheckbox(
                            padding: EdgeInsets.zero,
                            title: const DSText(
                              data: '按件数计费',
                            ),
                          ),
                        ),
                        Container(
                          width: 150,
                          color: DSColors.color_F8,
                          child: DSCheckbox(
                            padding: EdgeInsets.zero,
                            title: const DSText(
                              data: '按重量计费',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            } else {
              return DSText(data: '无', style: _contentBlue14);
            }
          }),
        ],
      ),
    );
  }

  /// 不配送区域
  Widget _getNoSend() {
    return Container();
  }

  /// 保存按钮区域
  Widget _getSubButton(BuildContext context) {
    return Container(
        alignment: Alignment.center,
        height: 150,
        color: DSColors.white,
        child: DSTouchable(
          onPress: () {
            DSToast.show(text: 'save');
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
}
