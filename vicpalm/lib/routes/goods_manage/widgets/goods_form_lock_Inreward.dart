import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/goods_play_type.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_type_select_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_input.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/widgets/cell/cell.dart';
import 'package:weclubbing_design/widgets/switch/switch.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///
class GoodsFormLockInreward extends StatelessWidget {
  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();

  ///
  GoodsFormLockInreward({Key? key}) : super(key: key);

  @override
  Widget build (BuildContext context) {
    if (!_goodsFormController.isShowLockInreward()) {
      return Container();
    }

    return Container(
      margin: EdgeInsets.only(top: context.wbSize.s10),
      color: context.color_white,
      child: Obx((){
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSCell(
              border: false,
              title: '锁定分佣金额',
              rightIconWidget: DSSwitch(
                value: _goodsFormController.switchLockInrewardSku,
                onChange: ({required bool value}) {
                  _goodsFormController.switchLockInrewardSku = value;
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
              child: Text("开启锁定分佣后，分店代理该货源后一键发布的名片商城玩法的零售价会被锁定",
                  style: context.t14.color_red(context)),
            ),
            SizedBox(
              height: context.wbSize.s8,
            ),
          ],
        );
      }),
    );
  }
}
