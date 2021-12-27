import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetCountDownExample)
class CountDownExample extends StatefulWidget {
  @override
  _CountDownExampleState createState() => _CountDownExampleState();
}

///
class _CountDownExampleState extends State<CountDownExample> {
  // GlobalKey<DSCountdownState> globalKey = GlobalKey();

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
            DSCountdown(duration: const Duration(minutes: 1)),
          ],
        ),
      ),
    );
  }
}
