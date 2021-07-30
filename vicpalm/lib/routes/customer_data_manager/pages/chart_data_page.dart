import 'dart:ffi';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/widgets.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:flutter/material.dart';

class ChartDataPage extends StatelessWidget {
  ChartDataPage({Key? key,required this.buttonTitle}) : super(key: key);
  final Color dark = const Color(0xff3b8c75);
  final Color normal = const Color(0xff64caad);
  final Color light = const Color(0xff73e8c9);

  List<double> arr1 = [125.0,333,566,56,854,66,956];
  List<double> arr2 = [666.0,332,774,56,566,66,77];


  Map<String, dynamic> dic = Get.parameters;
  static const double barWidth = 22;

  final List<String> buttonTitle;
  final barIndex = 0.obs;
  @override
  Widget build(BuildContext context) {
    // // 第一条线
    // List<FlSpot> spots1 = [
    //   FlSpot(1, 1),
    //   FlSpot(3, 1.5),
    //   FlSpot(5, 1.4),
    //   FlSpot(7, 3.4),
    //   FlSpot(9, 2),
    //   FlSpot(11, 2.2),
    //   FlSpot(13, 1.8),
    // ];
    // // 第二条线
    // List<FlSpot> spots2 = [
    //   FlSpot(2, 1),
    //   FlSpot(4, 1.5),
    //   FlSpot(6, 1.4),
    //   FlSpot(8, 3),
    //   FlSpot(10, 1.6),
    //   FlSpot(12, 2.2),
    // ];

    return Container(
      padding: EdgeInsets.only(top: 10),
      child: Column(
        children: [
          Wrap(
            children: layoutItem(context, buttonTitle),
          ),
          Container(
            padding: EdgeInsets.only(left: 10,right: 10,top: 30),
width: MediaQuery.of(context).size.width,
            height: 240,
            color: Colors.white,
child:
Obx((){
  this.barIndex.value==0?"":"";
  return BarChart(

  BarChartData(

    alignment: BarChartAlignment.center,
    barTouchData: BarTouchData(//点击柱状图
        enabled: true,
        touchTooltipData: BarTouchTooltipData(tooltipBgColor: Colors.grey)
    ),
    titlesData: FlTitlesData(
      show: true,
      bottomTitles: SideTitles(
        showTitles: true,
        getTextStyles: (value) => const TextStyle(color: Color(0xff27292B), fontSize: 10),
        margin: 10,
        getTitles: (double value) {
          switch (value.toInt()) {
            case 0:
              return '周一';
            case 1:
              return '周二';
            case 2:
              return '周三';
            case 3:
              return '周四';
            case 4:
              return '周五';
            case 5:
              return '周六';
            case 6:
              return '周日';
            default:
              return '';
          }
        },
      ),
      leftTitles: SideTitles(
        showTitles: true,
        getTextStyles: (value) => const TextStyle(
            color: Color(
              0xff27292B,
            ),
            fontSize: 10),
        margin: 0,
      ),
    ),
    gridData: FlGridData(
      show: true,
      checkToShowHorizontalLine: (value) => value % 10 == 0,
      getDrawingHorizontalLine: (value) => FlLine(//水平刻度线
        color: const Color(0xffe7e8ec),
        strokeWidth: 0,
      ),
    ),
    borderData: FlBorderData(//边框
      border: Border(bottom:BorderSide(width: 0.5,color: Color(0xfff1f2f5))),
      show: true,
    ),



    groupsSpace: 5,
    barGroups: getData(),
  ),
);})
            // BarChart(
            //
            //   BarChartData(
            //
            //     alignment: BarChartAlignment.center,
            //     barTouchData: BarTouchData(//点击柱状图
            //       enabled: true,
            //       touchTooltipData: BarTouchTooltipData(tooltipBgColor: Colors.grey)
            //     ),
            //     titlesData: FlTitlesData(
            //       show: true,
            //       bottomTitles: SideTitles(
            //         showTitles: true,
            //         getTextStyles: (value) => const TextStyle(color: Color(0xff27292B), fontSize: 10),
            //         margin: 10,
            //         getTitles: (double value) {
            //           switch (value.toInt()) {
            //             case 0:
            //               return '周一';
            //             case 1:
            //               return '周二';
            //             case 2:
            //               return '周三';
            //             case 3:
            //               return '周四';
            //             case 4:
            //               return '周五';
            //             case 5:
            //               return '周六';
            //             case 6:
            //               return '周日';
            //             default:
            //               return '';
            //           }
            //         },
            //       ),
            //       leftTitles: SideTitles(
            //         showTitles: true,
            //         getTextStyles: (value) => const TextStyle(
            //             color: Color(
            //               0xff27292B,
            //             ),
            //             fontSize: 10),
            //         margin: 0,
            //       ),
            //     ),
            //     gridData: FlGridData(
            //       show: true,
            //       checkToShowHorizontalLine: (value) => value % 10 == 0,
            //       getDrawingHorizontalLine: (value) => FlLine(//水平刻度线
            //         color: const Color(0xffe7e8ec),
            //         strokeWidth: 0,
            //       ),
            //     ),
            //     borderData: FlBorderData(//边框
            //       border: Border(bottom:BorderSide(width: 0.5,color: Color(0xfff1f2f5))),
            //       show: true,
            //     ),
            //
            //
            //
            //     groupsSpace: 15,
            //     barGroups: getData(),
            //   ),
            // ),

          )
        ],
      ),
    );


  }

List<Widget> layoutItem(BuildContext context,List<String> buttonTitle1){
    List<Widget> l = [];
    for (int i = 0; i < buttonTitle1.length; i++){
      var c = GestureDetector(
        onTap: (){
          print(buttonTitle1[i]);
          this.barIndex(i);
          },
        child: Container(
          color: Colors.white,
          height: 50,
          width: (MediaQuery.of(context).size.width-24)/2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx((){return Container(

                alignment: Alignment.center,
                height: 15,
                child: DSText(
                    data: buttonTitle1[i],
                    maxLines: 1,
                    style: TextStyle(color: this.barIndex.value==i?Color(0xff2E6DFF):Color(0xff27292B), fontSize: 12),
                    textAlign: TextAlign.left),
              );}),
              SizedBox(height: 7,),
              Obx((){return Container(width: 30,height: 3,decoration: BoxDecoration(
                color: this.barIndex.value==i?Color(0xff2E6DFF):Color(0xffffffff), // 底色
                borderRadius: BorderRadius.circular(1.5), // 圆角也可控件一边圆角大小
              ));})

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
    for (int i = 0 ; i < arr1.length; i++){
      var bar = BarChartGroupData(
        x: i,
        barsSpace: 5,
        barRods: [
          // if (this.barIndex.value==0)
            BarChartRodData(
              width: 15,
              y: arr1[i],
              rodStackItems: [
                BarChartRodStackItem(0, arr1[i], Color(0xff2E6DFF))
                // BarChartRodStackItem(2000000000, 12000000000, normal),
                // BarChartRodStackItem(12000000000, 17000000000, light),
              ],
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(2),topRight: Radius.circular(2))) ,
          // else BarChartRodData(width: 0,
          //     y: 0,
          //     rodStackItems: [
          //       // BarChartRodStackItem(0, 13000000000, dark),
          //       // BarChartRodStackItem(13000000000, 14000000000, normal),
          //       BarChartRodStackItem(0, 0, Color(0xffffffff)),
          //     ],
          //     borderRadius: const BorderRadius.only(topLeft: Radius.circular(2),topRight: Radius.circular(2))),
          //
          // if (this.barIndex.value==1)
            BarChartRodData(
              width: 15,
              y: arr2[i],
              rodStackItems: [
                // BarChartRodStackItem(0, 13000000000, dark),
                // BarChartRodStackItem(13000000000, 14000000000, normal),
                BarChartRodStackItem(0, arr2[i], Color(0xff5ABDFF)),
              ],
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(2),topRight: Radius.circular(2)))
          // else BarChartRodData(width: 0,
          //     y: 0,
          //     rodStackItems: [
          //       // BarChartRodStackItem(0, 13000000000, dark),
          //       // BarChartRodStackItem(13000000000, 14000000000, normal),
          //       BarChartRodStackItem(0, 0, Color(0xffffffff)),
          //     ],
          //     borderRadius: const BorderRadius.only(topLeft: Radius.circular(2),topRight: Radius.circular(2))),

        ],
      );
      barList.add(bar);
    }
    return barList;

  }

}
