import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/goods_play_type.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_type_select_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:weclubbing_design/widgets/cell/cell.dart';
import 'package:weclubbing_design/widgets/divider/divider.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

///
class GoodsFormContext extends StatelessWidget {
  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();
  /// 商品类型选择控制器
  final _goodsTypeSelectController = Get.find<GoodsManageTypeSelectController>();

  ///
  GoodsFormContext({Key? key}) : super(key: key);

  @override
  Widget build (BuildContext context) {
    return Container(
        color: Colors.white,
        child: DSFieldTheme(
            data: DSFieldThemeData(titleWidth: 70, paddingContent: 10),
            child: Column(children: [
              const DSCell(
                border: false,
                title: '标题',
              ),
              DSField(
                hint: GoodsManageCopywriting.goodsTitlePlaceholdText,
                value: _goodsFormController.title,
                isRequired: true,
                showError: true,
                showMax: true,
                maxLength: 50,
                change: (text) {
                  _goodsFormController.title = text;
                },
              ),
              const DSDivider(),
              const DSCell(
                border: false,
                title: '描述',
              ),
              DSField(
                hint: GoodsManageCopywriting.goodsDesPlaceholdText,
                value: _goodsFormController.description,
                showError: true,
                showMax: true,
                maxLine: 5,
                change: (text) {
                  _goodsFormController.description = text;
                },
              ),
            ])));
  }
}
