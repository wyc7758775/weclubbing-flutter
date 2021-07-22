import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/operating_point_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

/// create by 韦斌 on 2021/7/21 14:33
/// 说明: 经营点
@GetXRouteGetPage(
    name: CardPageKeys.operatingPoint, binding: OperatingPointBinding)
class OperatingPointPage extends StatefulWidget {
  @override
  _OperatingPointPageState createState() => _OperatingPointPageState();
}

class _OperatingPointPageState extends State<OperatingPointPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("经营点"),
      ),
    );
  }
}
