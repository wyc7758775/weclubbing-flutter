import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// create by 韦斌 on 2022/1/6 10:27
/// 说明: 个人专属小程序
@GetXRouteGetPage(
  name: UserPageKeys.exclusiveMiniPage,
)
class ExclusiveMini extends StatefulWidget {
  /// 个人专属小程序
  const ExclusiveMini({Key? key}) : super(key: key);

  @override
  _ExclusiveMiniState createState() => _ExclusiveMiniState();
}

class _ExclusiveMiniState extends State<ExclusiveMini> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "邀请专属小程序",
      body: Container(),
    );
  }
}
