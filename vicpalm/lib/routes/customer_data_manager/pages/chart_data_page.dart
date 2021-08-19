import 'dart:ffi';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_chart_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_details_chart_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_clerk_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/shares_partner_details_model_entity.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/widgets.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:flutter/material.dart';

class ChartDataPage extends StatelessWidget {
  final dynamic memberModel;

  ChartDataPage(
      {Key? key, required this.buttonTitle, required this.memberModel})
      : super(key: key);

  final arr1 = <double>[0, 0, 0, 0, 0, 0, 0].obs;
  final arr2 = <double>[0, 0, 0, 0, 0, 0, 0].obs;
  final dateArr1 = <String>["周一", "周二", "周三", "周四", "周五", "周六", "周日"].obs;
  final dateArr2 = <String>["周一", "周二", "周三", "周四", "周五", "周六", "周日"].obs;
  final arr3 = <int>[0, 0, 0, 0, 0, 0, 0].obs;
  final arr4 = <double>[0, 0, 0, 0, 0, 0, 0].obs;
  Map<String, dynamic> dic = Get.parameters;

  static const double barWidth = 22;

  final List<String> buttonTitle;
  final barIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    ///客户数据
    if (memberModel is CustomerChartDataEntity) {
      CustomerChartDataEntity model = memberModel as CustomerChartDataEntity;

      if (model.order != null && model.order!.isNotEmpty) {
        arr1.clear();
        arr2.clear();
        dateArr1.clear();
        for (int i = 0; i < model.order!.length; i++) {
          CustomerChartDataOrder m = model.order![i];
          arr1.add(m.downCount! * 1.0);
          arr2.add(m.payCount! * 1.0);
          dateArr1.add(m.date!.substring(5, 10));
        }
      }

      if (model.firstAndRepeatStatus == true) {
        if (model.attract != null && model.attract!.isNotEmpty) {
          arr3.clear();
          arr4.clear();
          dateArr2.clear();
          for (int i = 0; i < model.attract!.length; i++) {
            CustomerChartDataAttract m = model.attract![i];
            arr3.add(m.firstbuyCount!);
            arr4.add(m.repeatbuyCount! * 1.0);
            dateArr2.add(m.date!.substring(5, 10));
          }
        }
      }
    }

    ///事业合伙人
    if (memberModel is CareerPartnerDetailsModelEntity) {
      CareerPartnerDetailsModelEntity model =
          memberModel as CareerPartnerDetailsModelEntity;
      if (model.addshareList7 != null && model.addshareList7!.isNotEmpty) {
        arr1.clear();
        dateArr1.clear();
        for (int i = 0; i < model.addshareList7!.length; i++) {
          CareerPartnerDetailsModelAddshareList7 m = model.addshareList7![i];
          arr1.add(m.num! * 1.0);
          dateArr1.add(m.data!.substring(5, 10));
        }
      }
      if (model.incomeList != null && model.incomeList!.isNotEmpty) {
        arr2.clear();
        for (int i = 0; i < model.incomeList!.length; i++) {
          CareerPartnerDetailsModelIncomeList m = model.incomeList![i];
          arr2.add(m.income! / 100);
          dateArr2.add(m.dayTime!.substring(5, 10));
        }
      }
    }

    ///共享合伙人
    if (memberModel is SharesPartnerDetailsModelEntity) {
      SharesPartnerDetailsModelEntity model =
          memberModel as SharesPartnerDetailsModelEntity;
      if (model.customerCountList7 != null &&
          model.customerCountList7!.isNotEmpty) {
        arr1.clear();
        dateArr1.clear();
        for (int i = 0; i < model.customerCountList7!.length; i++) {
          SharesPartnerDetailsModelCustomerCountList7 m =
              model.customerCountList7![i];
          arr1.add(m.count! * 1.0);
          dateArr1.add(m.dayTime!.substring(5, 10));
        }
      }
      if (model.incomeList != null && model.incomeList!.isNotEmpty) {
        arr2.clear();
        for (int i = 0; i < model.incomeList!.length; i++) {
          SharesPartnerDetailsModelIncomeList m = model.incomeList![i];
          arr2.add(m.income! / 100);
          dateArr2.add(m.dayTime!.substring(5, 10));
        }
      }
    }

    ///代理商
    if (memberModel is AgentDetailsDataEntity) {
      AgentDetailsDataEntity model = memberModel as AgentDetailsDataEntity;
      if (model.countList7 != null && model.countList7!.isNotEmpty) {
        arr1.clear();
        dateArr1.clear();
        for (int i = 0; i < model.countList7!.length; i++) {
          AgentDetailsDataCountList7 m = model.countList7![i];
          arr1.add(m.count! * 1.0);
          dateArr1.add(m.dayTime!.substring(5, 10));
        }
      }
      if (model.incomelist7 != null && model.incomelist7!.isNotEmpty) {
        arr2.clear();
        dateArr2.clear();
        for (int i = 0; i < model.incomelist7!.length; i++) {
          AgentDetailsDataIncomelist7 m = model.incomelist7![i];
          arr2.add(m.income! / 100);
          dateArr2.add(m.dayTime!.substring(5, 10));
        }
      }
    }

    ///客户详情
    if (memberModel is CustomerDetailsChartEntityEntity) {
      CustomerDetailsChartEntityEntity model =
          memberModel as CustomerDetailsChartEntityEntity;
      if (model.customerPayList != null && model.customerPayList!.isNotEmpty) {
        arr1.clear();
        dateArr1.clear();
        for (int i = 0; i < model.customerPayList!.length; i++) {
          CustomerDetailsChartEntityCustomerPayList m =
              model.customerPayList![i];
          arr1.add(m.amount! / 100);
          dateArr1.add(m.dayTime!.substring(5, 10));
        }
      }
      if (model.shareList != null && model.shareList!.isNotEmpty) {
        arr2.clear();
        dateArr2.clear();
        for (int i = 0; i < model.shareList!.length; i++) {
          CustomerDetailsChartEntityShareList m = model.shareList![i];
          arr2.add(m.share! * 1.0);
          dateArr2.add(m.data!.substring(5, 10));
        }
      }
    }

    print(arr1);
    print(arr2);
    print(arr3);
    print(arr4);
    print(dateArr1);
    print(dateArr2);
    return Container(
      padding: EdgeInsets.only(top: 10),
      child: Column(
        children: [
          Wrap(
            children: layoutItem(context, buttonTitle),
          ),
          Stack(
            children: [
              Positioned(
                child: Container(
                    padding: EdgeInsets.only(left: 10, right: 10, top: 30),
                    width: MediaQuery.of(context).size.width,
                    height: 240,
                    color: Colors.white,
                    child: Obx(() {
                      this.barIndex.value == 0 ? "" : "";
                      return BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.center,
                          barTouchData: BarTouchData(
                              //点击柱状图
                              enabled: true,
                              touchTooltipData: BarTouchTooltipData(
                                  tooltipBgColor: Colors.grey)),
                          titlesData: FlTitlesData(
                            show: true,
                            bottomTitles: SideTitles(
                              showTitles: true,
                              getTextStyles: (value,doubleValue) => const TextStyle(
                                  color: Color(0xff27292B), fontSize: 10),
                              margin: 10,
                              getTitles: (double value) {
                                switch (value.toInt()) {
                                  case 0:
                                    return this.barIndex.value == 0 &&
                                            dateArr1.length > 0
                                        ? dateArr1[0]
                                        : this.barIndex.value == 1 &&
                                                dateArr2.length > 0
                                            ? dateArr2[0]
                                            : "周一";
                                  case 1:
                                    return this.barIndex.value == 0 &&
                                            dateArr1.length > 1
                                        ? dateArr1[1]
                                        : this.barIndex.value == 1 &&
                                                dateArr2.length > 1
                                            ? dateArr2[1]
                                            : '周二';
                                  case 2:
                                    return this.barIndex.value == 0 &&
                                            dateArr1.length > 2
                                        ? dateArr1[2]
                                        : this.barIndex.value == 1 &&
                                                dateArr2.length > 2
                                            ? dateArr2[2]
                                            : '周三';
                                  case 3:
                                    return this.barIndex.value == 0 &&
                                            dateArr1.length > 3
                                        ? dateArr1[3]
                                        : this.barIndex.value == 1 &&
                                                dateArr2.length > 3
                                            ? dateArr2[3]
                                            : '周四';
                                  case 4:
                                    return this.barIndex.value == 0 &&
                                            dateArr1.length > 4
                                        ? dateArr1[4]
                                        : this.barIndex.value == 1 &&
                                                dateArr2.length > 4
                                            ? dateArr2[4]
                                            : '周五';
                                  case 5:
                                    return this.barIndex.value == 0 &&
                                            dateArr1.length > 5
                                        ? dateArr1[5]
                                        : this.barIndex.value == 1 &&
                                                dateArr2.length > 5
                                            ? dateArr2[5]
                                            : '周六';
                                  case 6:
                                    return this.barIndex.value == 0 &&
                                            dateArr1.length > 6
                                        ? dateArr1[6]
                                        : this.barIndex.value == 1 &&
                                                dateArr2.length > 6
                                            ? dateArr2[6]
                                            : '周日';
                                  default:
                                    return '';
                                }
                              },
                            ),
                            leftTitles: SideTitles(
                              showTitles: true,
                              getTextStyles: (value,doublevalue) => const TextStyle(
                                  color: Color(
                                    0xff27292B,
                                  ),
                                  fontSize: 10),
                              margin: 0,
                            ),
                          ),
                          gridData: FlGridData(
                            show: true,
                            checkToShowHorizontalLine: (value) =>
                                value % 10 == 0,
                            getDrawingHorizontalLine: (value) => FlLine(
                              //水平刻度线
                              color: const Color(0xffe7e8ec),
                              strokeWidth: 1,
                            ),
                          ),
                          borderData: FlBorderData(
                            //边框
                            border: Border(
                                bottom: BorderSide(
                                    width: 0.5, color: Color(0xfff1f2f5))),
                            show: true,
                          ),
                          groupsSpace:
                              (memberModel is CustomerChartDataEntity) ? 5 : 15,
                          barGroups: getData(),
                        ),
                      );
                    })),
              ),
              Positioned(
                left: 0,
                child: Obx(() {
                  return Container(
                    padding: EdgeInsets.only(left: 12),
                    width: 100,
                    height: 20,
                    child: DSText(
                        data: this.barIndex.value == 0
                            ? ((memberModel is CustomerDetailsChartEntityEntity)
                                ? " 元"
                                : "人数")
                            : ((memberModel is CustomerDetailsChartEntityEntity)
                                ? "次数"
                                : " 元"),
                        maxLines: 1,
                        style:
                            TextStyle(color: Color(0xffABB1B8), fontSize: 12),
                        textAlign: TextAlign.left),
                  );
                }),
              ),
              this.buttonTitle[0] == "下单/支付"
                  ? Positioned(
                      right: 12,
                      child: Container(
                        padding: EdgeInsets.only(left: 12),
                        width: 150,
                        height: 20,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            DSText(
                                data: "下单客户",
                                maxLines: 1,
                                style: TextStyle(
                                    color: Color(0xffABB1B8), fontSize: 12),
                                textAlign: TextAlign.right),
                            SizedBox(
                              width: 4,
                            ),
                            ClipRRect(
                                borderRadius: BorderRadius.circular(24.0), //弧度
                                child: Container(
                                  width: 12,
                                  height: 4,
                                  color: Color(0xff2E6DFF),
                                )),
                            SizedBox(
                              width: 4,
                            ),
                            DSText(
                                data: "支付客户",
                                maxLines: 1,
                                style: TextStyle(
                                    color: Color(0xffABB1B8), fontSize: 12),
                                textAlign: TextAlign.right),
                            SizedBox(
                              width: 4,
                            ),
                            ClipRRect(
                                borderRadius: BorderRadius.circular(24.0), //弧度
                                child: Container(
                                  width: 12,
                                  height: 4,
                                  color: Color(0xff5ABDFF),
                                )),
                          ],
                        ),
                      ),
                    )
                  : Container(
                      width: 0,
                      height: 0,
                    )
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> layoutItem(BuildContext context, List<String> buttonTitle1) {
    List<Widget> l = [];
    for (int i = 0; i < buttonTitle1.length; i++) {
      var c = GestureDetector(
        onTap: () {
          print(buttonTitle1[i]);
          this.barIndex(i);
        },
        child: Container(
          color: Colors.white,
          height: this.buttonTitle[i] == "首次/复购"
              ? (i == 1 && memberModel == null) ||
                      (i == 1 &&
                          memberModel != null &&
                          (memberModel is CustomerChartDataEntity) &&
                          (memberModel as CustomerChartDataEntity)
                                  .firstAndRepeatStatus !=
                              null &&
                          (memberModel as CustomerChartDataEntity)
                                  .firstAndRepeatStatus as bool ==
                              true)
                  ? 50
                  : 0
              : 50,
          width: (MediaQuery.of(context).size.width - 24) / 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(() {
                return Container(
                  alignment: Alignment.center,
                  height: 15,
                  child: DSText(
                      data: buttonTitle1[i],
                      maxLines: 1,
                      style: TextStyle(
                          color: this.barIndex.value == i
                              ? Color(0xff2E6DFF)
                              : Color(0xff27292B),
                          fontSize: 12),
                      textAlign: TextAlign.left),
                );
              }),
              SizedBox(
                height: 7,
              ),
              Obx(() {
                return Container(
                    width: 30,
                    height: 3,
                    decoration: BoxDecoration(
                      color: this.barIndex.value == i
                          ? Color(0xff2E6DFF)
                          : Color(0xffffffff), // 底色
                      borderRadius: BorderRadius.circular(1.5), // 圆角也可控件一边圆角大小
                    ));
              })
            ],
          ),
        ),
      );
      l.add(c);
    }
    return l;
  }

  List<BarChartGroupData> getData() {
    List<BarChartGroupData> barList = [];
    for (int i = 0; i < arr1.length; i++) {
      var bar = BarChartGroupData(
        x: i,
        barsSpace: 5,
        barRods: (memberModel is CustomerChartDataEntity &&
                this.barIndex.value == 0)
            ? [
                BarChartRodData(
                    width: 15,
                    y: arr1[i] * 1.0,
                    rodStackItems: [
                      BarChartRodStackItem(0, arr1[i] * 1.0, Color(0xff2E6DFF))
                      // BarChartRodStackItem(2000000000, 12000000000, normal),
                      // BarChartRodStackItem(12000000000, 17000000000, light),
                    ],
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(2),
                        topRight: Radius.circular(2))),
                BarChartRodData(
                    width: 15,
                    y: arr2[i],
                    rodStackItems: [
                      // BarChartRodStackItem(0, 13000000000, dark),
                      // BarChartRodStackItem(13000000000, 14000000000, normal),
                      BarChartRodStackItem(0, arr2[i], Color(0xff5ABDFF)),
                    ],
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(2),
                        topRight: Radius.circular(2)))
              ]
            : (memberModel is CustomerChartDataEntity &&
                    this.barIndex.value == 1)
                ? [
                    BarChartRodData(
                        width: 15,
                        y: arr3[i] * 1.0,
                        rodStackItems: [
                          BarChartRodStackItem(
                              0, arr3[i] * 1.0, Color(0xff2E6DFF))
                          // BarChartRodStackItem(2000000000, 12000000000, normal),
                          // BarChartRodStackItem(12000000000, 17000000000, light),
                        ],
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(2),
                            topRight: Radius.circular(2))),
                    BarChartRodData(
                        width: 15,
                        y: arr4[i],
                        rodStackItems: [
                          // BarChartRodStackItem(0, 13000000000, dark),
                          // BarChartRodStackItem(13000000000, 14000000000, normal),
                          BarChartRodStackItem(0, arr4[i], Color(0xff5ABDFF)),
                        ],
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(2),
                            topRight: Radius.circular(2)))
                  ]
                : [
                    if (this.barIndex.value == 0)
                      BarChartRodData(
                          width: 15,
                          y: arr1[i] * 1.0,
                          rodStackItems: [
                            BarChartRodStackItem(
                                0, arr1[i] * 1.0, Color(0xff2E6DFF))
                            // BarChartRodStackItem(2000000000, 12000000000, normal),
                            // BarChartRodStackItem(12000000000, 17000000000, light),
                          ],
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(2),
                              topRight: Radius.circular(2)))
                    else
                      BarChartRodData(
                          width: 0,
                          y: 0,
                          rodStackItems: [
                            // BarChartRodStackItem(0, 13000000000, dark),
                            // BarChartRodStackItem(13000000000, 14000000000, normal),
                            BarChartRodStackItem(0, 0, Color(0xffffffff)),
                          ],
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(2),
                              topRight: Radius.circular(2))),
                    if (this.barIndex.value == 1)
                      BarChartRodData(
                          width: 15,
                          y: arr2[i],
                          rodStackItems: [
                            // BarChartRodStackItem(0, 13000000000, dark),
                            // BarChartRodStackItem(13000000000, 14000000000, normal),
                            BarChartRodStackItem(0, arr2[i], Color(0xff5ABDFF)),
                          ],
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(2),
                              topRight: Radius.circular(2)))
                    else
                      BarChartRodData(
                          width: 0,
                          y: 0,
                          rodStackItems: [
                            // BarChartRodStackItem(0, 13000000000, dark),
                            // BarChartRodStackItem(13000000000, 14000000000, normal),
                            BarChartRodStackItem(0, 0, Color(0xffffffff)),
                          ],
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(2),
                              topRight: Radius.circular(2))),
                  ],
      );
      barList.add(bar);
    }
    return barList;
  }
}
