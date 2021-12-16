import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_type_select_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/sku_price_input_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_box.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_input.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/cell/cell.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///
class GoodsFormSku extends StatelessWidget {
  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();
  /// 商品类型选择控制器
  final _goodsTypeSelectController = Get.find<GoodsManageTypeSelectController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  ///
  GoodsFormSku({Key? key}) : super(key: key);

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
              _goodsFormController.navRoute('自定义sku');
            }),
        Obx((){
          if (_goodsFormController.skuInputList.isEmpty) {
            return _buildSkuInput(context);
          }else {
            return _buildSkuList(context);
          }
        }),
        const SizedBox(height: 8),
      ],
    );
  }

  /// 默认类型sku输入框，未填写自定义sku数组情况下显示
  Widget _buildSkuInput(BuildContext context) {
    final List<SKUField> leftRights = [
      SKUField('零售价',
        placeholdText: '输入零售价', isShowLaber: true,
        textEditingController: _goodsFormController.priceSkuController,
      ),
      SKUField('库存', placeholdText: '按照实际情况', textEditingController: _goodsFormController.stockSkuController),
      SKUField('参考价', placeholdText: '(选填)', textEditingController: _goodsFormController.referencePriceSkuController)
    ];
    if (_goodsFormController.needToInputWeightSku()) {
      leftRights.add(
          SKUField('重量', placeholdText: '份/kg', textEditingController: _goodsFormController.weightSkuController)
      );
    }
    final List<SKUField> inrewardFields = [];
    if (_goodsFormController.needToInputInrewardSku()) {
      inrewardFields.add(SKUField(
          '共享合伙人',
          type: SKUFieldType.topBottom,
          placeholdText: '佣金金额(元)',
          textEditingController: _goodsFormController.bonusSkuController
      ));
      inrewardFields.add(SKUField(
          '事业合伙人',
          type: SKUFieldType.topBottom,
          placeholdText: '佣金金额(元)',
          textEditingController: _goodsFormController.managerBonusSkuController
      ));
    }

    return Container(
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "所有涉及价格的都不能超过99万",
              style: context.t12.color_grey3(context),
            ),
            const SizedBox(height: 8),
            if (_goodsFormController.needToInputRebateSku())
              SKUField(
                  '全民赚佣',
                  laberText: '他人购买后分享人获得佣金',
                  placeholdText: '佣金金额',
                  type: SKUFieldType.line,
                  textEditingController: _goodsFormController.rebateBonusSkuController
              ),
            if (_goodsFormController.needToInputRebateSku())
              const SizedBox(
                height: 16,
              ),
            SkuBox(
              children: leftRights,
            ),
            if (leftRights.isNotEmpty)
              const SizedBox(
                height: 16,
              ),
            SkuBox(
              children: inrewardFields,
            ),
            if (inrewardFields.isNotEmpty)
              const SizedBox(
                height: 16,
              )
          ],
        ));
  }

  /// 显示已经填写的自定义sku数组
  Widget _buildSkuList(BuildContext context) {
    List<Widget> childrenWidget = [];
    for (int i = 0; i < _goodsFormController.skuInputList.length; i++) {
      final item = _goodsFormController.skuInputList[i];
      childrenWidget.add(_buildSkuListItem(context, item));
      childrenWidget.add(SizedBox(
        height: context.wbSize.s12,
      ));
      if (i >= 1 && !_goodsFormController.showAllSkuList) {
        break;
      }
    }

    if (_goodsFormController.skuInputList.length > 2) {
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
  }

  ///显示已经填写的自定义sku数组 item
  Widget _buildSkuListItem(BuildContext context, SkuPriceInputListItem data) {
    String name = '';
    for (var i = 0; i < data.productSpecs.length; i++) {
      name += data.productSpecs[i].value;
      if (i != data.productSpecs.length - 1) {
        name += '-';
      }
    }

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
