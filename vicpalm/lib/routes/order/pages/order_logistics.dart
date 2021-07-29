import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/logistics_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

@GetXRouteGetPage(name: OrderPageKeys.orderLogistics, binding: OrderListBinding)

///订单物流
class OrderLogistics extends StatelessWidget {
  ///初始化控制器
  final _logisticsController = LogisticsController();

  @override
  Widget build(BuildContext context) {
    _logisticsController.getDate();
    return PageWidget(
      titleLabel: '订单物流',
      leadingColor: DSColors.black,
      titleStyle: TextStyle(color: DSColors.black),
      appBarColor: DSColors.white,
      body: SingleChildScrollView(
          child: Column(
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
            height: 80,
            color: DSColors.white,
            child: Row(
              children: [
                const SizedBox(width: 15),
                DSText(
                  data: '已签收',
                  style: TextStyle(fontSize: 20, color: DSColors.blue),
                ),
                const SizedBox(width: 20),
                DSText(
                  data: 'EMS 123456789',
                  style: TextStyle(fontSize: 15, color: DSColors.black),
                ),
                Expanded(child: Container()),
                Container(
                  decoration:
                      BoxDecoration(border: Border.all(color: DSColors.black9)),
                  child: DSText(
                    data: '复制',
                    style: TextStyle(fontSize: 15, color: DSColors.black9),
                  ),
                ),
                const SizedBox(width: 10),
              ],
            ),
          ),
        ],
      )),
    );
  }
}
