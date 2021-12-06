import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/goods_play_type.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_box.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_input.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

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
  final _goodsFormController = Get.put(GoodsFormController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: DSColors.white,
        leading: BackButton(
          color: DSColors.color_27292B,
        ),
        title: DSText(
            data: _goodsFormController.fromTitle, type: DSTextType.title1),
        actions: [_buildActions()],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildSort(),
            _buildContext(),
            _buildMedia(),
            _buildSku(context),
            _buildPropertyConfig(),
            _buildMainButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildActions() {
    return DSTouchable(
        style: ButtonStyle(
          overlayColor: MaterialStateProperty.all(DSColors.black26),
        ),
        onPress: () {},
        child: Container(
          padding: const EdgeInsets.all(16),
          child: DSIcon(
            sizeType: DSIconSizeTypes.size24,
            icon: Iconfont.iconQuestion,
            color: DSColors.color_27292B,
          ),
        ));
  }

  /// 1. 行业分类、商品分类
  Widget _buildSort() {
    return Column(
      children: [
        DSCellGroup(
          children: [
            DSCell(
                title: '行业分类',
                value: '果蔬',
                arrowDirection: DSCellArrowDirection.right,
                onPress: () {}),
            DSCell(
                border: false,
                title: '商品分类',
                value: '未分类',
                arrowDirection: DSCellArrowDirection.right,
                onPress: () {}),
          ],
        ),
        // const DSDivider(),
        const SizedBox(height: 8),
      ],
    );
  }

  /// 2. 标题、描述
  Widget _buildContext() {
    return Container(
        color: Colors.white,
        child: DSFieldTheme(
            data: DSFieldThemeData(titleWidth: 70, paddingContent: 10),
            child: Column(children: [
              DSField(
                hint: GoodsManageCopywriting.goodsTitlePlaceholdText,
                title: "标题",
                value: "",
                isRequired: true,
                showError: true,
                showMax: true,
                maxLength: 50,
                change: (text) {},
              ),
              const DSDivider(),
              DSField(
                hint: GoodsManageCopywriting.goodsDesPlaceholdText,
                title: "描述",
                value: "",
                showError: true,
                showMax: true,
                maxLine: 5,
                change: (text) {},
              ),
            ])));
  }

  /// 3. 视频图片
  Widget _buildMedia() {
    return Column(
      children: [
        const SizedBox(
          height: 8,
        ),
        DSCell(title: '视频图片', onPress: () {}),
      ],
    );
  }

  /// 4. 规格及库存
  Widget _buildSku(BuildContext context) {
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
    return SizedBox(
      child: Column(
        children: [
          const SizedBox(height: 8),
          DSCell(
              title: '规格及库存',
              value: '更多规格和库存',
              valueTextStyle: TextStyle(color: DSColors.color_FF6300),
              arrowDirection: DSCellArrowDirection.right,
              onPress: () {
                _goodsFormController.navRoute('自定义sku');
              }),
          Container(
              width: MediaQuery.of(context).size.width,
              color: Colors.white,
              child: Column(
                children: [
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
                    height: 8,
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
      ),
    );
  }

  /// 5. 其他各种属性配置
  Widget _buildPropertyConfig() {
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
              DSField(
                hint: GoodsManageCopywriting.discountPlaceholdText,
                title: "优惠金额",
                value: "",
                maxLength: 10,
                rightWidget: Row(
                  children: const [SizedBox(width: 4), DSText(data: '元/单位')],
                ),
                isRequired: true,
                showError: true,
                change: (text) {},
              )
            else
              const SizedBox(),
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
                  _buildPopFutureFunc();
                }),
            if (_goodsFormController.switchCommodityRoute == 'service')
              DSCell(
                  title: '提货地址', label: '广西庄主自治区南宁市鱼峰区燕子岭路4号', onPress: () {})
            else if (_goodsFormController.switchCommodityRoute == 'logistice')
              DSCell(
                  title: '选择运费模版',
                  value: '默认包邮',
                  valueTextStyle: TextStyle(color: DSColors.color_FF6300),
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {}),
            DSField.input(
              title: '支付后自动核销期限',
              value: '',
              isRequired: true,
              textAlign: TextAlign.right,
              maxLength: 6,
              rightWidget: Center(child: DSText(data: '天'.tr)),
              change: (text) {},
            ),
            const DSDivider(),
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
                onPress: () {},
              ),
              DSButton(
                size: DSButtonSize.large,
                text: "保存草稿箱",
                onPress: () {},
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
  void _buildPopFutureFunc() {
    late DSOverlayFutureFunc cancel;
    cancel = DSActionSheet.show(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DSGrid(
            columnNum: 2,
            children: [
              DSGridItem(
                text: "到店商品",
                icon: DSIcons.photoO,
                onPress: () {
                  cancel();
                  _goodsFormController.switchCommodityRoute = 'service';
                },
                onLongPress: () {
                  cancel();
                  _goodsFormController.switchCommodityRoute = 'service';
                },
              ),
              DSGridItem(
                text: "物流商品",
                icon: DSIcons.photoO,
                onPress: () {
                  cancel();
                  _goodsFormController.switchCommodityRoute = 'logistice';
                },
                onLongPress: () {
                  cancel();
                  _goodsFormController.switchCommodityRoute = 'logistice';
                },
              )
            ],
          ),
        ],
      ),
      cancelText: '取消',
    );
  }
}
