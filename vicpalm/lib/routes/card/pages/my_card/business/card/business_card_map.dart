import 'dart:math';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/merchant_chart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/merchant_map_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_chart.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_map.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 智控地图
class BusinessCardMap extends StatefulWidget {
  ///
  const BusinessCardMap({Key? key}) : super(key: key);

  @override
  State<BusinessCardMap> createState() => _BusinessCardMapState();
}

class _BusinessCardMapState extends State<BusinessCardMap> {
  /// 控制器
  final controller = Get.put(CompanyController());

  /// 控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  /// 自控地图数据
  final merchantMapData = MerchantMapInfo().obs;

  /// 行业图表数据
  final merchantChartData = MerchantChartEntity().obs;

  @override
  void initState() {
    super.initState();
  }

  /// 初始化数据
  Future<dynamic> getData() async {
    final _resultMapData = await controller.getMerchantMapData(
      merchantCode: _cardDetailController.cardDetails.merchantCode ?? '',
    );
    final _resultChartData = await controller.getMerchantChartData(
      merchantCode: _cardDetailController.cardDetails.merchantCode ?? '',
    );
    merchantMapData(_resultMapData);
    merchantChartData(_resultChartData);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DSLoader(
          request: () async {
            await getData();
            return const DSLoaderEvent.done();
          },
          builder: (BuildContext context) => Container(
            margin: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
            decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.all(Radius.circular(context.wbSize.radius12)),
                color: Colors.white),
            child: Column(
              children: [
                _buildMap(),
                _buildChart(),
              ],
            ),
          ),
        ),
        _buildDivide(),
      ],
    );
  }

  Widget _buildMap() {
    return Obx(
      () {
        if ((merchantMapData.value.xList ?? []).isEmpty) {
          return Container();
        }

        /// ! 不知道为啥这里会有一个数据，但是智控组件给过滤了
        if (merchantMapData.value.xList!.length == 1) {
          return Container();
        }
        return Container(
          padding: EdgeInsets.all(context.wbSize.s12),
          child: MerchantMap(
            province: "",
            dataList: merchantMapData.value.xList!,
            width: MediaQuery.of(context).size.width - 48,
            height: MediaQuery.of(context).size.width - 48 - 30,
            mainPoint: const Point(116.371786, 39.936846),
          ),
        );
      },
    );
  }

  Widget _buildChart() {
    return Obx(() {
      if (merchantChartData.value.value == null) {
        return Container();
      }
      return Container(
        padding: EdgeInsets.only(bottom: context.wbSize.s12),
        child: MerchantChartCircular(data: merchantChartData.value),
      );
    });
  }

  Widget _buildDivide() {
    return Obx(() {
      if ((merchantMapData.value.xList ?? []).isEmpty) {
        return Container();
      }
      if (merchantMapData.value.xList!.length == 1) {
        return Container();
      }

      if (merchantChartData.value.value == null) {
        return Container();
      }
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
      );
    });
  }
}
