import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_item_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/button/button.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'goods_manage_list_item.dart';

/// 商品管理中的功能按钮
// ignore: must_be_immutable
class GoodsOptionsWidget extends StatelessWidget {
  /// 商品列表控制器
  final _goodsManageController = Get.put(GoodsManageController());

  /// 商品管理控制器
  final _goodsManageItemController = Get.put(GoodsManageItemController());

  /// 商品管理类别
  GoodsItemType? type = GoodsItemType.shelf;

  /// 构造初始化
  GoodsOptionsWidget({
    Key? key,
    this.type,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildOptions();
  }

  /// 主要操作按钮
  Widget _buildOptions() {
    final Map<GoodsItemType, Widget> options = {
      GoodsItemType.shelf: _buildOnSale(),
      GoodsItemType.agent: _buildAgent(),
      GoodsItemType.product: _buildProduct()
    };

    return options[type] ?? const SizedBox.shrink();
  }

  /// 自买商品和代理商品售卖中
  Widget _buildOnSale() {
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
  }

  /// 代理商品 未发布 - 待审核
  Widget _buildAgent() {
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
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 0, 16),
      child: Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // if (_goodsManageItemController.totalNum != '')
              //   DSText(
              //     data: '销售量：${_goodsManageItemController.totalNum}',
              //     style: TextStyle(color: DSColors.color_858C96),
              //   )
              // else
              const SizedBox(),
              agentOptions[_goodsManageController.agentGoodsType.toString()] ??
                  Container()
            ],
          )),
    );
  }

  Widget _buildProduct() {
    final Widget productWidget = Row(
      children: [
        DSButton(
          text: "发布自卖",
          type: DSButtonType.primary,
          onPress: () {},
        ),
        const SizedBox(
          width: 8,
        ),
        DSButton(
          text: "代理申请",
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
                  text: '编辑货源',
                  onPress: () => onPress('编辑货源'),
                ),
                DSPopoverAction(
                  icon: Icons.edit,
                  text: '下架货源',
                  onPress: () => onPress('下架货源'),
                ),
                DSPopoverAction(
                  icon: Icons.edit,
                  text: '查看在售',
                  onPress: () => onPress('查看在售'),
                ),
                DSPopoverAction(
                  icon: Icons.edit,
                  text: '删除货源',
                  onPress: () => onPress('删除货源'),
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
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 0, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [const SizedBox(), productWidget],
      ),
    );
  }
}
