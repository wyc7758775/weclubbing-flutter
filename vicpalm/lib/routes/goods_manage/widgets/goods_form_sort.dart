import 'dart:convert';

import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_type_select_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/category_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/widgets/cell/cell.dart';
import 'package:weclubbing_design/widgets/cell/cell_group.dart';
import 'package:weclubbing_design/widgets/divider/divider.dart';
import 'package:weclubbing_design/widgets/switch/switch.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 行业分类、商品分类
class GoodsFormSort extends StatelessWidget {
  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  ///
  GoodsFormSort({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DSCellGroup(
          children: [
            if (_goodsFormController.isProductScene())
              Obx(() {
                return DSCell(
                  title: '设为私密货源',
                  rightIconWidget: DSSwitch(
                    value: _goodsFormController.switchSecretlySource,
                    onChange: ({required bool value}) {
                      _goodsFormController.switchSecretlySource = value;
                    },
                  ),
                );
              }),
            if (_goodsFormController.isVirtual)
              Obx(() {
                String productTypeCodeName =
                    GoodsManageConstantsKeys.virtualProductTypeCodeNames[
                            _goodsFormController.virtualProductTypeCode] ??
                        "";
                return DSCell(
                    title: '商品属性',
                    value: productTypeCodeName,
                    arrowDirection: DSCellArrowDirection.right,
                    onPress: () {
                      _virtualProductTypeCodeSelect();
                    });
              }),
            Obx(() => DSCell(
                title: '行业分类',
                value: _goodsFormController.tagName,
                arrowDirection: DSCellArrowDirection.right,
                onPress: () {
                  Get.toNamed<dynamic>(
                    GoodsManagePageKeys.businessIndustry,
                  )!
                      .then((dynamic value) {
                    if (value != null &&
                        value.code != null &&
                        value.name != null) {
                      _goodsFormController.tagName = value.name as String;
                      _goodsFormController.tagCode = value.code as String;
                    }
                  });
                })),
            Obx(() {
              String titleStr =
                  _goodsFormController.isEventScene() ? "商品分类" : "货源分类";
              List<Widget> childrenWidget = [];
              for (final item in _goodsFormController.categoryList) {
                if (childrenWidget.length >= 2) {
                  childrenWidget.add(
                      Text("...", style: context.t12.color_27292b(context)));
                  break;
                }
                childrenWidget.add(Container(
                  alignment: Alignment.center,
                  height: 28,
                  width: 72,
                  constraints: const BoxConstraints(maxWidth: 100),
                  padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
                  margin: EdgeInsets.only(right: context.wbSize.s12),
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(14)),
                      color: Color(0xfff6f7f8)),
                  child: Text(
                    item.name ?? "",
                    style: context.t12.color_27292b(context),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ));
              }
              if (childrenWidget.isEmpty) {
                childrenWidget.add(Container(
                  alignment: Alignment.center,
                  height: 28,
                  width: 72,
                  padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
                  margin: EdgeInsets.only(right: context.wbSize.s12),
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(14)),
                      color: Color(0xfff6f7f8)),
                  child: Text(
                    "未分类",
                    style: context.t12.color_27292b(context),
                  ),
                ));
              }
              return DSCell(
                  border: false,
                  title: titleStr,
                  valueWidget: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: childrenWidget,
                  ),
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    if (_userController.merchantInfo.code != null) {
                      final Map<String, dynamic> params = <String, dynamic>{};
                      String paramsKey = _goodsFormController.isEventScene()
                          ? 'eventTypeParams'
                          : 'productTypeParams';
                      params[paramsKey] = <String, dynamic>{
                        "storeCode": _userController.merchantInfo.code,
                        "countEvent": 0,
                        "excludeEmpty": 0,
                        "statuses": json.encode([1, 2, 4]),
                      };
                      params['isSelects'] = true;
                      params['categorySelectsList'] =
                          _goodsFormController.categoryList;
                      Get.toNamed<dynamic>(
                              GoodsManagePageKeys.categorySelectList,
                              arguments: params)!
                          .then((dynamic value) {
                        if (value != null) {
                          _goodsFormController.categoryList =
                              value as List<CategoryListItemEntity>;
                        }
                      });
                    }
                  });
            }),
          ],
        ),
        // const DSDivider(),
        SizedBox(height: context.wbSize.s8),
      ],
    );
  }

  /// 虚拟商品属性选择. deposit - virtual
  void _virtualProductTypeCodeSelect() {
    final BuildContext context = Get.context!;
    showModalBottomSheet<Widget>(
      context: context,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          height: 132,
          decoration: BoxDecoration(
            color: context.color_white,
            borderRadius: BorderRadius.circular(12),
          ),
          margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).padding.bottom + context.wbSize.s24,
            left: context.wbSize.s16,
            right: context.wbSize.s16,
          ),
          child: Column(
            children: [
              DSTouchable(
                onPress: () {
                  Navigator.of(context).pop();
                  _goodsFormController.virtualProductTypeCode = "virtual";
                },
                child: Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  height: 44,
                  child: Text(
                      GoodsManageConstantsKeys
                              .virtualProductTypeCodeNames["virtual"] ??
                          "",
                      style: context.t16.color_27292b(context)),
                ),
              ),
              const DSDivider(),
              DSTouchable(
                onPress: () {
                  Navigator.of(context).pop();
                  _goodsFormController.virtualProductTypeCode = "deposit";
                },
                child: Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  height: 44,
                  child: Text(
                      GoodsManageConstantsKeys
                              .virtualProductTypeCodeNames["deposit"] ??
                          "",
                      style: context.t16.color_27292b(context)),
                ),
              ),
              const DSDivider(),
              DSTouchable(
                onPress: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  height: 44,
                  child: Text("取消", style: context.t14.color_grey3(context)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
