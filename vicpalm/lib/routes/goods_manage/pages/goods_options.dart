import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_item_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/button/button.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 商品管理中的功能按钮
// ignore: must_be_immutable
class GoodsOptionsWidget extends StatelessWidget {
  /// 商品列表控制器
  final _goodsManageController = Get.put(GoodsManageController());

  /// 商品管理控制器
  final _goodsManageItemController = Get.put(GoodsManageItemController());

  /// 商品管理类别
  String type;

  /// 构造初始化
  GoodsOptionsWidget({
    Key? key,
    required this.type,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildOptions();
  }

  ///
  Widget _buildOptions() {
    /// 售卖中的商品item功能按钮
    final Widget onSaleWidget = Row(
      children: [
        DSButton(
          text: "编辑",
          onPress: () {},
        ),
        const SizedBox(
          width: 8,
        ),
        DSPopoverButton(
          allowClick: true,
          direction: DSPopoverDirection.top,
          popoverBoxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5.0,
            )
          ],
          popoverBuilder: (context) {
            void onPress(String key) {
              // ignore: avoid_print
              print(key);
            }

            return DSPopoverActions(
              children: <Widget>[
                DSPopoverAction(
                  icon: Icons.add,
                  text: '复制发布',
                  onPress: () => onPress('复制发布'),
                ),
                DSPopoverAction(
                  icon: Icons.edit,
                  text: '上架商品',
                  onPress: () => onPress('上架商品'),
                ),
                DSPopoverAction(
                  icon: Icons.edit,
                  text: '删除商品',
                  onPress: () => onPress('删除商品'),
                ),
              ],
            );
          },
          builder: (_, show) => DSButton(
            plain: true,
            text: '更多',
            onPress: show,
          ),
          activeBuilder: (_, show) => DSButton(
            plain: true,
            text: '更多',
            onPress: show,
          ),
        ),
        const SizedBox(
          width: 8,
        )
      ],
    );

    /// 待发布的代理商品Item的功能按钮
    final Map<String, Widget> agentOptions = {
      '代理待发布': Row(
        children: [
          DSButton(
            text: "一键发布",
            type: DSButtonType.primary,
            onPress: () {},
          ),
          const SizedBox(
            width: 8,
          ),
          DSButton(
            text: "退出代理",
            onPress: () {},
          ),
          const SizedBox(
            width: 8,
          )
        ],
      ),
      '代理待审核': Row(
        children: [
          DSButton(
            text: "查看详情",
            onPress: () {},
          ),
          const SizedBox(
            width: 8,
          ),
          DSButton(
            text: "取消申请",
            onPress: () {},
          ),
          const SizedBox(
            width: 8,
          )
        ],
      )
    };
    if (type == 'shelf') {
      return Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 0, 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (_goodsManageItemController.totalNum != '')
              DSText(
                data: '销售量：${_goodsManageItemController.totalNum}',
                style: TextStyle(color: DSColors.color_858C96),
              )
            else
              const SizedBox(),
            onSaleWidget
          ],
        ),
      );
    } else {
      return Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 0, 16),
        child: Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_goodsManageItemController.totalNum != '')
                  DSText(
                    data: '销售量：${_goodsManageItemController.totalNum}',
                    style: TextStyle(color: DSColors.color_858C96),
                  )
                else
                  const SizedBox(),
                agentOptions[
                        _goodsManageController.agentGoodsTyep.toString()] ??
                    Container()
              ],
            )),
      );
    }
  }
}
