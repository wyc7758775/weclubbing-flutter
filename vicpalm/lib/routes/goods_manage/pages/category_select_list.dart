import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/category_select_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/category_list_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/button/button.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'category_select_list_item.dart';

export 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
@GetXRouteGetPage(
    name: GoodsManagePageKeys.categorySelectList, binding: GoodsManageBinding)

/// 商品/货源分类列表
class CategorySelectList extends StatelessWidget {
  /// 表单控制器
  final _categorySelectController = Get.find<CategorySelectController>();

  /// 构造
  CategorySelectList({Key? key}) : super(key: key) {
    if (Get.arguments != null) {
      final dynamic categorySelectsList = Get.arguments['categorySelectsList'];
      final dynamic isSelects = Get.arguments['isSelects'];
      final dynamic eventTypeParams = Get.arguments['eventTypeParams'];
      final dynamic productTypeParams = Get.arguments['productTypeParams'];
      if (isSelects != null) {
        _categorySelectController.isSelects = isSelects as bool;
      }
      if (eventTypeParams != null) {
        _categorySelectController.eventTypeParams =
        eventTypeParams as Map<String, dynamic>;
        if (categorySelectsList != null) {
          _categorySelectController.selectList =
          categorySelectsList as List<CategoryListItemEntity>;
        }
      }
      if (productTypeParams != null) {
        _categorySelectController.productTypeParams =
        productTypeParams as Map<String, dynamic>;
        if (categorySelectsList != null) {
          _categorySelectController.selectList =
          categorySelectsList as List<CategoryListItemEntity>;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
          title: Text("查看分类",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
              ))
      ),
      body: Column(
        children: [
          Expanded(
              child: DSList<CategoryListItemEntity>.list(
            listController: _categorySelectController.listController,
            requestNetworkData: _categorySelectController.getCategoryList,
            itemBuilder: _buildItem,
          )),
          if (_categorySelectController.isSelects)
            Container(
              height: 44,
              color: context.color_white,
              child: Row(
                children: [
                  DSTouchable(
                    onPress: () {
                      _categorySelectController.selectAll();
                    },
                    child: Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(horizontal: context.wbSize.s16),
                      height: 44,
                      child: Text(
                          "全选",
                          style: context.t14.color_2e6dff(context)
                      ),
                    ),
                  ),
                  Expanded(child: Container()),
                  DSButton(
                    size: DSButtonSize.medium,
                    text: "选择加入",
                    type: DSButtonType.primary,
                    onPress: () {
                      Get.back<dynamic>(result: _categorySelectController.selectList);
                    },
                  ),
                  SizedBox(
                    width: context.wbSize.s16
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  ///
  Widget _buildItem(CategoryListItemEntity item, int index) {
    return CategorySelectListItem(item: item);
  }
}