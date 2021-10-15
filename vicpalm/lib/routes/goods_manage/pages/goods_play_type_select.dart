import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/goods_play_type.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_play_typeSelect_controler.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/icon/icon.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

export 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';

/// 商品玩法选择界面
@GetXRouteGetPage(
    name: GoodsManagePageKeys.goodsPlayTypeSelect, binding: GoodsManageBinding)
// ignore: must_be_immutable
class GoodsPlayTypeSelect extends GetView<dynamic> {
  ///
  final _goodsPlayTypeSelectControler = Get.put(GoodsPlayTypeSelectControler());

  /// 当前标题的名称
  late String _currentTitle;

  @override
  Widget build(BuildContext context) {
    _currentTitle = Get.parameters["goodsTypeTitle"] ?? '玩法选择';
    return Scaffold(
      appBar: AppBar(
        backgroundColor: DSColors.white,
        leading: BackButton(
          color: DSColors.color_27292B,
        ),
        title: DSText(data: _currentTitle, type: DSTextType.title1),
        actions: [_buildActions()],
      ),
      body: Column(children: [
        _buildNotionBar(),
        _buildPlayContainer('orginal'),
        _buildPlayContainer('universalRebate'),
        _buildPlayContainer('inreward'),
      ]),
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
          DSText(
            data: GoodsManageCopywriting.virtualNotionText,
            style: TextStyle(color: DSColors.main_color_blue),
          )
        ],
      ),
    );
  }

  /// 三个入口的布局容器控件
  Widget _buildPlayContainer(String type) {
    return DSTouchable(
        style: ButtonStyle(
          overlayColor: MaterialStateProperty.all(DSColors.black26),
        ),
        onPress: () {
          _goodsPlayTypeSelectControler.navRoutes(type);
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
  Widget _buildPlayContainerLeftIcon(String type) {
    return DSIcon(
      icon: Iconfont.iconSaleValume,
      color: _goodsPlayTypeSelectControler.titleColors[type]! as Color,
      sizeType: DSIconSizeTypes.size24,
    );
  }

  /// item中间主要信息
  Widget _buildPlayContainerMiddleInfo(String type) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              DSText(
                data: _goodsPlayTypeSelectControler.titles[type] ??
                    GoodsManageCopywriting.orginalText,
                type: DSTextType.title3,
                style: TextStyle(
                    color: _goodsPlayTypeSelectControler.titleColors[type]!
                        as Color),
              ),
              const SizedBox(
                width: 4,
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(4, 1, 4, 1),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                  border: Border.all(
                      color: _goodsPlayTypeSelectControler.tagsColors[type]!
                          as Color),
                ),
                child: DSText(
                  style: TextStyle(
                      color: _goodsPlayTypeSelectControler.tagsColors[type]!
                          as Color),
                  data: _goodsPlayTypeSelectControler.tags[type],
                ),
              )
            ],
          ),
          const SizedBox(
            height: 4,
          ),
          DSText(
            style: TextStyle(color: DSColors.black6),
            data: _goodsPlayTypeSelectControler.subNames[type] ??
                GoodsManageCopywriting.originalSubhead,
          )
        ],
      ),
    );
  }

  /// item右边示例
  Widget _buildPlayContainerRightSub(String type) {
    return DSTouchable(
        style: ButtonStyle(
          overlayColor: MaterialStateProperty.all(DSColors.black26),
        ),
        onPress: () {
          _goodsPlayTypeSelectControler.navRoutes(type);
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
              DSText(
                data: '示例'.tr,
              )
            ],
          ),
        ));
  }
}
