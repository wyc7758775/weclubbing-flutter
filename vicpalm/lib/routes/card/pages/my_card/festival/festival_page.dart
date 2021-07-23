import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/7/23 11:01
/// 说明: 贺卡名片
@GetXRouteGetPage(name: CardPageKeys.festival)
class FestivalPage extends StatefulWidget {
  const FestivalPage({Key? key}) : super(key: key);

  @override
  _FestivalPageState createState() => _FestivalPageState();
}

class _FestivalPageState extends State<FestivalPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "智能名片",
        ),
        actions: [
          Icon(Icons.menu),
          Text("编辑/删除"),
        ],
      ),
      body: Container(
        child: Text("第一"),
      ),
    );
  }
}
