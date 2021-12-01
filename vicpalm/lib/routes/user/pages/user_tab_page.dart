import 'package:com_weclubbing_vicpalm/routes/user/bindings/user_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'user_wrap.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/user_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 主页用户标签页
@GetXRouteGetPage(name: UserPageKeys.user, binding: UserBinding)
class UserHomeTabPage extends StatefulWidget {
  ///
  const UserHomeTabPage({Key? key}) : super(key: key);

  @override
  _UserHomeTabPageState createState() => _UserHomeTabPageState();
}

class _UserHomeTabPageState extends State<UserHomeTabPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return const Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Color(0xFFF6F6F6),
      body: UserWrap(),
    );
  }
}
