import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_images_preview.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_detail_after_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 订单详情 - 售后模块
class OrderDetailAfter extends StatelessWidget {
  ///
  OrderDetailAfter(
      {Key? key, required this.orderDetailEntity, required this.orderBelongTo})
      : super(key: key);

  ///
  final OrderInfoEntity orderDetailEntity;

  ///
  final OrderBelongToType orderBelongTo;

  /// 订单详情 售后控制器
  final _orderDetailAfter = Get.find<OrderDetailAfterController>();

  /// 是否显示该模块
  bool isShowExpress() {
    return _orderDetailAfter.isShowAfterSale();
  }

  @override
  Widget build(BuildContext context) {
    if (!isShowExpress()) {
      return const SizedBox();
    }

    return Container(
      margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        color: Colors.white,
      ),
      child: Column(
        children: [
          titleView(),
          const DSDivider(),
          afterInfoView(),
          _buildImageList(context)
        ],
      ),
    );
  }

  /// 售后标题
  Widget titleView() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Obx(() => _orderDetailAfter.title == '退货退款'
                  ? DSImage.asset(
                      'assets/images/order/backGood.png',
                      height: 20,
                      fit: BoxFit.cover,
                    )
                  : DSImage.asset(
                      'assets/images/order/backMoney.png',
                      height: 20,
                      fit: BoxFit.cover,
                    )),
              const SizedBox(width: 8),
              Obx(() => Text(
                    _orderDetailAfter.title,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold),
                  )),
            ],
          ),
          Obx(() => Text(_orderDetailAfter.afterStatusText))
        ],
      ),
    );
  }

  /// 售后模块
  Widget afterInfoView() {
    return Obx(() => Column(
          children: [
            DSCell(
              title: '退款金额',
              valueWidget: valueText(
                  '¥${Util.getPriceInFen2yuan(_orderDetailAfter.finalPrice.toString())}'),
              // value:
              //     '¥${Util.getPriceInFen2yuan(_orderDetailAfter.finalPrice.toString())}',
            ),
            if (_orderDetailAfter.damagePrice != 0)
              DSCell(
                  title: '违约金',
                  valueWidget: valueText(
                      '¥${Util.getPriceInFen2yuan(_orderDetailAfter.damagePrice.toString())}')),
            DSCell(
                title: '申请时间',
                valueWidget: valueText(_orderDetailAfter.createTime)),
            DSCell(
                title: _orderDetailAfter.reasonTitle,
                valueWidget: valueText(_orderDetailAfter.reason)),
            DSCell(
              title: '退款说明',
              labelWidget:
                  valueText(_orderDetailAfter.describe, TextAlign.left),
            ),
          ],
        ));
  }

  Widget _buildImageList(BuildContext context) {
    List<Widget> imagesWidget = [];
    for (int i = 0; i < _orderDetailAfter.images.length; i++) {
      imagesWidget.add(
        DSTouchable(
            onPress: () {
              showMaterialModalBottomSheet<void>(
                  backgroundColor: Colors.transparent,
                  enableDrag: false,
                  context: context,
                  builder: (_) => SimplePhotoViewDemo(
                        props: SimplePhotoViewDemoProps(
                            images: _orderDetailAfter.images, index: i),
                      ));
            },
            child: DSImage.network(
              _orderDetailAfter.images[i],
              width: 56,
              height: 56,
              fit: BoxFit.fill,
            )),
      );
    }
    if (imagesWidget.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      children: [
        const DSCell(
          title: '退款凭证',
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          width: MediaQuery.of(context).size.width,
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: imagesWidget,
          ),
        )
      ],
    );
  }

  ///
  Widget valueText(String value, [TextAlign dog = TextAlign.right]) {
    return Text(
      value,
      textAlign: dog,
      style: TextStyle(color: DSColors.black6),
    );
  }
}
