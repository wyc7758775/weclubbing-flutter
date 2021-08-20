import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_sku_custom_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

/// 自定义sku
/// /// 商品编辑生成表单
@GetXRouteGetPage(
    name: GoodsManagePageKeys.shelfGoodsManage, binding: GoodsManageBinding)
class GoodsFormSkuCustom extends StatefulWidget {
  @override
  _GoodsFormSkuCustomState createState() => _GoodsFormSkuCustomState();
}

class _GoodsFormSkuCustomState extends State<GoodsFormSkuCustom> {
  /// sku 控制器
  final _goodsFormSkuCustomController = Get.put(GoodsFormSkuCustomController());

  @override
  void initState() {
    super.initState();
    skuPop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: BackButton(
            color: DSColors.color_27292B,
          ),
          title: const DSText(data: '自定义sku', type: DSTextType.title1),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              DSButton(
                text: '选择sku',
                onPress: skuPop,
              )
            ],
          ),
        ));
  }

  /// sku protoyt
  Widget skuProtoryTag(int i, {String type = 'common'}) {
    final currentSkus = type == 'common'
        ? _goodsFormSkuCustomController.commonSkuPrototy
        : _goodsFormSkuCustomController.otherSkuPrototy;

    return Obx(() => DSTagTheme(
          data: DSTagThemeData(
              minWidth: 80,
              color: _goodsFormSkuCustomController.currentSkued
                      .contains(currentSkus[i])
                  ? const Color(0xffE0EFFF)
                  : const Color(0xffF8F8F8),
              titleStyle: TextStyle(
                  color: _goodsFormSkuCustomController.currentSkued
                          .contains(currentSkus[i])
                      ? const Color(0xff2E6DFF)
                      : const Color(0xff858C96))),
          child: DSTag(
            title: currentSkus[i],
            isFold: false,
            click: () {
              _goodsFormSkuCustomController.addCurrentSkued(currentSkus[i]);
            },
          ),
        ));
  }

  /// sku规格弹框
  void skuPop() {
    late DSOverlayFutureFunc cancel;
    final List<Widget> skuCommonWidget = [];
    final List<Widget> skuOtherWidget = [];

    for (int i = 0;
        i < _goodsFormSkuCustomController.commonSkuPrototy.length;
        i++) {
      skuCommonWidget.add(skuProtoryTag(i));
    }

    for (int i = 0;
        i < _goodsFormSkuCustomController.otherSkuPrototy.length;
        i++) {
      skuOtherWidget.add(skuProtoryTag(i, type: 'other'));
    }

    cancel = DSActionSheet.show(
      actionSheetThemeData: const DSActionSheetThemeData(
        actionSheetMaxHeightRatio: 1,
      ),
      fullWidth: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 297,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    child: const DSText(data: '常用规格'),
                  ),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                        horizontal: DSCommonStyles.spacingSm),
                    child: Wrap(
                      runSpacing: 16,
                      alignment: WrapAlignment.spaceBetween,
                      children: skuCommonWidget,
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    child: const DSText(data: '更多规格'),
                  ),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                        horizontal: DSCommonStyles.spacingSm),
                    child: Wrap(
                      runSpacing: 16,
                      alignment: WrapAlignment.spaceBetween,
                      children: skuOtherWidget,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      textStyle: const TextStyle(color: Colors.black),
      titleText: '选择商品规格',
      cancelText: '确认',
    );
  }

  /// 添加prototype按钮
  /// 批量添加按钮

  /// 选择商品规格
  Widget _buildSkuType(BuildContext context) {
    return Container();
  }
}
