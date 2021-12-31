import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/sku_price_input_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_box.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///
class GoodsFormSku extends StatelessWidget {
  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();

  ///
  GoodsFormSku({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: context.wbSize.s10),
      color: context.color_white,
      child: Column(
        children: [
          DSCell(
              title: '规格及库存',
              value: '更多规格和库存',
              border: false,
              valueTextStyle: context.t12.color_red(context),
              showArrow: true,
              onPress: () {
                _goodsFormController.navRouteEditSkuProperty();
              }),
          if (_goodsFormController.isProductScene())
            Obx(() {
              return DSCell(
                title: '锁定零售价',
                border: false,
                rightIconWidget: DSSwitch(
                  value: _goodsFormController.switchLockPriceSku,
                  onChange: ({required bool value}) {
                    if (value) {
                      DSDialog.show(
                          titleText: "锁定零售价",
                          messageText: "一旦锁定后，全部子店的零售价只能以总店设置的价格为准。",
                          onConfirm: () {
                            _goodsFormController.switchLockPriceSku = value;
                          });
                    } else {
                      _goodsFormController.switchLockPriceSku = value;
                    }
                  },
                ),
              );
            }),
          SizedBox(
            height: context.wbSize.s12,
          ),
          Obx(() {
            if (_goodsFormController.skuInputList.isEmpty &&
                _goodsFormController.canEditSkuProperty()) {
              return _buildSkuInput(context);
            } else {
              return _buildSkuList(context);
            }
          }),
          SizedBox(
            height: context.wbSize.s12,
          ),
        ],
      ),
    );
  }

  /// 默认类型sku输入框，未填写自定义sku数组情况下显示
  Widget _buildSkuInput(BuildContext context) {
    List<SKUField> listRebate = [];
    final List<SKUField> leftRights = [];
    final List<SKUField> inrewardFields = [];

    final skuMap = _goodsFormController.getNeedToInputSkuMap();
    skuMap.forEach((key, dynamic value) {
      final map = value as Map;
      if (map.containsKey("name")) {
        String name = map["name"] as String;
        //只展示，不输入
        bool onlyShow = map.containsKey("onlyShow");

        if (map.containsKey("skuInputListType") &&
            map.containsKey("textEditingController") &&
            map.containsKey("placeholderText") &&
            !onlyShow) {
          //输入框类型
          SKUFieldType fieldType = map["skuInputListType"] as SKUFieldType;
          //格式限制
          List<TextInputFormatter>? inputFormatters;
          if (key == "weight") {
            inputFormatters = [
              DSTextInputMaskFormatter(mask: '[999999].[999]')
            ];
          } else if (key == "stock") {
            inputFormatters = [DSTextInputMaskFormatter(mask: '[999999]')];
          }
          //sku输入框
          final item = SKUField(
            name,
            type: fieldType,
            laberText: key == "rebateBonus" ? '他人购买后分享人获得佣金' : "名片商城收益 0.00",
            isShowLaber:
                key == "price" && _goodsFormController.needToInputInrewardSku(),
            placeholdText: map["placeholderText"] as String,
            inputFormatters: inputFormatters,
            textEditingController:
                map["textEditingController"] as TextEditingController,
          );
          if (fieldType == SKUFieldType.leftRight) {
            leftRights.add(item);
          } else if (fieldType == SKUFieldType.topBottom) {
            inrewardFields.add(item);
          } else if (fieldType == SKUFieldType.line) {
            listRebate.add(item);
          }
        }
      }
    });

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
            Wrap(
              runSpacing: 16,
              children: [
                if (listRebate.isNotEmpty)
                  SkuBox(
                    children: listRebate,
                  ),
                if (leftRights.isNotEmpty)
                  SkuBox(
                    children: leftRights,
                  ),
                if (inrewardFields.isNotEmpty)
                  SkuBox(
                    children: inrewardFields,
                  ),
              ],
            ),
          ],
        ));
  }

  /// 显示已经填写的自定义sku数组
  Widget _buildSkuList(BuildContext context) {
    List<Widget> childrenWidget = [];
    for (int i = 0; i < _goodsFormController.skuInputList.length; i++) {
      final item = _goodsFormController.skuInputList[i];
      childrenWidget.add(_buildSkuListItem(context, item));
      if (i >= 1 && !_goodsFormController.showAllSkuList) {
        break;
      }
    }

    if (_goodsFormController.skuInputList.length > 2) {
      childrenWidget.add(Center(
        child: DSTouchable(
          onPress: () {
            _goodsFormController.showAllSkuList =
                !_goodsFormController.showAllSkuList;
          },
          child: Column(
            children: [
              Text(_goodsFormController.showAllSkuList ? "收起隐藏" : "展开查看",
                  style: context.t12.color_grey4(context)),
              DSIcon(
                icon: _goodsFormController.showAllSkuList
                    ? WBIcons.icon_arrow_right
                    : WBIcons.icon_arrow_left,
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
    if (_goodsFormController.canEditSkuProperty()) {
      for (var i = 0; i < data.productSpecs.length; i++) {
        name += data.productSpecs[i].value;
        if (i != data.productSpecs.length - 1) {
          name += '-';
        }
      }
    } else {
      name = data.name;
    }

    List<Widget> list = [];
    if (_goodsFormController.sceneType ==
            GoodsPublishSceneType.productEventNew &&
        data.channelPrice.isNotEmpty) {
      list.add(
        Text("出厂价：¥${data.channelPrice}",
            style: context.t12.color_grey4(context)),
      );
    }

    final skuMap =
        _goodsFormController.getNeedToInputSkuMap(skuInputData: data);
    skuMap.forEach((key, dynamic value) {
      final map = value as Map;
      if (map.containsKey("name")) {
        String name = map["name"] as String;
        String symbol =
            map.containsKey("symbol") ? map["symbol"] as String : "";
        String text = name + "：" + symbol;
        String valueText = "";
        if (map.containsKey("skuInputController")) {
          TextEditingController controller =
              map["skuInputController"] as TextEditingController;
          valueText = controller.text;
        } else if (map.containsKey("textEditingController")) {
          TextEditingController controller =
              map["textEditingController"] as TextEditingController;
          valueText = controller.text;
        }
        if (valueText.isNotEmpty) {
          text += valueText;
          list.add(
            Text(text, style: context.t12.color_grey4(context)),
          );
        }
      }
    });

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
            children: list,
          ),
        ],
      ),
    );
  }
}
