import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/alert_dialogs.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_sku_custom_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/sku_price_input_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/spec_list_item_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/batch_sku_input.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_box.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_input.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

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
  name: GoodsManagePageKeys.shelfGoodsManage,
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
      Get.find<GoodsFormSkuCustomController>();

  ///
  GoodsFormSkuCustom({Key? key}) : super(key: key) {
    if (_goodsFormController.skuPropertyList.isNotEmpty) {
      _goodsFormSkuCustomController.skuPropertyList
          .addAll(_goodsFormController.skuPropertyList);
    }
    if (_goodsFormController.skuInputList.isNotEmpty) {
      _goodsFormSkuCustomController.skuInputList
          .addAll(_goodsFormController.skuInputList);
      //深拷贝
      // _goodsFormSkuCustomController.skuInputList =
      //     _goodsFormController.skuInputList.map((e) => e.copy()).toList();
    }
    if (_goodsFormController.rebateBonusSkuController.text.isNotEmpty) {
      _goodsFormSkuCustomController.rebateBonusSkuController.text =
          _goodsFormController.rebateBonusSkuController.text;
    }
    if (_goodsFormController.canEditSkuProperty()) {
      _goodsFormSkuCustomController.getSpecList().then((value) {
        skuPop();
      });
    } else {
      //获取sku规格
      String? productCode;
      if (_goodsFormController.sceneType == GoodsPublishSceneType.eventEdit) {
        productCode = _goodsFormController.editGoodsInfo?.product?.code;
      } else {
        productCode = _goodsFormController.editProductInfo?.code;
      }
      if (productCode != null) {
        _goodsFormSkuCustomController.getProductSpecList(productCode);
      }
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
                  if (_goodsFormSkuCustomController.saveSkuInput()) {
                    Get.back<dynamic>();
                  }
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
            child: Text(
              '添加规格',
              style: TextStyle(color: DSColors.primaryColor),
            ),
          ),
        ),
      ),
    );
  }

  /// 已选择的规格数组
  Widget _buildSkuPrototype(BuildContext context) {
    return Obx(() {
      final childrenWidget = <Widget>[];

      final skuPropertyList = _goodsFormController.canEditSkuProperty()
          ? _goodsFormSkuCustomController.skuPropertyList
          : _goodsFormSkuCustomController.skuPropertyListEventEdit;

      for (int i = 0; i < skuPropertyList.length; i++) {
        childrenWidget.add(_buildSkuProperty(i));
        if (i < skuPropertyList.length - 1) {
          childrenWidget.add(const DSDivider());
        }
      }

      if (_goodsFormController.canEditSkuProperty() &&
          skuPropertyList.length < 2) {
        childrenWidget.add(_buildAddSkuPrototype());
      }

      return Column(
        children: childrenWidget,
      );
    });
  }

  /// 已选择的规格数组item
  Widget _buildSkuProperty(int mIndex) {
    final BuildContext context = Get.context!;

    final List<Widget> skuProperty = [];

    String skuPropertyName = "";
    if (_goodsFormController.canEditSkuProperty()) {
      final item = _goodsFormSkuCustomController.skuPropertyList[mIndex];
      skuPropertyName = item.name;
      for (int sIndex = 0; sIndex < item.customSkuList.length; sIndex++) {
        skuProperty.add(_buildSkuChanged(item.customSkuList[sIndex],
            mIndex: mIndex, sIndex: sIndex));
      }
    } else {
      final item =
          _goodsFormSkuCustomController.skuPropertyListEventEdit[mIndex];
      skuPropertyName = item.name ?? "";
      if (item.productSpecs != null) {
        for (int sIndex = 0; sIndex < item.productSpecs!.length; sIndex++) {
          if (item.productSpecs![sIndex].value != null) {
            skuProperty
                .add(_buildSkuChanged(item.productSpecs![sIndex].value!));
          }
        }
      }
    }

    if (_goodsFormController.canEditSkuProperty()) {
      skuProperty.add(DSTagTheme(
        data: DSTagThemeData(
            borderWidth: 1, borderColor: const Color(0xffABB1B8)),
        child: DSTag(
          title: "+添加自定义",
          isFold: false,
          click: () {
            if (_goodsFormSkuCustomController.addShowCustomSkuPop(mIndex)) {
              _buildSkuPopInput();
            }
          },
        ),
      ));
    }

    return Container(
      padding: EdgeInsets.all(DSCommonStyles.spacingMd),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(skuPropertyName, style: context.t16.color_27292b(context)),
              if (_goodsFormController.canEditSkuProperty())
                DSIcon(
                  onPress: () {
                    _goodsFormSkuCustomController.delSkuPropertyList(mIndex);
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
  Widget _buildSkuChanged(String title, {int? mIndex, int? sIndex}) {
    return DSTagTheme(
      data: DSTagThemeData(
          color: const Color(0xffE0EFFF),
          titleStyle: const TextStyle(color: Color(0xff2E6DFF))),
      child: DSTag(
        showDel: _goodsFormController.canEditSkuProperty(),
        title: title,
        click: () {
          if (_goodsFormController.canEditSkuProperty() &&
              mIndex != null &&
              sIndex != null) {
            _goodsFormSkuCustomController.editShowCustomSkuPop(mIndex, sIndex);
            _buildSkuPopInput();
          }
        },
        delClick: () {
          if (_goodsFormController.canEditSkuProperty() &&
              mIndex != null &&
              sIndex != null) {
            _goodsFormSkuCustomController.delCustomSkuItem(mIndex, sIndex);
          }
        },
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
          color: isSelect ? const Color(0xff2E6DFF) : const Color(0xfff4f4f4),
          titleStyle: TextStyle(
              color: isSelect ? context.color_white : context.color_27292b)),
      child: DSTag(
        title: itemData.name ?? "",
        isFold: false,
        click: () {
          _goodsFormSkuCustomController.addPopSkuSelectItem(itemData);
        },
      ),
    );
  }

  /// sku规格弹框
  void skuPop() {
    final BuildContext context = Get.context!;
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
                        for (var item
                            in _goodsFormSkuCustomController.specList) {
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
    showDialog<dynamic>(
        context: Get.context!,
        builder: (BuildContext context) {
          return AlertDialogs(
              actionHidden: false,
              leftAction: () {
                Navigator.pop(context);
                _goodsFormSkuCustomController.closeCustomSkuPop();
              },
              rightAction: () {
                if (_goodsFormSkuCustomController.addCustomSkuItem()) {
                  Navigator.pop(context);
                  _goodsFormSkuCustomController.closeCustomSkuPop();
                }
              },
              view: SizedBox(
                height: 160,
                width: 250,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: context.wbSize.s16),
                    Text('自定义', style: context.t16.fw500),
                    SizedBox(height: context.wbSize.s16),
                    Expanded(
                      child: Container(
                        height: 40,
                        alignment: Alignment.center,
                        margin: EdgeInsets.symmetric(
                            horizontal: context.wbSize.s16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            width: 1,
                            color: context.color_grey3,
                          ),
                        ),
                        child: TextField(
                          style: context.t14.color_27292b(context),
                          autofocus: true,
                          maxLines: 3,
                          controller: _goodsFormSkuCustomController
                              .customSkuPopTextFieldController,
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            filled: true,
                            hintText: "请输入",
                            // isCollapsed: true,
                            hintStyle: context.t14.color_grey3(context),
                            enabledBorder: InputBorder.none,
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: context.wbSize.s10),
                          ),
                          maxLength: 25,
                          onChanged: (value) {},
                        ),
                      ),
                    ),
                    SizedBox(height: context.wbSize.s16),
                  ],
                ),
              ));
        });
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
                              if (_goodsFormController
                                  .needToInputReferenceSku())
                                Column(
                                  children: [
                                    BatchSkuField(
                                      '参考价',
                                      hintText: '请填写参考价',
                                      textEditingController:
                                          _goodsFormSkuCustomController
                                              .referencePriceBatchSkuController,
                                    ),
                                    const DSDivider(),
                                  ],
                                ),
                              if (_goodsFormController
                                  .needToInputSuggestedPriceSku())
                                Column(
                                  children: [
                                    BatchSkuField(
                                      '建议价',
                                      hintText: '请填写建议价',
                                      textEditingController:
                                          _goodsFormSkuCustomController
                                              .suggestedPriceBatchSkuController,
                                    ),
                                    const DSDivider(),
                                  ],
                                ),
                              if (_goodsFormController
                                  .needToInputDamagePriceSku())
                                Column(
                                  children: [
                                    BatchSkuField(
                                      '违约金',
                                      hintText: '请填写违约金',
                                      textEditingController:
                                          _goodsFormSkuCustomController
                                              .damagePriceBatchSkuController,
                                    ),
                                    const DSDivider(),
                                  ],
                                ),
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
          if (_goodsFormSkuCustomController.skuInputList.isEmpty) {
            DSToast.show(text: "请先添加规格");
          } else {
            _buildBatchInputSkuPop();
          }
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
        final List<SKUField> leftRights = [];
        final List<SKUField> inrewardFields = [];

        final skuMap =
            _goodsFormController.getNeedToInputSkuMap(skuInputData: item);
        skuMap.forEach((key, dynamic value) {
          final map = value as Map;

          //货源发布商品不填sku
          bool notShowStock = _goodsFormController.sceneType ==
                  GoodsPublishSceneType.productEventNew &&
              key == "stock";

          if (map.containsKey("name") && !notShowStock) {
            String name = map["name"] as String;
            //只展示，不输入
            bool onlyShow = map.containsKey("onlyShow");

            if (map.containsKey("skuInputListType") &&
                map.containsKey("skuInputController") &&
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
              bool isLock = map.containsKey("isLock") && map["isLock"] as bool;

              final item = SKUField(
                name,
                type: fieldType,
                enabled: !isLock,
                laberText:
                    key == "rebateBonus" ? '他人购买后分享人获得佣金' : "名片商城收益 0.00",
                isShowLaber: key == "price" &&
                    _goodsFormController.needToInputInrewardSku(),
                placeholdText: map["placeholderText"] as String,
                inputFormatters: inputFormatters,
                textEditingController:
                    map["skuInputController"] as TextEditingController,
              );
              if (fieldType == SKUFieldType.leftRight) {
                leftRights.add(item);
              } else if (fieldType == SKUFieldType.topBottom) {
                inrewardFields.add(item);
              }
            }
          }
        });

        childrenList.add(_buildSkuItem(context,
            data: item,
            index: i,
            leftRights: leftRights,
            inrewardFields: inrewardFields));
      }
      return Column(
        children: childrenList,
      );
    });
  }

  /// sku
  Widget _buildSkuItem(BuildContext context,
      {required SkuPriceInputListItem data,
      required int index,
      required List<SKUField> leftRights,
      required List<SKUField> inrewardFields}) {
    String name = '';
    if (_goodsFormController.canEditSkuProperty()) {
      if (data.productSpecs.isNotEmpty) {
        for (var i = 0; i < data.productSpecs.length; i++) {
          name += data.productSpecs[i].value;
          if (i != data.productSpecs.length - 1) {
            name += '-';
          }
        }
      }
    } else {
      name = data.name;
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
              crossAxisAlignment: CrossAxisAlignment.start,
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
                      name,
                      style: context.t14.color_27292b(context),
                      maxLines: 2,
                    )
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                const DSDivider(),
                _buildSkuInputTopLine(context, data),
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

  ///
  Widget _buildSkuInputTopLine(
      BuildContext context, SkuPriceInputListItem data) {
    List<Widget> skuList = [];

    //货源发布商品
    if (_goodsFormController.sceneType ==
        GoodsPublishSceneType.productEventNew) {
      if (data.suggestedPrice.text.isNotEmpty) {
        skuList.add(
          Text('建议零售价：¥${data.suggestedPrice.text}',
              style: context.t12.color_2e6dff(context)),
        );
      }
      skuList.add(
        Text('出厂价：¥${data.channelPrice}',
            style: context.t12.color_2e6dff(context)),
      );
      skuList.add(
        Text('库存：${data.stock.text}', style: context.t12.color_2e6dff(context)),
      );
    }

    //分享优惠
    if (_goodsFormController.sceneType ==
            GoodsPublishSceneType.productEventNew &&
        _goodsFormController.switchPreferentialValue &&
        _goodsFormController.discountPriceController.text.isNotEmpty) {
      skuList.add(
        Text("分享优惠¥${_goodsFormController.discountPriceController.text}",
            style: context.t12.color_2e6dff(context)),
      );
    }

    //锁定零售价提示
    bool bLockPrice = _goodsFormController.productEventNewIsLockPrice();
    //锁定分佣提示
    bool bLockInreward = _goodsFormController.isLockInreward();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: context.wbSize.s8,
        ),
        Wrap(
          runSpacing: 5,
          spacing: 30,
          children: skuList,
        ),
        if (bLockPrice)
          Padding(
            padding: EdgeInsets.only(top: context.wbSize.s8),
            child:
                Text("零售价已经被厂家锁定，不可更改", style: context.t12.color_red(context)),
          ),
        if (bLockInreward)
          Padding(
            padding: EdgeInsets.only(top: context.wbSize.s8),
            child: Text("总店已锁定分佣金额，如有疑问请联系总店",
                style: context.t12.color_red(context)),
          ),
      ],
    );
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
