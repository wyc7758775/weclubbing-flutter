import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/message_center/services/message_center_service.dart';

///消息类型
enum MessageType {
  ///普通主页
  merchant,

  ///名片
  clerk,

  ///小程序动态
  dynamic,

  ///货源
  product,

  ///商品
  event,

  ///订单
  order,

  ///代理
  agent,

  ///雷达
  radar,

  ///入驻
  settleIn,

  ///其他
  other,
}

///
class MessageCenterController extends GetxController with MessageCenterService {
  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  ///页面路由
  void pageRouter(MessageType type) {
    switch (type) {
      case MessageType.merchant:
        break;
      case MessageType.clerk:
        break;
      case MessageType.dynamic:
        break;
      case MessageType.product:
        break;
      case MessageType.event:
        break;
      case MessageType.order:
        break;
      case MessageType.agent:
        break;
      case MessageType.radar:
        break;
      case MessageType.settleIn:
        break;
      case MessageType.other:
        break;
    }
  }

  ///返回消息类型
  MessageType changeType(String msg) {
    MessageType type = MessageType.other;
    if (msg == 'msg.type.clerk') {
      return MessageType.clerk;
    }

    return type;
  }
}
