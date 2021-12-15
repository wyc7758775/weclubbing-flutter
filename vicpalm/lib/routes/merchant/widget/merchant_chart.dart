import 'dart:convert';
import 'dart:math';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/merchant_chart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/merchant_map_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'merchant_map.dart';
import 'merchant_map_view.dart';

///  环形图

class MerchantChart extends StatefulWidget {
  ///
  const MerchantChart({Key? key, required this.merchantInfo}) : super(key: key);

  /// 数据
  final CompanyInfo merchantInfo;

  @override
  _MerchantChartState createState() => _MerchantChartState();
}

class _MerchantChartState extends State<MerchantChart> {
  final controller = Get.find<CompanyController>();

  /// 行业图表数据
  final merchantChartData = MerchantChartEntity().obs;

  /// 自控地图数据
  final merchantMapData = MerchantMapInfo().obs;

  late Point mainPoint;

  late String province;

  @override
  void initState() {
    controller
        .getMerchantChartData(
            merchantCode: widget.merchantInfo.merchant?.code ?? "")
        .then((value) {
      merchantChartData(value);
    });

    controller
        .getMerchantMainStore(
            merchantCode:
                widget.merchantInfo.merchant?.merchantType == "mainStore"
                    ? widget.merchantInfo.merchant?.code ?? ""
                    : widget.merchantInfo.mainStoreCode ?? "")
        .then((value) {
      for (final temp in value) {
        if (temp.code == "chain.amap.geo") {
          dynamic data = json.decode(temp.value ?? "");
          if (data["lnglat"] != null) {
            dynamic latLng = data["lnglat"];
            if (latLng["lng"] != null && latLng["lat"] != null) {
              mainPoint =
                  Point(latLng["lng"] as double, latLng["lat"] as double);
              dynamic provinceData = data["provincedata"];
              province = provinceData["name"].toString();
              controller
                  .getMerchantMapData(
                      merchantCode: widget.merchantInfo.merchant?.code ?? "")
                  // .getMerchantMapData(merchantCode: "664726862303105221")
                  .then((value) {
                merchantMapData(value);
              });
              break;
            }
          }
        }
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (merchantChartData.value.value == null &&
          (merchantMapData.value.xList ?? []).length <= 1) {
        return Container();
      }
      return Container(
        margin: const EdgeInsets.only(left: 12, right: 12, top: 12),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(8)),
            color: DSColors.white),
        child: Column(
          children: [
            if ((merchantMapData.value.xList ?? []).length > 1)
              Container(
                margin: const EdgeInsets.only(top: 12),
                child: RepaintBoundary(
                  child: MerchantMap(
                    province: province,
                    mainPoint: mainPoint,
                    dataList: merchantMapData.value.xList!,
                    width: MediaQuery.of(context).size.width - 48,
                    height: MediaQuery.of(context).size.width - 48 - 30,
                  ),
                ),
              ),
            if (merchantChartData.value.value == null &&
                (merchantMapData.value.xList ?? []).length > 1)
              const SizedBox(height: 12),
            if (merchantChartData.value.value != null)
              Container(
                  margin: const EdgeInsets.only(top: 12, bottom: 12),
                  child: MerchantChartCircular(data: merchantChartData.value))

            /*
          MerchantMapView(
            merchantCode: widget.merchantInfo.merchant?.code ?? "",
            width: MediaQuery.of(context).size.width - 48,
            height: MediaQuery.of(context).size.width - 48 - 30,
          ),

            */
          ],
        ),
      );
    });
  }
}

/// 企业行业数据
class MerchantChartCircular extends StatefulWidget {
  ///
  const MerchantChartCircular({Key? key, required this.data}) : super(key: key);

  /// 数据
  final MerchantChartEntity data;

  @override
  _MerchantChartCircularState createState() => _MerchantChartCircularState();
}

class _MerchantChartCircularState extends State<MerchantChartCircular> {
  List<dynamic> dataList = <dynamic>[];

  @override
  void initState() {
    super.initState();
    final value = widget.data.value ?? "";
    if (value.isNotEmpty) {
      final temp = json.decode(value) as Map;
      dataList = temp["businessScope"] as List;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final cellWidth = constraints.maxWidth / 3;
        return Container(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 50),
                    height: 2,
                    width: 48,
                    color: DSColors.black3,
                  ),
                  Text(
                    "${dataList.length}",
                    style:
                        TextStyle(color: DSColors.color_FFB74D, fontSize: 16),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "大经营范围",
                    style: TextStyle(
                        color: DSColors.black3,
                        fontSize: 14,
                        fontWeight: FontWeight.bold),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 50),
                    height: 2,
                    width: 48,
                    color: DSColors.black3,
                  )
                ],
              ),
              const SizedBox(height: 24),
              Wrap(
                runSpacing: 24,
                children: dataList.asMap().keys.map((index) {
                  final item = dataList[index] as Map;
                  final progress = double.parse(item["value"].toString()) / 100;
                  return SizedBox(
                    width: cellWidth,
                    child: Center(
                      child: Column(
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: cellWidth / 2,
                                height: cellWidth / 2,
                                child: CircularProgressIndicator(
                                  value: progress,
                                  backgroundColor: DSColors.color_F2,
                                  color: DSColors.color_FFB74D,
                                ),
                              ),
                              Text(
                                "${item["value"]}%",
                                style: TextStyle(
                                    color: DSColors.black3, fontSize: 12),
                              )
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: cellWidth / 2 + 10,
                            child: Text(
                              item["name"].toString(),
                              style: TextStyle(
                                  color: DSColors.black3, fontSize: 12),
                              textAlign: TextAlign.center,
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}
