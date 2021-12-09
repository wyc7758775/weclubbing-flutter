import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/goods_play_type.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_type_select_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/category_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_box.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_input.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';

/// 商品编辑生成表单
@GetXRouteGetPage(
    name: GoodsManagePageKeys.goodsForm, binding: GoodsManageBinding)
class GoodsForm extends StatefulWidget {
  ///
  const GoodsForm({Key? key}) : super(key: key);

  @override
  _GoodsFormState createState() => _GoodsFormState();
}

class _GoodsFormState extends State<GoodsForm> {
  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();
  /// 商品类型选择控制器
  final _goodsTypeSelectController = Get.find<GoodsManageTypeSelectController>();
  /// 用户控制器
  final _userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DSNavBar(
        title: _buildTitleBar(context),
        actions: [_buildActions()],
      ),
      body: DSLoader(
        request: () async {
          // if (protocolData.fileId != null) {
          //   await controller.getSignInfo(
          //       fileId: protocolData.fileId!, signIde: signIde);
          // }
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return SingleChildScrollView(
              child: Column(
                children: [
                  _buildSort(context),
                  _buildContext(context),
                  _buildMedia(context),
                  _buildSku(context),
                  _buildPropertyConfig(context),
                  _buildMainButton(context),
                ],
              ));
        },
      ),
    );
  }

  ///标题栏右侧组件
  Widget _buildActions() {
    return DSTouchable(
        style: ButtonStyle(
          overlayColor: MaterialStateProperty.all(DSColors.black26),
        ),
        onPress: () {},
        child: Container(
          height: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: DSIcon(
            icon: Iconfont.iconQuestion,
            color: DSColors.color_27292B,
          ),
        ));
  }

  Widget _buildTitleBar(BuildContext context) {
    String title = _goodsTypeSelectController.titles[_goodsTypeSelectController.eventType] ?? "";
    Widget mainTitle = Text(title,
        style: const TextStyle(
            color: CustomTheme.naviBarTitleColor, //设置字体颜色
            fontSize: CustomTheme.fontSize18,
            fontFamily: CustomTheme.fontFamily //设置字体大小ß
        ));

    String subTitle = _goodsTypeSelectController.eventType == EventType.inreward ? "公域流量" : "私域流量+直播";
    return Column(
      children: [
        mainTitle,
        const SizedBox(height: 2),
        Text(subTitle,
            style: context.t12.color_ff6300(context)),
      ],
    );
  }

    /// 1. 行业分类、商品分类
  Widget _buildSort(BuildContext context) {
    return Column(
      children: [
        DSCellGroup(
          children: [
            Obx(() => DSCell(
                title: '行业分类',
                value: _goodsFormController.tagName,
                arrowDirection: DSCellArrowDirection.right,
                onPress: () {
                  Get.toNamed<dynamic>(
                    GoodsManagePageKeys.businessIndustry,
                  )!
                      .then((dynamic value) {
                    if (value != null &&
                        value.code != null &&
                        value.name != null) {
                      _goodsFormController.tagName = value.name as String;
                      _goodsFormController.tagCode = value.code as String;
                    }
                  });
                })),
            Obx(() {
              List<Widget> childrenWidget = [];
              for (final item in _goodsFormController.categoryList) {
                if (childrenWidget.length >= 2) {
                  childrenWidget.add(Text(
                      "...",
                      style: context.t12.color_27292b(context)));
                  break;
                }
                childrenWidget.add(Container(
                  alignment: Alignment.center,
                  height: 28,
                  width: 72,
                  constraints: const BoxConstraints(
                    maxWidth: 100),
                  padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
                  margin: EdgeInsets.only(right: context.wbSize.s12),
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(14)),
                      color: Color(0xfff6f7f8)),
                  child: Text(
                      item.name ?? "",
                    style: context.t12.color_27292b(context),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ));
              }
              if (childrenWidget.isEmpty) {
                childrenWidget.add(Container(
                  alignment: Alignment.center,
                  height: 28,
                  width: 72,
                  padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
                  margin: EdgeInsets.only(right: context.wbSize.s12),
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(14)),
                      color: Color(0xfff6f7f8)),
                  child: Text(
                    "未分类",
                    style: context.t12.color_27292b(context),
                  ),
                ));
              }
              return DSCell(
                  border: false,
                  title: '商品分类',
                  valueWidget: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: childrenWidget,
                  ),
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    if (_userController.merchantInfo.code != null) {
                      final Map<String, dynamic> params = <String, dynamic>{};
                      params['eventTypeParams'] = <String, dynamic>{
                        "storeCode": _userController.merchantInfo.code,
                        "countEvent": 0,
                        "excludeEmpty": 0,
                        "statuses": json.encode([1, 2, 4]),
                      };
                      params['isSelects'] = true;
                      params['categorySelectsList'] = _goodsFormController.categoryList;
                      Get.toNamed<dynamic>(GoodsManagePageKeys.categorySelectList,
                          arguments: params)!
                          .then((dynamic value) {
                        if (value != null) {
                          _goodsFormController.categoryList = value as List<CategoryListItemEntity>;
                        }
                      });
                    }
                  });

            }),
          ],
        ),
        // const DSDivider(),
        SizedBox(height: context.wbSize.s8),
      ],
    );
  }

  /// 2. 标题、描述
  Widget _buildContext(BuildContext context) {
    return Container(
        color: Colors.white,
        child: DSFieldTheme(
            data: DSFieldThemeData(titleWidth: 70, paddingContent: 10),
            child: Column(children: [
              const DSCell(
                  border: false,
                  title: '标题',
              ),
              DSField(
                hint: GoodsManageCopywriting.goodsTitlePlaceholdText,
                value: _goodsFormController.title,
                isRequired: true,
                showError: true,
                showMax: true,
                maxLength: 50,
                change: (text) {
                  _goodsFormController.title = text;
                },
              ),
              const DSDivider(),
              const DSCell(
                border: false,
                title: '描述',
              ),
              DSField(
                hint: GoodsManageCopywriting.goodsDesPlaceholdText,
                value: _goodsFormController.description,
                showError: true,
                showMax: true,
                maxLine: 5,
                change: (text) {
                  _goodsFormController.description = text;
                },
              ),
            ])));
  }

  /// 3. 视频图片
  Widget _buildMedia(BuildContext context) {
    final cellThemeData = DSCellTheme.of(context);
    return Container(
      margin: EdgeInsets.only(top: context.wbSize.s8),
      color: context.color_white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DSCell(
            border: false,
            title: '视频图片',
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: cellThemeData.cellHorizontalPadding ?? 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  GoodsManageCopywriting.goodsMediaText,
                  style: context.t12.color_grey3(context),
                ),
                SizedBox(
                  height: context.wbSize.s10,
                ),
                DSFilePicker(
                  column: 5,
                  max: 1,
                  fileType: FileType.video,
                  fileList: _goodsFormController.videoList,
                  delBack: (index, path) {
                    _goodsFormController.videoList.removeAt(index);
                  },
                  callBack: (list) async {
                    _goodsFormController.videoList.clear();
                    for (final temp in list) {
                      if (temp.state == 0 && temp.url != null) {
                        _goodsFormController.videoList.add(temp.url!);
                      }
                    }
                  },
                  addBuilder: (BuildContext context, Size size, Function action) {
                    return DSTouchable(
                      onPress: () {
                        action();
                      },
                      child: Container(
                        width: size.width,
                        height: size.height,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border:
                            Border.all(width: 0.5, color: DSColors.borderColor)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image,
                              size: 25,
                              color: DSColors.color_E5,
                            ),
                            const SizedBox(height: 6),
                            Text("视频(选填)",
                                style:
                                TextStyle(color: DSColors.color_E5, fontSize: 10)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(
                  height: context.wbSize.s8,
                ),
                DSFilePicker(
                  column: 5,
                  max: 6,
                  fileType: FileType.image,
                  fileList: _goodsFormController.pictureList,
                  delBack: (index, path) {
                    _goodsFormController.pictureList.removeAt(index);
                  },
                  callBack: (list) async {
                    _goodsFormController.pictureList.clear();
                    for (final temp in list) {
                      if (temp.state == 0 && temp.url != null) {
                        _goodsFormController.pictureList.add(temp.url!);
                      }
                    }
                  },
                  addBuilder: (BuildContext context, Size size, Function action) {
                    return DSTouchable(
                      onPress: () {
                        action();
                      },
                      child: Container(
                        width: size.width,
                        height: size.height,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border:
                            Border.all(width: 0.5, color: DSColors.borderColor)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image,
                              size: 25,
                              color: DSColors.color_E5,
                            ),
                            const SizedBox(height: 6),
                            Text("轮播图",
                                style:
                                TextStyle(color: DSColors.color_E5, fontSize: 10)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(
                  height: context.wbSize.s10,
                ),
                Text(
                  GoodsManageCopywriting.goodsMediaText,
                  style: context.t12.color_grey3(context),
                ),
                SizedBox(
                  height: context.wbSize.s10,
                ),
                DSFilePicker(
                  column: 5,
                  max: 18,
                  fileType: FileType.image,
                  fileList: _goodsFormController.detailPictureList,
                  delBack: (index, path) {
                    _goodsFormController.detailPictureList.removeAt(index);
                  },
                  callBack: (list) async {
                    _goodsFormController.detailPictureList.clear();
                    for (final temp in list) {
                      if (temp.state == 0 && temp.url != null) {
                        _goodsFormController.detailPictureList.add(temp.url!);
                      }
                    }
                  },
                  addBuilder: (BuildContext context, Size size, Function action) {
                    return DSTouchable(
                      onPress: () {
                        action();
                      },
                      child: Container(
                        width: size.width,
                        height: size.height,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border:
                            Border.all(width: 0.5, color: DSColors.borderColor)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image,
                              size: 25,
                              color: DSColors.color_E5,
                            ),
                            const SizedBox(height: 6),
                            Text("轮播图",
                                style:
                                TextStyle(color: DSColors.color_E5, fontSize: 10)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          SizedBox(
            height: context.wbSize.s10,
          ),
        ],
      ),
    );
  }

  /// 4. 规格及库存
  Widget _buildSku(BuildContext context) {
    final List<SKUField> leftRights = [
      SKUField('零售价',
          placeholdText: '输入零售价', isShowLaber: true, onChanged: (value) {}),
      SKUField('库存', placeholdText: '按照实际情况', onChanged: (value) {}),
      SKUField('参考价', placeholdText: '(选填)', onChanged: (value) {})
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
        Container(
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
                SKUField(
                  '全民赚佣',
                  laberText: '他人购买后分享人获得佣金',
                  placeholdText: '佣金金额',
                  type: SKUFieldType.line,
                ),
                const SizedBox(
                  height: 16,
                ),
                SkuBox(
                  children: leftRights,
                ),
                const SizedBox(
                  height: 16,
                ),
                SkuBox(
                  children: inrewardFields,
                ),
                const SizedBox(
                  height: 16,
                )
              ],
            )),
        const SizedBox(height: 8),
      ],
    );
  }

  /// 5. 其他各种属性配置
  Widget _buildPropertyConfig(BuildContext context) {
    return Obx(() => Container(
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
                    padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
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
                              contentPadding: EdgeInsets.all(context.wbSize.s10),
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
            DSCell(
                title: '商品途径',
                value: _goodsFormController
                    .commodityRoutes[_goodsFormController.switchCommodityRoute],
                arrowDirection: DSCellArrowDirection.right,
                onPress: () {
                  _buildPopTypeCodeSelect();
                }),
            if (_goodsFormController.switchCommodityRoute == 'service')
              DSCell(
                  title: '提货地址', label: _goodsFormController.address)
            else if (_goodsFormController.switchCommodityRoute == 'logistice')
              DSCell(
                  title: '选择运费模板',
                  value: '默认包邮',
                  valueTextStyle: TextStyle(color: DSColors.color_FF6300),
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    Get.toNamed<dynamic>(UserPageKeys.freightTemplatePage);
                  }),
            if (_goodsFormController.switchCommodityRoute == 'service')
              Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12, vertical: context.wbSize.s6),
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
                              contentPadding: EdgeInsets.all(context.wbSize.s10),
                            ),
                            onChanged: (value) {
                              _goodsFormController.autoFinishTime = value;
                            },
                            inputFormatters: [
                              DSTextInputMaskFormatter(mask: '[999]')
                            ],
                          ),
                        ),
                        Text("天", style: context.t14.color_27292b(context),),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
                    child: const DSDivider(),
                  ),
                ],
              ),
            DSCell(
              title: "支持退款",
              border: false,
              rightIconWidget: DSSwitch(
                value: _goodsFormController.switchReturnValue,
                onChange: ({required bool value}) {
                  setState(() {
                    _goodsFormController.switchReturnValue = value;
                  });
                },
              ),
            ),
          ],
        )));
  }

  /// 6. 发布新建 保存草稿箱
  Widget _buildMainButton(BuildContext context) {
    final double safeBottom = MediaQuery.of(context).padding.bottom;
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Column(
        children: [
          const SizedBox(
            height: 16,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              DSButton(
                size: DSButtonSize.large,
                text: "发布新建",
                type: DSButtonType.primary,
                onPress: () {
                  _goodsFormController.eventPublish(0);
                },
              ),
              DSButton(
                size: DSButtonSize.large,
                text: "保存草稿箱",
                onPress: () {
                  _goodsFormController.eventPublish(1);
                },
              )
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          DSTouchable(
              onPress: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DSIcon(
                    icon: Iconfont.iconQuestion,
                    color: DSColors.blue,
                  ),
                  const SizedBox(width: 4),
                  DSText(
                    data: '商品发布规范',
                    style: TextStyle(color: DSColors.blue),
                  )
                ],
              )),
          SizedBox(
            height: safeBottom,
          )
        ],
      ),
    );
  }

  /// 7. 到店商品 - 物流商品
  void _buildPopTypeCodeSelect() {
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
