import 'dart:async';

import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 倒计时
class CountDown extends StatefulWidget {
  /// 构造函数
  CountDown({
    this.time,
    this.startTime,
    this.endTime,
    this.format = "HH:mm:ss",
    this.autoStart = true,
    this.onFinish,
    this.onChange,
    Key? key,
  }) : super(key: key) {
    startTime ??= DateTime.now();
    endTime ??= startTime!.add(
      const Duration(
        hours: 1,
      ),
    );
  }

  /// 倒计时时长
  Duration? time;

  /// 开始时间
  DateTime? startTime;

  /// 结束时间
  DateTime? endTime;

  /// 格式化模板
  /// 默认模板: HH:mm:ss
  final String? format;

  /// 是否自动开始倒计时
  final bool? autoStart;

  /// 倒计时结束时触发
  Function()? onFinish;

  /// 倒计时变化时触发
  Function()? onChange;

  @override
  _CountDownState createState() => _CountDownState();
}

class _CountDownState extends State<CountDown> {
  late Timer _timer;

  String full = 'dd日HH时mm分ss秒';

  ///
  int currentTimer = 0;

  ///
  DateTime? startTime;

  ///
  DateTime? endTime;

  /// 处理开始事件
  void handleStart() {
    startCountDown();
  }

  /// 处理暂停事件
  void handleStop() {
    _timer.cancel();
  }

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
          handleStop();
          widget.onFinish!();
        }

        setState(() {});
      },
    );
  }

  ///
  @override
  void dispose() {
    handleStop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (endTime != widget.endTime || startTime != widget.startTime) {
      endTime = widget.endTime;
      startTime = widget.startTime;
      currentTimer =
          widget.time?.inSeconds ?? endTime!.difference(startTime!).inSeconds;
    }

    Duration duration = Duration(seconds: currentTimer);

    print(currentTimer);

    List<String> temp = [
      duration.inDays.toString(),
      (duration.inHours % 24).toString(),
      (duration.inMinutes % 60).toString(),
      (duration.inSeconds % 60).toString()
    ];

    List<String> tag = [];

    for (String str in temp) {
      var array = str.split("");
      if (array.length == 1) {
        tag.add("0");
        tag.add(array[0]);
      } else {
        tag.add(array[0]);
        tag.add(array[1]);
      }
    }

    List<Widget> list = tag.asMap().keys.map((index) {
      return Container(
        margin: EdgeInsets.only(right: 5),
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(5)),
          color: Colors.black,
        ),
        child: Center(
          child: DSText(
            data: tag[index].toString(),
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }).toList();

    return Container(
      child: Text(
        formatSeconds(currentTimer, format: widget.format),
      ),
      // child: Row(
      //   children: list,
      // ),
    );
  }

  /// 将秒数转化成时分秒
  String formatSeconds(int value, {String? format}) {
    /// 格式化模板
    format = format ?? full;

    var secondTime = value; // 秒
    var minuteTime = 0; // 分
    var hourTime = 0; // 小时
    var dayTime = 0; // 天
    if (format.indexOf("m").toString() != "-1" && secondTime > 60) {
      //如果秒数大于60，将秒数转换成整数
      //获取分钟，除以60取整数，得到整数分钟
      minuteTime = secondTime ~/ 60;
      //获取秒数，秒数取佘，得到整数秒数
      secondTime = (secondTime % 60).toInt();
      //如果分钟大于60，将分钟转换成小时
      if (format.indexOf("H").toString() != "-1" && minuteTime > 60) {
        //获取小时，获取分钟除以60，得到整数小时
        hourTime = minuteTime ~/ 60;
        //获取小时后取佘的分，获取分钟除以60取佘的分
        minuteTime = (minuteTime % 60).toInt();

        // 如果小时大于24,装小时转换成天
        if (format.indexOf("d").toString() != "-1" && hourTime > 24) {
          // 获取天数
          dayTime = hourTime ~/ 24;

          hourTime = (hourTime % 24).toInt();
        }
      }
    }

    format = _comFormat(dayTime, format, 'd', 'dd');
    format = _comFormat(hourTime, format, 'H', 'HH');
    format = _comFormat(minuteTime, format, 'm', 'mm');
    format = _comFormat(secondTime, format, 's', 'ss');

    return format;
  }

  /// com format.
  String _comFormat(int value, String format, String single, String full) {
    if (format.contains(single)) {
      if (format.contains(full)) {
        format = format.replaceAll(
          full,
          value < 10 ? '0$value' : value.toString(),
        );
      } else {
        format = format.replaceAll(
          single,
          value.toString(),
        );
      }
    }

    return format;
  }
}
