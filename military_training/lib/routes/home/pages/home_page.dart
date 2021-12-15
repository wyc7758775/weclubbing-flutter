import 'package:back_to_desktop/back_to_desktop.dart';
import 'package:military_training/routes/home/bindings/home_binding.dart';
import 'package:military_training/routes/home/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:military_training/routes/home/bindings/home_binding.dart';
export 'package:military_training/routes/home/constants/page_keys.dart';

/// 主页界面
@GetXRouteGetPage(name: HomePageKeys.home, binding: HomeBinding)
class HomePage extends StatefulWidget {
  /// 构造
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

///
class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _handlePop,
      child: Scaffold(
        body: Container(
          color: Colors.red,
          child: Center(
            child: Text("aaa"),
          ),
        ),
      ),
    );
  }

  /// 安卓物理按键返回
  Future<bool> _handlePop() async {
    BackToDesktop.backToDesktop();
    return false;
  }
}
