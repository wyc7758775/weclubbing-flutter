import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/logistics_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';

///订单物流
@GetXRouteGetPage(name: OrderPageKeys.orderLogistics, binding: OrderListBinding)
class OrderLogistics extends StatelessWidget {
  ///初始化控制器
  final _logisticsController = Get.find<LogisticsController>();

  ///body字体样式
  TextStyle get sty => TextStyle(fontSize: 12, color: DSColors.black9);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: '订单物流',
      body: SingleChildScrollView(
          child: Column(
        children: <Widget>[
          Container(
            margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
            height: 80,
            width: MediaQuery.of(context).size.width - 10,
            color: DSColors.white,
            child: Row(
              children: [
                const SizedBox(width: 15),
                Obx(
                  () => DSText(
                    data: _logisticsController.dataList.msg == 'ok'
                        ? '已签收'
                        : _logisticsController.dataList.status,
                    style: TextStyle(fontSize: 20, color: DSColors.blue),
                  ),
                ),
                const SizedBox(width: 20),
                //Something went wrong with the file upload operation. Please try again later!
                Expanded(
                  child: Obx(
                    () => _logisticsController.dataList.comName == null
                        ? Container()
                        : DSText(
                            data:
                                '${_logisticsController.dataList.comName} ${_logisticsController.dataList.num}',
                            style:
                                TextStyle(fontSize: 15, color: DSColors.black),
                          ),
                  ),
                ),
                Container(
                    decoration: BoxDecoration(
                        border: Border.all(color: DSColors.black9)),
                    padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                    child: DSTouchable(
                      onPress: () {
                        _logisticsController.copy();
                      },
                      child: DSText(
                        data: '复制',
                        style: TextStyle(fontSize: 15, color: DSColors.black9),
                      ),
                    )),
                const SizedBox(width: 10),
              ],
            ),
          ),
          Obx(() => _logisticsController.dataList.comName == null
              ? Container()
              : Container(
                  height: 3000,
                  width: MediaQuery.of(context).size.width,
                  color: DSColors.white,
                  child: ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _logisticsController.dataList.xList.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.fromLTRB(0, 5, 0, 5),
                          height: 40,
                          color: DSColors.white,
                          child: Row(
                            children: [
                              const SizedBox(width: 15),
                              DSText(
                                data:
                                    '${_logisticsController.dataList.xList[index].time!.substring(0, 11)}\n${_logisticsController.dataList.xList[index].time!.substring(11)}',
                                style: sty,
                              ),
                              const SizedBox(width: 15),
                              Column(
                                children: [
                                  const SizedBox(height: 10),
                                  DSIcon(
                                    icon: DSIcons.add,
                                    size: 4,
                                    color: DSColors.black12,
                                  ),
                                  const SizedBox(height: 5),
                                  Container(
                                    width: 1,
                                    height: 20,
                                    color: DSColors.black12,
                                  ),
                                ],
                              ),
                              const SizedBox(width: 5),
                              Flexible(
                                  child: DSText(
                                data: _logisticsController
                                    .dataList.xList[index].description,
                                style: sty,
                              ))
                            ],
                          ),
                        );
                      }),
                )),
        ],
      )),
    );
  }
}
