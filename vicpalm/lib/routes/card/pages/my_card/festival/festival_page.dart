import 'dart:math';

import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/7/23 11:01
/// 说明: 贺卡名片
@GetXRouteGetPage(name: CardPageKeys.festival)
class FestivalPage extends StatefulWidget {
  /// 构造函数
  const FestivalPage({Key? key}) : super(key: key);

  @override
  _FestivalPageState createState() => _FestivalPageState();
}

class _FestivalPageState extends State<FestivalPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  late Animation<double> _animation;

  late Animation<double> _animation1;

  @override
  void initState() {
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..addListener(() {
        setState(() {});
      });

    _animation = Tween(begin: 0.0, end: pi / 2).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5),
      ),
    );

    _animation1 = Tween(begin: -pi / 2, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.5, 1.0),
      ),
    );

    super.initState();
  }

  bool isBack = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "智能名片",
          style: TextStyle(
            fontSize: 16,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {},
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.only(
                right: 16,
              ),
              child: const Text("编辑/删除"),
            ),
          ),
        ],
      ),
      body: InkWell(
        onTap: () {
          _animationController.stop();
          if (isBack) {
            _animationController.reverse();
          } else {
            _animationController.forward();
          }
          isBack = !isBack;
        },
        child: Container(
          alignment: Alignment.center,
          child: Column(
            children: [
              Stack(
                children: [
                  Transform(
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.003)
                      ..rotateY(_animation1.value),
                    alignment: FractionalOffset.center,
                    child: Container(
                      width: MediaQuery.of(context).size.width - 64,
                      height: MediaQuery.of(context).size.width - 64,
                      color: Colors.red,
                    ),
                  ),
                  Transform(
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.003)
                      ..rotateY(_animation.value),
                    alignment: FractionalOffset.center,
                    child: Container(
                      width: MediaQuery.of(context).size.width - 64,
                      height: MediaQuery.of(context).size.width - 64,
                      color: Colors.green,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
