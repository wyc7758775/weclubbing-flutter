import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/message_center/bindings/message_center_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/message_center/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/message_center/controller/message_center_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/message_center/widgets/message_head.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/message_center/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
export 'package:com_weclubbing_vicpalm/routes/message_center/bindings/message_center_binding.dart';

@GetXRouteGetPage(
    name: MessageCenterKeys.messageCenterPage,
    binding: MessageCenterBinding,
    middlewares: [MustSignIn])

/// 系统消息页面
class MessageCenterPage extends StatefulWidget {
  ///
  const MessageCenterPage({Key? key}) : super(key: key);

  @override
  _MessageCenterPage createState() => _MessageCenterPage();
}

///
class _MessageCenterPage extends State<MessageCenterPage> {
  /// 初始化控制器
  final _controller = Get.find<MessageCenterController>();
  int permission = 1;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller.refreshData(permission);
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return PageWidget(
        titleLabel: "系统通知",
        body: SafeArea(child: Obx(() {
          return EasyRefresh(
            onRefresh: () async {
              _controller.refreshData(permission);
            },
            onLoad: () async {
              _controller.loadMoreData(permission);
            },
            child: ListView.separated(
              separatorBuilder: (BuildContext context, int index) {
                return const SizedBox(height: 10);
              },
              itemCount: _controller.messageList.length,
              itemBuilder: (BuildContext context, int index) {
                return getMessageItem(context, index);
              },
            ),
          );
        })));
  }

  ///消息item
  Widget getMessageItem(BuildContext context, int index) {
    final data = _controller.messageList[index];
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(right: 12, left: 12),
      decoration: BoxDecoration(
          color: context.color_ffffff,
          borderRadius: const BorderRadius.all(Radius.circular(12.0))),
      child: Column(
        children: [
          MessageHead(data: data),
        ],
      ),
    );
  }
}
