import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/widgets/send.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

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
      resizeToAvoidBottomInset: false,
      appBar: DSNavBar(titleText: 'IM'.tr),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: <Widget>[
                Text('聊天'),
              ],
            ),
          ),
          // const IMChatSendWidget(),
        ],
      ),
      bottomNavigationBar: const IMChatSendWidget(),
    );
  }
}
