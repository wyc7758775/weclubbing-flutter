import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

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
          _buildSku(),
          _buildPropertyConfig(),
          _buildMainButton(context),
        ],
      )),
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
                hint: "例如：韩版复古皮鞋，新潮时尚款",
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
                hint: "例如：商品的详情说明（选填）",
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
  Widget _buildSku() {
    return SizedBox(
      child: Column(
        children: [
          const SizedBox(height: 8),
          DSCell(
              title: '规格及库存',
              value: '更多规格和库存',
              valueTextStyle: TextStyle(color: DSColors.color_FF6300),
              arrowDirection: DSCellArrowDirection.right,
              onPress: () {}),
          Container(
            height: 100,
            color: Colors.white,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  bool _switchValue = true;

  /// 5. 其他各种属性配置
  Widget _buildPropertyConfig() {
    return Column(
      children: [
        DSCell(
          title: "分享优惠",
          rightIconWidget: DSSwitch(
            value: _switchValue,
            onChange: ({required bool value}) {
              setState(() {
                _switchValue = value;
              });
            },
          ),
        ),
        DSCell(
            title: '设置额截止时间',
            value: '2031-08-13 20:20',
            arrowDirection: DSCellArrowDirection.right,
            onPress: () {}),
        DSCell(
            title: '商品途径',
            value: '到店商品',
            arrowDirection: DSCellArrowDirection.right,
            onPress: () {
              _buildPopFutureFunc();
            }),
        DSCell(
            title: '提货地址',
            // value: '广西庄主自治区南宁市鱼峰区燕子岭路4号',
            label: '广西庄主自治区南宁市鱼峰区燕子岭路4号',
            // rightIcon: DSIcons.locationO,
            onPress: () {}),
        DSCell(
          title: "支持退款",
          border: false,
          rightIconWidget: DSSwitch(
            value: _switchValue,
            onChange: ({required bool value}) {
              setState(() {
                _switchValue = value;
              });
            },
          ),
        ),
      ],
    );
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
                },
                onLongPress: () {
                  cancel();
                },
              ),
              DSGridItem(
                text: "物流商品",
                icon: DSIcons.photoO,
                onPress: () {
                  cancel();
                },
                onLongPress: () {
                  cancel();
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
