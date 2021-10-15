import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';

export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';

/// 跳转聊天成员界面路由参数
class IMChatMemberPageProps {
  /// 构造
  IMChatMemberPageProps();
}

/// 聊天成员界面
@GetXRouteGetPage(name: IMPageKeys.imChatMember)
class IMChatMemberPage extends GetView<dynamic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('IM'.tr),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('聊天'),
          ],
        ),
      ),
    );
  }
}
