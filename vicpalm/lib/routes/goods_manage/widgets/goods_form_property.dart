import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_type_select_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/widgets/cell/cell.dart';
import 'package:weclubbing_design/widgets/datetime_picker/datetime_picker.dart';
import 'package:weclubbing_design/widgets/divider/divider.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/icon/icon.dart';
import 'package:weclubbing_design/widgets/switch/switch.dart';
import 'package:weclubbing_design/widgets/text_input_formatter/text_input_formatter.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///
class GoodsFormProperty extends StatelessWidget {
  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();
  /// 商品类型选择控制器
  final _goodsTypeSelectController = Get.find<GoodsManageTypeSelectController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  ///
  GoodsFormProperty({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      bool showDepositTips = _goodsFormController.isVirtual && _goodsFormController.virtualProductTypeCode == "deposit";

      return Container(
          color: DSColors.white,
          child: Column(
            children: [
              DSCell(
                title: "分享优惠",
                rightIconWidget: DSSwitch(
                  value: _goodsFormController.switchPreferentialValue,
                  onChange: ({required bool value}) {
                    _goodsFormController.switchPreferentialValue = value;
                  },
                ),
              ),
              if (_goodsFormController.switchPreferentialValue)
                Column(
                  children: [
                    DSField(
                      title: "优惠金额",
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: context.wbSize.s12),
                      child: Row(
                        children: [
                          Text(
                            "用户分享商品后购买获得的优惠",
                            style: context.t14.color_grey3(context),
                          ),
                          Expanded(
                            child: Container(),
                          ),
                          Text(
                            "¥",
                            style: context.t14.color_27292b(context),
                          ),
                          SizedBox(width: context.wbSize.s8),
                          SizedBox(
                            width: 100,
                            child: TextField(
                              controller: _goodsFormController.discountPriceController,
                              keyboardType: TextInputType.number,
                              style: context.t14.color_27292b(context),
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                hintText: "优惠金额",
                                hintStyle: context.t14.color_grey3(context),
                                enabledBorder: InputBorder.none,
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding:
                                    EdgeInsets.all(context.wbSize.s10),
                              ),
                              onChanged: (details) {},
                              inputFormatters: [
                                DSTextInputMaskFormatter(mask: '[999999].[99]')
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              DSCell(
                title: '设置截止时间',
                border: !showDepositTips,
                value: _goodsFormController.deadline
                    .format(format: "yyyy-MM-dd – HH:mm")
                    .toString(),
                arrowDirection: DSCellArrowDirection.right,
                onPress: () {
                  DSDatetimePicker.show(onConfirm: (value) {
                    _goodsFormController.deadline = value;
                  });
                },
              ),
              if (showDepositTips)
                SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("截止时间到后将自动完成订单", style: context.t12.color_red(context)),
                        const DSDivider()
                      ],
                    ),
                  ),
                ),
              if (!_goodsFormController.isVirtual)
                _buildEntityContext(context)
              else
                _buildVirtualContext(context),
              DSCell(
                title: "支持退款",
                border: false,
                rightIconWidget: DSSwitch(
                  value: _goodsFormController.switchReturnValue,
                  onChange: ({required bool value}) {
                    _goodsFormController.switchReturnValue = value;
                  },
                ),
              ),
            ],
          ));
    });
  }

  /// 虚拟商品
  Widget _buildEntityContext(BuildContext context) {
    return Column(
      children: [
        DSCell(
            title: '商品途径',
            value: _goodsFormController.commodityRoutes[
            _goodsFormController.switchCommodityRoute],
            arrowDirection: DSCellArrowDirection.right,
            onPress: () {
              _buildPopTypeCodeSelect();
            }),
        if (_goodsFormController.switchCommodityRoute == 'service' && !_goodsFormController.isVirtual)
          DSCell(title: '提货地址', label: _goodsFormController.address)
        else if (_goodsFormController.switchCommodityRoute == 'logistice')
          Column(
            children: [
              Padding(
                padding: EdgeInsets.all(context.wbSize.s12),
                child: DSTouchable(
                    child: Row(
                      children: [
                        Text(
                          "选择运费模板",
                          style: context.t14.color_red(context),
                        ),
                        if (_goodsFormController.logisticsTempleData.id != null)
                          DSTouchable(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: context.wbSize.s10),
                              child: Text(
                                "（删除）",
                                style: context.t14.color_red(context),
                              ),
                            ),
                            onPress: _goodsFormController.deleteLogisticsTemple,
                          ),
                        Expanded(
                          child: Container(),
                        ),
                        if (_goodsFormController.logisticsTempleData.id != null)
                          Container(
                            constraints: const BoxConstraints(
                              maxWidth: 150,
                            ),
                            child: Text(
                              "${_goodsFormController.logisticsTempleData.name}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.t14.color_27292b(context),
                            ),
                          )
                        else
                          Text(
                            "默认包邮",
                            style: context.t14.color_grey3(context),
                          ),
                        SizedBox(width: context.wbSize.s8),
                        const DSIcon(
                          icon: DSIcons.arrow,
                          size: 12,
                          color: Color(0xFF27292b),
                        ),
                      ],
                    ),
                    onPress: () {
                      Get.toNamed<dynamic>(UserPageKeys.freightTemplatePage,
                          parameters: {"model": "1"})!
                          .then((dynamic value) {
                        if (value != null) {
                          _goodsFormController.logisticsTempleData =
                          value as FerightEbtityList;
                        }
                      });
                    }
                ),
              ),
              Container(
                padding: EdgeInsets.only(left: context.wbSize.s12),
                child: const DSDivider(),
              ),
            ],
          ),
        if (_goodsFormController.switchCommodityRoute == 'service')
          Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: context.wbSize.s12,
                    vertical: context.wbSize.s6),
                child: Row(
                  children: [
                    Text(
                      "支付后自动核销期限",
                      style: context.t14.color_27292b(context),
                    ),
                    Expanded(
                      child: Container(),
                    ),
                    SizedBox(
                      width: 100,
                      child: TextField(
                        controller: _goodsFormController.autoFinishTimeController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.end,
                        style: context.t14.color_27292b(context),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: context.color_white,
                          hintText: "核销时间",
                          hintStyle: context.t14.color_grey3(context),
                          enabledBorder: InputBorder.none,
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding:
                          EdgeInsets.all(context.wbSize.s10),
                        ),
                        onChanged: (value) {},
                        inputFormatters: [
                          DSTextInputMaskFormatter(mask: '[999]')
                        ],
                      ),
                    ),
                    Text(
                      "天",
                      style: context.t14.color_27292b(context),
                    ),
                  ],
                ),
              ),
              Padding(
                padding:
                EdgeInsets.symmetric(horizontal: context.wbSize.s12),
                child: const DSDivider(),
              ),
            ],
          ),
      ],
    );
  }

  /// 虚拟商品
  Widget _buildVirtualContext(BuildContext context) {
    return Column(

    );
  }

  /// 7. 到店商品 - 物流商品
  void _buildPopTypeCodeSelect() {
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
                  _goodsFormController.switchCommodityRoute = "service";
                },
                child: Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  height: 44,
                  child: Text(
                      "到店商品",
                      style: context.t16.color_27292b(context)
                  ),
                ),
              ),
              const DSDivider(),
              DSTouchable(
                onPress: () {
                  Navigator.of(context).pop();
                  _goodsFormController.switchCommodityRoute = "logistice";
                },
                child: Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  height: 44,
                  child: Text(
                      "物流商品",
                      style: context.t16.color_27292b(context)
                  ),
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
                  child: Text(
                      "取消",
                      style: context.t14.color_grey3(context)
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
