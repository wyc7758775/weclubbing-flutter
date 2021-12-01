import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/merchant_chart_entity.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

///  环形图

class MerchantChart extends StatefulWidget {
  ///
  const MerchantChart({Key? key, required this.data}) : super(key: key);

  /// 数据
  final MerchantChartEntity data;

  @override
  _MerchantChartState createState() => _MerchantChartState();
}

class _MerchantChartState extends State<MerchantChart> {
  ///
  int touchedIndex = -1;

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

  ///
  void ref() async {
    Future<dynamic>.delayed(const Duration(seconds: 3), () {
      if (touchedIndex >= 3) {
        touchedIndex = 0;
      } else {
        touchedIndex++;
      }
      setState(() {});
      ref();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        SizedBox(
          width: MediaQuery.of(context).size.width - 48,
          child: AspectRatio(
            aspectRatio: 2,
            child: PieChart(
              PieChartData(
                  startDegreeOffset: 270,
                  pieTouchData: PieTouchData(
                      enabled: false,
                      touchCallback: (pieTouchResponse) {
                        setState(() {
                          if (pieTouchResponse.touchedSection == null) {
                            touchedIndex = -1;
                            return;
                          }
                          touchedIndex = pieTouchResponse
                              .touchedSection!.touchedSectionIndex;
                        });
                      }),
                  borderData: FlBorderData(
                    show: false,
                  ),
                  sectionsSpace: 0,
                  centerSpaceRadius: 40,
                  sections: showingSections()),
            ),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const <Widget>[
            Indicator(
              color: Color(0xff0293ee),
              text: 'First',
              isSquare: true,
            ),
            SizedBox(
              height: 4,
            ),
            Indicator(
              color: Color(0xfff8b250),
              text: 'Second',
              isSquare: true,
            ),
            SizedBox(
              height: 4,
            ),
            Indicator(
              color: Color(0xff845bef),
              text: 'Third',
              isSquare: false,
            ),
            SizedBox(
              height: 4,
            ),
            Indicator(
              color: Color(0xff13d38e),
              text: 'Fourth',
              isSquare: true,
            ),
            SizedBox(
              height: 18,
            ),
          ],
        ),
      ],
    );
  }

  ///  数据源
  List<PieChartSectionData> showingSections() {
    return List.generate(4, (i) {
      final isTouched = i == touchedIndex;
      final fontSize = isTouched ? 14.0 : 0.0;
      final radius = isTouched ? 20.0 : 15.0;
      switch (i) {
        case 0:
          return PieChartSectionData(
            color: const Color(0xff0293ee),
            value: 40,
            title: '40%',
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 1:
          return PieChartSectionData(
            color: const Color(0xfff8b250),
            value: 30,
            title: '30%',
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 2:
          return PieChartSectionData(
            color: const Color(0xff845bef),
            value: 15,
            title: '15%',
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 3:
          return PieChartSectionData(
            color: const Color(0xff13d38e),
            value: 15,
            title: '15%',
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        default:
          throw Error();
      }
    });
  }
}

///
class Indicator extends StatelessWidget {
  final Color color;
  final String text;
  final bool isSquare;
  final double size;
  final Color textColor;

  ///  构造
  const Indicator({
    Key? key,
    required this.color,
    required this.text,
    required this.isSquare,
    this.size = 16,
    this.textColor = const Color(0xff505050),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: isSquare ? BoxShape.rectangle : BoxShape.circle,
            color: color,
          ),
        ),
        const SizedBox(
          width: 4,
        ),
        Text(
          text,
          style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
        )
      ],
    );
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
