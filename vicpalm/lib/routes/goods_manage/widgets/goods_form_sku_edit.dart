import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/sku_price_input_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///
class GoodsFormSkuEdit extends StatelessWidget {
  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();
  ///
  GoodsFormSkuEdit({Key? key}) : super(key: key);

  @override
  Widget build (BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 8),
        DSCell(
            title: '规格及库存',
            value: '更多规格和库存',
            border: false,
            valueTextStyle: context.t12.color_red(context),
            arrowDirection: DSCellArrowDirection.right,
            onPress: () {
              _goodsFormController.navRoute('自定义sku编辑');
            }),
        _buildSkuList(context),
        const SizedBox(height: 8),
      ],
    );
  }

  /// 显示已经填写的自定义sku数组
  Widget _buildSkuList(BuildContext context) {
    return Obx((){
      List<Widget> childrenWidget = [];
      for (int i = 0; i < _goodsFormController.skuInputListEventEdit.length; i++) {
        final item = _goodsFormController.skuInputListEventEdit[i];
        childrenWidget.add(_buildSkuListItem(context, item));
        childrenWidget.add(SizedBox(
          height: context.wbSize.s12,
        ));
        if (i >= 1 && !_goodsFormController.showAllSkuList) {
          break;
        }
      }

      if (_goodsFormController.skuInputListEventEdit.length > 2) {
        childrenWidget.add(Center(
          child: DSTouchable(
            onPress: () {
              _goodsFormController.showAllSkuList = !_goodsFormController.showAllSkuList;
            },
            child: Column(
              children: [
                Text(_goodsFormController.showAllSkuList ? "收起隐藏" : "展开查看", style: context.t12.color_grey4(context)),
                DSIcon(
                  icon: _goodsFormController.showAllSkuList ? DSIcons.arrowUp : DSIcons.arrowDown,
                  color: context.color_grey4,
                ),
              ],
            ),
          ),
        ));
      }
      return Container(
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
        color: Colors.white,
        child: Column(
          children: childrenWidget,
        ),
      );
    });
  }

  ///显示已经填写的自定义sku数组 item
  Widget _buildSkuListItem(BuildContext context, SkuPriceInputListItemEventEdit data) {
    String name = data.name;
    String price = data.price.text;
    String stock = data.stock.text;
    String bonus = data.bonus.text;
    String managerBonus = data.managerBonus.text;
    String weight = data.weight.text;
    String referencePrice = data.referencePrice.text.isNotEmpty ? data.referencePrice.text : "0";
    String rebateBonus = _goodsFormController.rebateBonusSkuController.text;
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: context.t12.color_grey4(context)),
          SizedBox(
            height: context.wbSize.s8,
          ),
          Wrap(
            runSpacing: 5,
            spacing: 30,
            children: [
              Text("零售价：¥$price", style: context.t12.color_grey4(context)),
              Text("参考价：¥$referencePrice", style: context.t12.color_grey4(context)),
              Text("库存：$stock", style: context.t12.color_grey4(context)),
              if (_goodsFormController.needToInputWeightSku() && weight.isNotEmpty)
                Text("重量：$weight", style: context.t12.color_grey4(context)),
              if (_goodsFormController.needToInputRebateSku() && rebateBonus.isNotEmpty)
                Text("全民赚佣金额：¥$stock", style: context.t12.color_grey4(context)),
              if (_goodsFormController.needToInputInrewardSku() && bonus.isNotEmpty)
                Text("共享合伙人：¥$bonus", style: context.t12.color_grey4(context)),
              if (_goodsFormController.needToInputInrewardSku() && managerBonus.isNotEmpty)
                Text("事业合伙人：¥$managerBonus", style: context.t12.color_grey4(context)),
            ],
          ),
        ],
      ),
    );
  }

}
