import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_images.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_detail_after_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/widges/module_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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

    return ModuleBox(
      isShowPadding: false,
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
    final BuildContext context = Get.context!;
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: context.wbSize.s12, vertical: context.wbSize.s12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Obx(() => _orderDetailAfter.title == '退货退款'
                  ? DSImage.asset(
                      'assets/images/order/backGood.png',
                      height: context.wbSize.iconSize20,
                      fit: BoxFit.cover,
                    )
                  : DSImage.asset(
                      'assets/images/order/backMoney.png',
                      height: context.wbSize.iconSize20,
                      fit: BoxFit.cover,
                    )),
              SizedBox(width: context.wbSize.s8),
              Obx(() => Text(
                    _orderDetailAfter.title,
                    style: context.t16.fw500.color_27292b(context),
                  )),
            ],
          ),
          Obx(() => Text(_orderDetailAfter.afterStatusText,
              style: context.t14.fw500.color_primary(context)))
        ],
      ),
    );
  }

  /// 售后模块
  Widget afterInfoView() {
    final BuildContext context = Get.context!;
    final TextStyle titleFont = context.t14.fw500.color_27292b(context);
    return Obx(() => DSCellTheme.merge(
        data: DSCellThemeData(
          cellBorderColor: context.color_f1f2f5,
        ),
        child: Column(
          children: [
            DSCell(
              title: '退款金额',
              titleTextStyle: titleFont,
              valueWidget: valueText(
                  '¥${Util.getPriceInFen2yuan(_orderDetailAfter.finalPrice.toString())}'),
            ),
            if (_orderDetailAfter.damagePrice != 0)
              DSCell(
                  title: '违约金',
                  titleTextStyle: titleFont,
                  valueWidget: valueText(
                      '¥${Util.getPriceInFen2yuan(_orderDetailAfter.damagePrice.toString())}')),
            DSCell(
                title: '申请时间',
                titleTextStyle: titleFont,
                valueWidget: valueText(_orderDetailAfter.createTime)),
            DSCell(
                title: _orderDetailAfter.reasonTitle,
                titleTextStyle: titleFont,
                valueWidget: valueText(_orderDetailAfter.reason)),
            DSCell(
              title: '退款说明',
              titleTextStyle: titleFont,
              labelWidget:
                  valueText(_orderDetailAfter.describe, TextAlign.left),
            ),
          ],
        )));
  }

  Widget _buildImageList(BuildContext context) {
    final BuildContext context = Get.context!;
    final TextStyle titleFont = context.t14.fw500.color_27292b(context);
    List<Widget> imagesWidget = [];
    for (int i = 0; i < _orderDetailAfter.images.length; i++) {
      imagesWidget.add(
        DSTouchable(
            onPress: () {
              showMaterialModalBottomSheet<void>(
                  backgroundColor: Colors.transparent,
                  enableDrag: false,
                  context: context,
                  builder: (_) => SimpleImages(
                        props: SimpleImagesProps(
                            images: _orderDetailAfter.images, index: i),
                      ));
            },
            child: DSImage.network(
              _orderDetailAfter.images[i],
              width: 60,
              height: 60,
              fit: BoxFit.fill,
              shape: BoxShape.rectangle,
              borderRadius:
                  BorderRadius.all(Radius.circular(context.wbSize.s12)),
            )),
      );
    }
    if (imagesWidget.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      children: [
        DSCell(
          title: '退款凭证',
          titleTextStyle: titleFont,
          border: false,
        ),
        Container(
          padding: EdgeInsets.fromLTRB(
              context.wbSize.s12, 0, 16, context.wbSize.s12),
          width: MediaQuery.of(context).size.width,
          child: Wrap(
            spacing: context.wbSize.s8,
            runSpacing: context.wbSize.s8,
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
