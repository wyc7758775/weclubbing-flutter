import 'dart:async';

import 'package:flutter/material.dart';

/// 倒计时
class CountDown extends StatefulWidget {
  /// 构造函数
  const CountDown({Key? key}) : super(key: key);

  @override
  _CountDownState createState() => _CountDownState();
}

class _CountDownState extends State<CountDown> {
  late Timer _timer;

  ///
  int currentTimer = 63;

  ///
  @override
  void initState() {
    super.initState();
    startCountDown();
  }

  /// 启动倒计时
  void startCountDown() {
    _timer = Timer.periodic(
      const Duration(milliseconds: 1000),
      (timer) {
        currentTimer--;
        if (currentTimer == 0) {
          _timer.cancel();
        }

        setState(() {});
      },
    );
  }

  ///
  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 100,
      child: Text(
        formatSeconds(currentTimer),
      ),
    );
  }

  /// 将秒数转化成时分秒
  String formatSeconds(int value) {
    var secondTime = value; // 秒
    var minuteTime = 0; // 分
    var hourTime = 0; // 小时
    if (secondTime > 60) {
      //如果秒数大于60，将秒数转换成整数
      //获取分钟，除以60取整数，得到整数分钟
      minuteTime = secondTime ~/ 60;
      //获取秒数，秒数取佘，得到整数秒数
      secondTime = (secondTime % 60).toInt();
      //如果分钟大于60，将分钟转换成小时
      if (minuteTime > 60) {
        //获取小时，获取分钟除以60，得到整数小时
        hourTime = minuteTime ~/ 60;
        //获取小时后取佘的分，获取分钟除以60取佘的分
        minuteTime = (minuteTime % 60).toInt();
      }
    }
    var result = "";

    if (secondTime < 10) {
      result = "0${secondTime.toInt()}秒";
    } else {
      result = "${secondTime.toInt()}秒";
    }

    if (minuteTime == 0) {
      result = "00分$result";
    } else if (minuteTime < 10) {
      result = "${"0${minuteTime.toInt()}分"}$result";
    } else {
      result = "${"${minuteTime.toInt()}分"}$result";
    }

    if (hourTime == 0) {
      result = "00时$result";
    } else if (hourTime < 10) {
      result = "${"0${hourTime.toInt()}时"}$result";
    } else {
      result = "${"${hourTime.toInt()}时"}$result";
    }

    return result;
  }
}
