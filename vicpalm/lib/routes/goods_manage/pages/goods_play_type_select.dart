import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/goods_play_type.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_type_select_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';

/// 商品玩法选择界面
@GetXRouteGetPage(
    name: GoodsManagePageKeys.goodsPlayTypeSelect, binding: GoodsManageBinding)
// ignore: must_be_immutable
class GoodsPlayTypeSelect extends GetView<dynamic> {
  ///
  final _goodsManageTypeSelectController =
      Get.find<GoodsManageTypeSelectController>();

  /// 当前标题的名称
  late String _currentTitle;

  ///
  GoodsPlayTypeSelect({Key? key}) : super(key: key) {
    if (Get.arguments != null) {
      // 当前使用场景 GoodsPublishSceneType
      final dynamic sceneType = Get.arguments['sceneType'];
      // 是否是发布虚拟商品
      final dynamic isVirtual = Get.arguments['isVirtual'];
      // eventCode或者是productCode
      final dynamic code = Get.arguments['code'];
      if (sceneType != null) {
        _goodsManageTypeSelectController.sceneType =
            sceneType as GoodsPublishSceneType;
      }
      if (isVirtual != null) {
        _goodsManageTypeSelectController.isVirtual = isVirtual as bool;
      }
      if (code != null) {
        _goodsManageTypeSelectController.editCode = code as String;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    _currentTitle = Get.parameters["goodsTypeTitle"] ?? '玩法选择';
    return Scaffold(
      appBar: DSNavBar(
        title: Text(_currentTitle,
            style: const TextStyle(
                color: CustomTheme.naviBarTitleColor, //设置字体颜色
                fontSize: CustomTheme.fontSize18,
                fontFamily: CustomTheme.fontFamily //设置字体大小ß
                )),
        actions: [_buildActions()],
      ),
      body: DSLoader(
        request: () async {
          if (_goodsManageTypeSelectController.sceneType ==
              GoodsPublishSceneType.productEventNew) {
            //此处有玩法选择限制，先不搞
          }
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return Column(children: [
            _buildNotionBar(),
            _buildPlayContainer(EventType.orginal),
            _buildPlayContainer(EventType.universalRebate),
            _buildPlayContainer(EventType.inreward),
          ]);
        },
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
          height: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: DSIcon(
            icon: Iconfont.iconQuestion,
            color: DSColors.color_27292B,
          ),
        ));
  }

  /// 虚拟商品通知栏
  Widget _buildNotionBar() {
    if (Get.parameters["goodsTypeTitle"] != '虚拟商品玩法') return const SizedBox();
    return Container(
      color: DSColors.lightBlue50,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            GoodsManageCopywriting.virtualNotionText,
            style: TextStyle(color: DSColors.main_color_blue),
          )
        ],
      ),
    );
  }

  /// 三个入口的布局容器控件
  Widget _buildPlayContainer(EventType type) {
    return DSTouchable(
        style: ButtonStyle(
          overlayColor: MaterialStateProperty.all(DSColors.black26),
        ),
        onPress: () {
          _goodsManageTypeSelectController.eventTypeSelectNavRoutes(type);
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: DSColors.white,
              borderRadius: const BorderRadius.all(Radius.circular(12)),
            ),
            child: Row(
              children: [
                _buildPlayContainerLeftIcon(type),
                const SizedBox(
                  width: 8,
                ),
                _buildPlayContainerMiddleInfo(type),
                _buildPlayContainerRightSub(type)
              ],
            ),
          ),
        ));
  }

  /// item 左边icon
  Widget _buildPlayContainerLeftIcon(EventType type) {
    return DSIcon(
      icon: Iconfont.iconSaleValume,
      color: GoodsManageConstantsKeys.titleColors[type]! as Color,
      size: 24,
    );
  }

  /// item中间主要信息
  Widget _buildPlayContainerMiddleInfo(EventType type) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Text(
                GoodsManageConstantsKeys.titles[type] ??
                    GoodsManageCopywriting.orginalText,
                style: TextStyle(
                    color:
                        GoodsManageConstantsKeys.titleColors[type]! as Color),
              ),
              const SizedBox(
                width: 4,
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(4, 1, 4, 1),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                  border: Border.all(
                      color:
                          GoodsManageConstantsKeys.tagsColors[type]! as Color),
                ),
                child: Text(
                  GoodsManageConstantsKeys.tags[type] ?? '',
                  style: TextStyle(
                      color:
                          GoodsManageConstantsKeys.tagsColors[type]! as Color),
                ),
              )
            ],
          ),
          const SizedBox(
            height: 4,
          ),
          Text(
            GoodsManageConstantsKeys.subNames[type] ??
                GoodsManageCopywriting.originalSubhead,
            style: TextStyle(color: DSColors.black6),
          )
        ],
      ),
    );
  }

  /// item右边示例
  Widget _buildPlayContainerRightSub(EventType type) {
    return DSTouchable(
        style: ButtonStyle(
          overlayColor: MaterialStateProperty.all(DSColors.black26),
        ),
        onPress: () {
          _goodsManageTypeSelectController.eventTypeSelectNavRoutes(type);
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              DSIcon(
                icon: Iconfont.iconQuestion,
                color: DSColors.color_27292B,
              ),
              const SizedBox(
                width: 4,
              ),
              Text(
                '示例'.tr,
              )
            ],
          ),
        ));
  }
}
