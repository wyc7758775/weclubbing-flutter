import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/alert_dialogs.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_sku_custom_edit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/sku_price_input_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/spec_list_item_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/batch_sku_input.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_box.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_input.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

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
  name: GoodsManagePageKeys.goodsFormSkuCustomEdit,
  binding: GoodsManageBinding,
  middlewares: [
    MustSignIn,
  ],
)
class GoodsFormSkuCustom extends GetView<dynamic> {
  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();

  /// sku 控制器
  final _goodsFormSkuCustomController =
      Get.find<GoodsFormSkuCustomEditController>();

  ///
  GoodsFormSkuCustom({Key? key}) : super(key: key) {
    if (_goodsFormController.editGoodsInfo != null &&
        _goodsFormController.editGoodsInfo!.product != null &&
        _goodsFormController.editGoodsInfo!.product!.code != null) {
      _goodsFormSkuCustomController.getProductSpecList(
          _goodsFormController.editGoodsInfo!.product!.code!);
    }
    if (_goodsFormController.rebateBonusSkuController.text.isNotEmpty) {
      _goodsFormSkuCustomController.rebateBonusSkuController.text =
          _goodsFormController.rebateBonusSkuController.text;
    }
    if (_goodsFormController.skuInputList.isNotEmpty) {
      _goodsFormSkuCustomController.skuInputList
          .addAll(_goodsFormController.skuInputList);
    }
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
                onPress: () {
                  Get.back<dynamic>();
                  _goodsFormSkuCustomController.saveSkuInput();
                },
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
      body: SizeCacheWidget(
        child: SingleChildScrollView(
          child: Container(
              color: DSColors.white,
              child: Column(
                children: [
                  _buildSkuPrototype(context),
                  const DSDivider(),
                  _buildPriceAndStock(context),
                  _buildSkus(context)
                ],
              )),
        ),
      ),
    );
  }

  /// 已选择的规格数组
  Widget _buildSkuPrototype(BuildContext context) {
    return Obx(() {
      final childrenWidget = <Widget>[];
      List skuPropertyList = <dynamic>[];
      skuPropertyList = _goodsFormSkuCustomController.skuPropertyListEventEdit;
      for (int i = 0; i < skuPropertyList.length; i++) {
        childrenWidget.add(_buildSkuProperty(i));
        if (i < skuPropertyList.length - 1) {
          childrenWidget.add(const DSDivider());
        }
      }

      return Column(
        children: childrenWidget,
      );
    });
  }

  /// 已选择的规格数组item
  Widget _buildSkuProperty(int mIndex) {
    final BuildContext context = Get.context!;
    final item = _goodsFormSkuCustomController.skuPropertyListEventEdit[mIndex];
    final List<Widget> skuProperty = [];
    if (item.productSpecs != null) {
      for (int sIndex = 0; sIndex < item.productSpecs!.length; sIndex++) {
        if (item.productSpecs![sIndex].value != null) {
          skuProperty.add(_buildSkuChanged(item.productSpecs![sIndex].value!));
        }
      }
    }

    return Container(
      padding: EdgeInsets.all(DSCommonStyles.spacingMd),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.name ?? "", style: context.t16.color_27292b(context)),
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
        title: title,
      ),
    );
  }

  /// 弹框输入sku属性
  void _buildBatchInputSkuPop() {
    showDialog<dynamic>(
        context: Get.context!,
        builder: (BuildContext context) {
          return AlertDialogs(
              actionHidden: true,
              view: SizedBox(
                height: 400,
                width: 280,
                child: Column(
                  children: [
                    SizedBox(
                      height: 40,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(height: 40, width: 40),
                          // Expanded(child: Text('自定义', style: context.t16.fw500)),
                          Text('自定义', style: context.t16.fw500),
                          DSTouchable(
                            onPress: () {
                              Navigator.pop(context);
                            },
                            child: Container(
                              height: 40,
                              width: 40,
                              alignment: Alignment.center,
                              child: DSIcon(
                                size: 16,
                                icon: Icons.close,
                                color: context.color_grey3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: context.wbSize.s16),
                          child: Column(
                            children: [
                              BatchSkuField(
                                '零售价',
                                hintText: '输入零售价',
                                textEditingController:
                                    _goodsFormSkuCustomController
                                        .priceBatchSkuController,
                              ),
                              const DSDivider(),
                              BatchSkuField(
                                '库存',
                                hintText: '请填写库存数',
                                textEditingController:
                                    _goodsFormSkuCustomController
                                        .stockBatchSkuController,
                              ),
                              const DSDivider(),
                              BatchSkuField(
                                '参考价',
                                hintText: '请填写参考价',
                                textEditingController:
                                    _goodsFormSkuCustomController
                                        .referencePriceBatchSkuController,
                              ),
                              const DSDivider(),
                              if (_goodsFormController.needToInputWeightSku())
                                Column(
                                  children: [
                                    BatchSkuField(
                                      '重量',
                                      hintText: '份/kg',
                                      textEditingController:
                                          _goodsFormSkuCustomController
                                              .weightBatchSkuController,
                                    ),
                                    const DSDivider(),
                                  ],
                                ),
                              if (_goodsFormController.needToInputInrewardSku())
                                Column(
                                  children: [
                                    BatchSkuField(
                                      '共享合伙人',
                                      hintText: '佣金金额',
                                      textEditingController:
                                          _goodsFormSkuCustomController
                                              .bonusBatchSkuController,
                                    ),
                                    const DSDivider(),
                                    BatchSkuField(
                                      '事业合伙人',
                                      hintText: '佣金金额',
                                      textEditingController:
                                          _goodsFormSkuCustomController
                                              .managerBonusBatchSkuController,
                                    ),
                                    const DSDivider(),
                                  ],
                                ),
                              SizedBox(
                                height: 60,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("上传图片",
                                        style:
                                            context.t14.color_27292b(context)),
                                    SizedBox(
                                      width: 50,
                                      height: 50,
                                      child: DSFilePicker(
                                        column: 1,
                                        max: 1,
                                        fileType: FileType.image,
                                        fileList: _goodsFormSkuCustomController
                                                .urlBatchSku.isNotEmpty
                                            ? [
                                                _goodsFormSkuCustomController
                                                    .urlBatchSku
                                              ]
                                            : [],
                                        delBack: (index, path) {
                                          _goodsFormSkuCustomController
                                              .urlBatchSku = "";
                                        },
                                        callBack: (list) async {
                                          for (final temp in list) {
                                            if (temp.state == 0 &&
                                                temp.url != null) {
                                              _goodsFormSkuCustomController
                                                  .urlBatchSku = temp.url!;
                                            }
                                          }
                                        },
                                        addBuilder: (BuildContext context,
                                            Size size, Function action) {
                                          return DSTouchable(
                                            onPress: () {
                                              action();
                                            },
                                            child: SizedBox(
                                              width: size.width,
                                              height: size.height,
                                              child: Icon(
                                                Icons.image,
                                                size: 50,
                                                color: DSColors.color_E5,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    DSButton(
                      size: DSButtonSize.large,
                      mainAxisSize: MainAxisSize.max,
                      type: DSButtonType.primary,
                      onPress: () {
                        Navigator.pop(context);
                        _goodsFormSkuCustomController.batchSetSkuInput();
                      },
                      child: const Text('确定'),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ));
        });
  }

  /// 价格和库存cell
  Widget _buildPriceAndStock(BuildContext context) {
    return DSCell(
        title: '价格和库存',
        value: '批量设置',
        valueTextStyle: TextStyle(color: DSColors.primaryColor),
        onPress: () {
          _buildBatchInputSkuPop();
        });
  }

  /// skus
  Widget _buildSkus(BuildContext context) {
    return Obx(() {
      List<Widget> childrenList = [];
      //添加全民赚佣输入框
      if (_goodsFormController.needToInputRebateSku() &&
          _goodsFormSkuCustomController.skuInputList.isNotEmpty) {
        childrenList.add(_buildRebateSkusInput(context));
      }

      // 添加各类型输入框
      for (int i = 0;
          i < _goodsFormSkuCustomController.skuInputList.length;
          i++) {
        SkuPriceInputListItem item =
            _goodsFormSkuCustomController.skuInputList[i];
        childrenList.add(_buildSkuItem(context, item, i));
      }
      return Column(
        children: childrenList,
      );
    });
  }

  /// sku
  Widget _buildSkuItem(
      BuildContext context, SkuPriceInputListItem data, int index) {
    final List<SKUField> leftRights = [
      SKUField(
        '零售价',
        placeholdText: '输入零售价',
        isShowLaber: true,
        textEditingController: data.price,
      ),
      SKUField(
        '库存',
        placeholdText: '按照实际情况',
        textEditingController: data.stock,
      ),
      SKUField('参考价',
          placeholdText: '(选填)', textEditingController: data.referencePrice)
    ];
    if (_goodsFormController.needToInputWeightSku()) {
      leftRights.add(SKUField('重量',
          placeholdText: '份/kg', textEditingController: data.weight));
    }

    final List<SKUField> inrewardFields = [];
    if (_goodsFormController.needToInputInrewardSku()) {
      inrewardFields.add(SKUField('共享合伙人',
          type: SKUFieldType.topBottom,
          placeholdText: '佣金金额(元)',
          textEditingController: data.bonus));
      inrewardFields.add(SKUField('事业合伙人',
          type: SKUFieldType.topBottom,
          placeholdText: '佣金金额(元)',
          textEditingController: data.managerBonus));
    }

    return FrameSeparateWidget(
        index: index,
        child: Container(
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              border: Border.all(color: DSColors.black12),
            ),
            padding: EdgeInsets.symmetric(
                vertical: DSCommonStyles.spacingMd,
                horizontal: DSCommonStyles.spacingSm),
            child: Column(
              children: [
                Row(
                  children: [
                    //sku图片
                    SizedBox(
                      width: 55,
                      height: 62,
                      child: DSFilePicker(
                        column: 1,
                        max: 1,
                        fileType: FileType.image,
                        fileList: data.url.isNotEmpty ? [data.url] : [],
                        delBack: (index, path) {
                          data.url = "";
                        },
                        callBack: (list) async {
                          for (final temp in list) {
                            if (temp.state == 0 && temp.url != null) {
                              data.url = temp.url!;
                            }
                          }
                        },
                        addBuilder:
                            (BuildContext context, Size size, Function action) {
                          return DSTouchable(
                            onPress: () {
                              action();
                            },
                            child: SizedBox(
                              width: size.width,
                              height: size.height,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.image,
                                    size: 35,
                                    color: DSColors.color_E5,
                                  ),
                                  const SizedBox(height: 6),
                                  Text("配图",
                                      style: context.t12.color_grey3(context)),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(
                      width: context.wbSize.s8,
                    ),
                    Text(
                      data.name,
                      style: context.t14.color_27292b(context),
                      maxLines: 2,
                    )
                  ],
                ),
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
                if (inrewardFields.isNotEmpty)
                  Column(
                    children: [
                      SkuBox(
                        children: inrewardFields,
                      ),
                      const SizedBox(
                        height: 16,
                      )
                    ],
                  ),
              ],
            )));
  }

  Widget _buildRebateSkusInput(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.symmetric(
          vertical: DSCommonStyles.spacingMd,
          horizontal: DSCommonStyles.spacingSm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("全民赚佣", style: context.t14.color_27292b(context)),
          SizedBox(
            height: context.wbSize.s8,
          ),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text("全民赚佣", style: context.t12.color_2e6dff(context)),
            SizedBox(
              width: 120,
              child: Row(
                children: [
                  Text("¥", style: context.t12.color_27292b(context)),
                  Expanded(
                    child: TextField(
                      controller: _goodsFormSkuCustomController
                          .rebateBonusSkuController,
                      keyboardType: TextInputType.number,
                      style: context.t13.color_27292b(context),
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        hintText: "佣金金额",
                        hintStyle: context.t13.color_grey3(context),
                        enabledBorder: InputBorder.none,
                        border: InputBorder.none,
                        isDense: true,
                      ),
                      inputFormatters: [
                        DSTextInputMaskFormatter(mask: '[999999].[99]')
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ]),
        ],
      ),
    );
  }
}
