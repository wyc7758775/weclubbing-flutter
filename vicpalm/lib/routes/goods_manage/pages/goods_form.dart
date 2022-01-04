import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/goods_form_context.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/goods_form_lock_Inreward.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/goods_form_media.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/goods_form_property.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/goods_form_sku.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/goods_form_sort.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

/// 商品编辑生成表单
@GetXRouteGetPage(
  name: GoodsManagePageKeys.goodsForm,
  binding: GoodsManageBinding,
  middlewares: [
    MustSignIn,
  ],
)
class GoodsForm extends GetView<dynamic> {
  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();

  ///
  GoodsForm({Key? key}) : super(key: key) {
    if (Get.arguments != null) {
      // 当前正在发布的商品类型 EventType
      final dynamic eventType = Get.arguments['eventType'];
      // 当前使用场景 GoodsPublishSceneType
      final dynamic sceneType = Get.arguments['sceneType'];
      // 是否是发布虚拟商品
      final dynamic isVirtual = Get.arguments['isVirtual'];
      if (eventType != null) {
        _goodsFormController.eventType = eventType as EventType;
      }
      if (sceneType != null) {
        _goodsFormController.sceneType = sceneType as GoodsPublishSceneType;
        if (Get.arguments['code'] != null) {
          // 商品code
          _goodsFormController.editCode =
              Get.arguments['code'] as String;
        }
      }
      if (isVirtual != null) {
        _goodsFormController.isVirtual = isVirtual as bool;
      } else {
        _goodsFormController.isVirtual = false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DSNavBar(
        title: _buildTitleBar(context),
        actions: [_buildActions()],
      ),
      body: DSLoader(
        request: () async {
          if (_goodsFormController.editCode != null) {
            if (_goodsFormController.sceneType ==
                GoodsPublishSceneType.eventEdit) {
              //商品编辑
              await _goodsFormController
                  .getEditEventData(_goodsFormController.editCode!);
            } else {
              //货源编辑，货源发商品
              await _goodsFormController
                  .getEditProductData(_goodsFormController.editCode!);
            }
          }
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return SingleChildScrollView(
              child: Column(
            children: [
              // 行业分类、商品分类
              GoodsFormSort(),
              // 标题、描述
              GoodsFormContext(),
              // 视频、轮播图、详情图
              GoodsFormMedia(),
              // 规格及库存输入框，显示
              GoodsFormSku(),
              // 货源发布，锁定分佣
              GoodsFormLockInreward(),
              // 属性配置
              GoodsFormProperty(),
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
    String title = "";
    if (_goodsFormController.isEventScene()) {
      title =
          GoodsManageConstantsKeys.titles[_goodsFormController.eventType] ?? "";
    } else {
      title = _goodsFormController.sceneType == GoodsPublishSceneType.productNew
          ? "新增货源"
          : "编辑货源";
    }

    Widget mainTitle = Text(title,
        style: const TextStyle(
            color: CustomTheme.naviBarTitleColor, //设置字体颜色
            fontSize: CustomTheme.fontSize18,
            fontFamily: CustomTheme.fontFamily //设置字体大小ß
            ));

    String subTitle = _goodsFormController.eventType == EventType.inreward
        ? "公域流量"
        : "私域流量+直播";
    return Column(
      children: [
        mainTitle,
        if (_goodsFormController.isEventScene())
          const SizedBox(height: 2),
        if (_goodsFormController.isEventScene())
          Text(subTitle, style: context.t12.color_ff6300(context)),
      ],
    );
  }

  /// 6. 发布新建 保存草稿箱
  Widget _buildMainButton(BuildContext context) {
    final double safeBottom = MediaQuery.of(context).padding.bottom;

    bool showDraftButton =
        _goodsFormController.sceneType == GoodsPublishSceneType.productNew ||
            _goodsFormController.sceneType == GoodsPublishSceneType.eventNew;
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
                  _goodsFormController.publish(draft: false);
                },
              ),
              if (showDraftButton)
                DSButton(
                  size: DSButtonSize.large,
                  text: "保存草稿箱",
                  onPress: () {
                    _goodsFormController.publish(draft: true);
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
                  Text(
                    '商品发布规范',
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
}
