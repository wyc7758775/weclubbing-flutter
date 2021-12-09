import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_sku_custom_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/spec_list_item_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_box.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_input.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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
  ///
  const GoodsFormSkuCustom({Key? key}) : super(key: key);

  @override
  _GoodsFormSkuCustomState createState() => _GoodsFormSkuCustomState();
}

class _GoodsFormSkuCustomState extends State<GoodsFormSkuCustom> {
  /// sku 控制器
  final _goodsFormSkuCustomController =
      Get.find<GoodsFormSkuCustomController>();

  @override
  void initState() {
    super.initState();
    /// 获取规格清单
    _goodsFormSkuCustomController.getSpecList().then((value) {
      skuPop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DSColors.color_F8,
      appBar: DSNavBar(
        title: const Text("自定义sku",
            style: TextStyle(
                color: CustomTheme.naviBarTitleColor, //设置字体颜色
                fontSize: CustomTheme.fontSize18,
                fontFamily: CustomTheme.fontFamily //设置字体大小ß
                )),
        actions: [
          Row(
            children: [
              DSTouchable(
                onPress: () {},
                child: Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: context.wbSize.s16),
                  height: double.infinity,
                  child: Text(
                    '保存',
                    style: context.t14.color_2e6dff(context),
                  ),
                ),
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
                _buildSkuPrototype(context),
                const DSDivider(),
                _buildPriceAndStoce(),
                _buildSkus()
              ],
            )),
      ),
    );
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

  /// 已选择的规格数组
  Widget _buildSkuPrototype(BuildContext context) {
    return Obx((){
      final childrenWidget = <Widget>[];
      for (int i = 0; i < _goodsFormSkuCustomController.skuPropertyList.length; i++) {
        childrenWidget.add(_buildSkuProperty(i));
        if (i < _goodsFormSkuCustomController.skuPropertyList.length - 1) {
          childrenWidget.add(const DSDivider());
        }
      }

      if (_goodsFormSkuCustomController.skuPropertyList.length < 2) {
        childrenWidget.add(_buildAddSkuPrototype());
      }

      return Column(
        children: childrenWidget,
      );
    });
  }

  /// 已选择的规格数组item
  Widget _buildSkuProperty(int index) {
    final item = _goodsFormSkuCustomController.skuPropertyList[index];
    List<String> currentSkuList = item["customSkuList"] as List<String>;
    String currentSkuName = item["name"] as String;
    final List<Widget> skuProperty = [];
    for (int i = 0; i < currentSkuList.length; i++) {
      skuProperty.add(_buildSkuChanged(currentSkuList[i]));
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(currentSkuName, style: context.t16.color_27292b(context)),
              DSIcon(
                onPress: () {
                  _goodsFormSkuCustomController.delSkuPropertyList(index);
                },
                size: 16,
                icon: Icons.delete_forever,
                color: context.color_27292b,
              ),
            ],
          ),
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
  Widget skuProtoryTag(SpecListItemEntity itemData, BuildContext context) {
    bool isSelect = false;
    for (var item in _goodsFormSkuCustomController.popSkuSelect) {
      if (item.code != null && item.code == itemData.code) {
        isSelect = true;
        break;
      }
    }

    return DSTagTheme(
      data: DSTagThemeData(
          minWidth: 75,
          color: isSelect
              ? const Color(0xff2E6DFF)
              : const Color(0xfff4f4f4),
          titleStyle: TextStyle(
              color: isSelect
                  ? context.color_white
                  : context.color_27292b)),
      child: DSTag(
        title: itemData.name ?? "",
        isFold: false,
        click: () {
          _goodsFormSkuCustomController
              .addCurrentSku(itemData);
        },
      ),
    );
  }

  /// sku规格弹框
  void skuPop() {
    showModalBottomSheet<Widget>(
        context: context,
        enableDrag: false,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return Container(
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: context.color_white,
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12), topRight: Radius.circular(12)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  alignment: Alignment.center,
                  height: 50,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("选择商品规格", style: context.t16.color_27292b(context)),
                      const SizedBox(height: 5),
                      Text("可选两种规格", style: context.t14.color_grey2(context)),
                    ],
                  ),
                ),
                SizedBox(height: context.wbSize.s20),
                SizedBox(
                  height: 290,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: context.wbSize.s16),
                      child: Obx(() {
                        final List<Widget> skuCommonWidget = [];
                        final List<Widget> skuOtherWidget = [];
                        for (var item in _goodsFormSkuCustomController.specList) {
                          if (skuCommonWidget.length < 8) {
                            skuCommonWidget.add(skuProtoryTag(item, context));
                          } else {
                            skuOtherWidget.add(skuProtoryTag(item, context));
                          }
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("常用规格",
                                style: context.t16.color_27292b(context)),
                            const SizedBox(height: 16),
                            Wrap(
                              runSpacing: 16,
                              spacing: 8,
                              children: skuCommonWidget,
                            ),
                            const SizedBox(height: 16),
                            Text("更多规格",
                                style: context.t16.color_27292b(context)),
                            const SizedBox(height: 16),
                            Wrap(
                              runSpacing: 16,
                              spacing: 8,
                              children: skuOtherWidget,
                            ),
                            const SizedBox(height: 16),
                          ],
                        );
                      }),
                    ),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 74,
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: context.wbSize.s16),
                  child: DSButton(
                    type: DSButtonType.primary,
                    size: DSButtonSize.large,
                    mainAxisSize: MainAxisSize.max,
                    text: "确定",
                    onPress: () {
                      Navigator.of(context).pop();
                      _goodsFormSkuCustomController.makeSkuPropertyList();
                    },
                  ),
                ),
              ],
            ),
          );
        });
  }

  /// 弹框输入sku属性
  void _buildSkuPopInput() {
    DSDialog.show(
      titleText: '自定义',
      contentWidget: Container(
        height: 100,
        color: context.color_red,
      ),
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
