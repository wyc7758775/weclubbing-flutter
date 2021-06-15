import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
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
      body: const SingleChildScrollView(
        child: CountDown(),
      ),
    );
  }
}
