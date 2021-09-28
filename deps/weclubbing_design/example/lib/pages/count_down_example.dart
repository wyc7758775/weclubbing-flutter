import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

// import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design_example/constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetCountDownExample)
class CountDownExample extends StatefulWidget {
  @override
  _CountDownExampleState createState() => _CountDownExampleState();
}

///
class _CountDownExampleState extends State<CountDownExample> {
  // GlobalKey<DSCountDownState> globalKey = GlobalKey();

  @override
  void dispose() {
    super.dispose();
  }

  Widget listView({String? text}) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.symmetric(
        vertical: 5,
      ),
      margin: const EdgeInsets.symmetric(
        vertical: 5,
      ),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(),
        ),
      ),
      child: Text(
        text ?? '',
        style: const TextStyle(
            // color: Colors.white,
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CountDown 倒计时'),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            listView(text: '默认样式'),
            // DSCountDown(),
            // listView(text: '设置time'),
            // DSCountDown(
            //   time: const Duration(
            //     days: 2,
            //     seconds: 3,
            //   ),
            // ),
            // listView(text: '设置开始和结束时间'),
            // DSCountDown(
            //   // time: const Duration(
            //   //   days: 2,
            //   //   seconds: 3,
            //   // ),
            //   startTime: DateTime.now(),
            //   endTime: DateTime(
            //     2022,
            //   ),
            //   // fontSize: 13,
            //   format: "dd:HH:mm:ss",
            //   // autoStart: false,
            //   // format: "dd天HH时mm分ss秒",
            //   // isDarkColor: false,
            // ),
            // listView(text: '设置浅色模式'),
            // DSCountDown(
            //   // time: const Duration(
            //   //   days: 2,
            //   //   seconds: 3,
            //   // ),
            //   startTime: DateTime.now(),
            //   endTime: DateTime(
            //     2022,
            //   ),
            //   // fontSize: 13,
            //   format: "dd:HH:mm:ss",
            //   // autoStart: false,
            //   // format: "dd天HH时mm分ss秒",
            //   isDarkColor: false,
            // ),
            // listView(text: '设置格式'),
            // DSCountDown(
            //   // time: const Duration(
            //   //   days: 2,
            //   //   seconds: 3,
            //   // ),
            //   startTime: DateTime.now(),
            //   endTime: DateTime(
            //     2022,
            //   ),
            //   // fontSize: 13,
            //   // autoStart: false,
            //   format: "dd天HH时mm分ss秒",
            //   isDarkColor: false,
            // ),
            // listView(text: '设置字号'),
            // Row(
            //   children: [
            //     const Text(
            //       "倒计时",
            //       style: TextStyle(
            //           // fontSize: 11,
            //           ),
            //     ),
            //     DSCountDown(
            //       // time: const Duration(
            //       //   days: 2,
            //       //   seconds: 3,
            //       // ),
            //       startTime: DateTime.now(),
            //       endTime: DateTime(
            //         2022,
            //       ),
            //       // fontSize: 11,
            //       // autoStart: false,
            //       format: "dd天HH时mm分ss秒",
            //       // format: "dd:HH:mm:ss",
            //       isDarkColor: false,
            //     ),
            //     const Text(
            //       "活动结束",
            //       style: TextStyle(
            //           // fontSize: 11,
            //           ),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
