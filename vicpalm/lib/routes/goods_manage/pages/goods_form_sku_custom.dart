import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_sku_custom_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_box.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_input.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

export 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';

/// sku上下列表属性集合
enum SKUPropertyType {
  ///
  top,

  ///
  bottom
}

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
          actions: [
            Row(
              children: [
                Center(
                  child: DSText(
                    data: '保存',
                  ),
                ),
                SizedBox(
                  width: DSCommonStyles.spacingMd,
                )
              ],
            )
          ],
        ),
        body: SingleChildScrollView(
          child: Container(
              color: DSColors.white,
              child: Column(
                children: [
                  _buildSkuProperty(SKUPropertyType.top),
                  const DSDivider(),
                  _buildSkuProperty(SKUPropertyType.bottom),
                  _buildAddSkuPrototype(),
                  const DSDivider(),
                  _buildPriceAndStoce(),
                  _buildSkus()
                ],
              )),
        ));
  }

  /// 添加规格
  Widget _buildAddSkuPrototype() {
    return Container(
      width: double.infinity,
      height: 140,
      padding: EdgeInsets.all(DSCommonStyles.spacingMd),
      child: DSTouchable(
        style: ButtonStyle(
          overlayColor: MaterialStateProperty.all(DSColors.black26),
        ),
        onPress: () {
          skuPop();
        },
        child: Container(
          decoration: BoxDecoration(
            color: DSColors.tagBgColorSimple,
            borderRadius: BorderRadius.circular(4),
          ),
          padding: EdgeInsets.all(DSCommonStyles.spacingSm),
          child: Center(
            child: DSText(
              data: '添加规格',
              style: TextStyle(color: DSColors.primaryColor),
            ),
          ),
        ),
      ),
    );
  }

  ///
  Widget _buildSkuProperty(SKUPropertyType type) {
    return Obx(() {
      final currentSkuProperty = type == SKUPropertyType.top
          ? _goodsFormSkuCustomController.topSkus
          : _goodsFormSkuCustomController.bottomSkus;
      final List<Widget> skuProperty = [];
      for (int i = 0; i < currentSkuProperty.length; i++) {
        skuProperty.add(_buildSkuChanged(currentSkuProperty[i]));
      }
      skuProperty.add(DSTagTheme(
        data: DSTagThemeData(
            borderWidth: 1, borderColor: const Color(0xffABB1B8)),
        child: DSTag(
          title: "+添加自定义",
          isFold: false,
          click: _buildSkuPopInput,
        ),
      ));

      return Container(
        padding: EdgeInsets.all(DSCommonStyles.spacingMd),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DSText(data: '口味', type: DSTextType.title2),
            SizedBox(
              height: DSCommonStyles.spacingMd,
            ),
            Wrap(
              runSpacing: DSCommonStyles.spacingMd,
              spacing: DSCommonStyles.spacingMd,
              children: skuProperty,
            )
          ],
        ),
      );
    });
  }

  /// 已经添加了的sku属性
  Widget _buildSkuChanged(String title) {
    return DSTagTheme(
      data: DSTagThemeData(
          color: const Color(0xffE0EFFF),
          titleStyle: const TextStyle(color: Color(0xff2E6DFF))),
      child: DSTag(
        showDel: true,
        title: title,
      ),
    );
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
                  const SizedBox(height: 16),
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
                  const SizedBox(height: 16),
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

  /// 弹框输入sku属性
  void _buildSkuPopInput() {
    DSDialog.show(
      titleText: '弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题',
      messageText: '弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息',
      labelText: '弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述',
    );
  }

  /// 价格和库存cell
  Widget _buildPriceAndStoce() {
    return DSCell(
        title: '价格和库存',
        value: '批量设置',
        valueTextStyle: TextStyle(color: DSColors.primaryColor),
        onPress: () {});
  }

  /// skus
  Widget _buildSkus() {
    return Container(
      child: Column(
        children: [_buildSkuItem(), _buildSkuItem()],
      ),
    );
  }

  /// sku
  Widget _buildSkuItem() {
    final List<SKUField> leftRights = [
      SKUField(
        '零售价',
        placeholdText: '输入零售价',
        isShowLaber: true,
      ),
      SKUField('库存', placeholdText: '按照实际情况'),
      SKUField('参考价', placeholdText: '(选填)')
    ];

    final List<SKUField> inrewardFields = [
      SKUField(
        '共享合伙人',
        type: SKUFieldType.topBottom,
        placeholdText: '佣金金额(元)',
      ),
      SKUField(
        '事业合伙人',
        type: SKUFieldType.topBottom,
        placeholdText: '佣金金额(元)',
      ),
    ];
    return Container(
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          border: Border.all(color: DSColors.black12),
        ),
        padding: EdgeInsets.symmetric(vertical: DSCommonStyles.spacingMd),
        child: Column(
          children: [
            _buildFilehead(),
            const SizedBox(
              height: 8,
            ),
            const DSDivider(),
            const SizedBox(
              height: 8,
            ),
            SkuBox(
              children: leftRights,
            ),
            const SizedBox(
              height: 8,
            ),
            SkuBox(
              children: inrewardFields,
            ),
            const SizedBox(
              height: 16,
            )
          ],
        ));
  }

  /// 配图item
  Widget _buildFilehead() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: DSCommonStyles.spacingSm),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            color: DSColors.black12,
          ),
          const SizedBox(
            width: 8,
          ),
          const DSText(
            data: '你那边-吃吃吃',
          )
        ],
      ),
    );
  }
}
