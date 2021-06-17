import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/count_down/count_down.dart';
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
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CountDown 倒计时'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CountDown(
              // time: const Duration(
              //   days: 1,
              //   seconds: 3,
              // ),
              startTime: DateTime.now(),
              endTime: DateTime(
                2021,
                6,
                17,
                20,
                10,
              ),
              fontSize: 15,
              format: "dd:HH:mm:ss",
              autoStart: false,
              // format: "dd天HH时mm分ss秒",
              onFinish: () {
                print('print 14:31: 时间到啦');
              },
            ),
          ],
        ),
      ),
    );
  }
}
