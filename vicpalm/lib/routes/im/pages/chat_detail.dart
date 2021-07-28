import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';

/// 跳转聊天详情界面路由参数
class IMChatDetailPageProps {
  /// 构造
  IMChatDetailPageProps();
}

/// 聊天详情界面
@GetXRouteGetPage(name: IMPageKeys.imChatDetail)
class IMChatDetailPage extends GetView<dynamic> {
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
