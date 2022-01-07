import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/message_center/models/message_list_entity.dart';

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

  ///电子签章
  eSign,

  ///其他
  other,
}

///每页加载数量
const limit = 30;

///
class MessageCenterController extends GetxController with MessageCenterService {
  ///消息列表
  final _messageList = <MessageCenterList>[].obs;

  ///get
  List<MessageCenterList> get messageList => _messageList;

  ///get
  set messageList(List<MessageCenterList> list) {
    _messageList.clear();
    _messageList.addAll(list);
  }

  final _pageIndex = 1.obs;

  ///get
  int get pageIndex => _pageIndex.value;

  ///set
  set pageIndex(int index) {
    _pageIndex.value = index;
  }

  final _startTime = 0.obs;

  ///set get
  int get startTime => _startTime.value;
  set startTime(int time) {
    _startTime.value = time;
  }

  final _endTime = 0.obs;

  ///set get
  int get endTime => _endTime.value;
  set endTime(int time) {
    _endTime.value = time;
  }

  final _type = <String>[].obs;

  ///set get
  List<String> get type => _type;
  set type(List<String> t) {
    _type.value = t;
  }

  final _role = <String>[].obs;

  ///set get
  List<String> get role => _role;
  set role(List<String> r) {
    _role.value = r;
  }

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  ///刷新数据,permission 页面传进来的
  void refreshData(int permission) async {
    pageIndex = 1;
    final result = await getMessageList(
        index: pageIndex,
        limit: limit,
        roles: role,
        types: type,
        startDT: startTime,
        endDT: endTime,
        permission: permission,
        mainStoreCode: "");

    if (result != null && result.xList != null) {
      _messageList(result.xList!);
    }
  }

  ///加载下一页,permission 页面传进来的
  void loadMoreData(int permission) async {
    final result = await getMessageList(
        index: pageIndex + 1,
        limit: limit,
        roles: role,
        types: type,
        startDT: startTime,
        endDT: endTime,
        permission: permission,
        mainStoreCode: "");

    if (result != null && result.xList != null) {
      pageIndex++;
      _messageList.addAll(result.xList!);
    }
  }

  ///页面路由
  String pageRouter(MessageType type, MessageCenterList entity) {
    dynamic json = jsonDecode(entity.json ?? "");
    final typeData = entity.type; //细化的消息类型

    String pageKey = "";

    switch (type) {
      case MessageType.merchant:
        final merchantCode = json["code"] as String;
        if (merchantCode != "") {}
        break;
      case MessageType.clerk:
        //申请了名片，跳到处理申请名片界面
        if (typeData == "clerkApply") {
        }
        //您申请的的企业名片已经通过了 您申请的的企业名片已被拒绝
        else if (typeData == "clerkApplyAgree") {}
        break;
      case MessageType.dynamic:
        dynamic data = json["data"];
        if (data != null) {
          dynamic newsId = data["newsId"] as String;
          if (newsId != "") {}
        }

        break;
      case MessageType.product:
        //申请代理同意
        if (typeData == "newProductAgent") {
        }
        //成功提交商品代理申请
        else if (typeData == "productAgentAccepted") {
        }
        //其他跳详情
        else {}
        break;
      case MessageType.event:
        //分为普通和入驻
        if (typeData == "newEvent" && typeData == "updateEventPrice") {
          dynamic code = json["code"] as String;
          dynamic typeCode = json["typeCode"] as String;
        } else if (typeData == "eventTicket") {}
        break;
      case MessageType.order:
        dynamic data = json["data"];
        if (data != null) {
          dynamic orderCode = data["orderCode"] as String;
          dynamic role = data["role"] as String;
          if (role == "customer") {
          } else if (role == "store") {}
        }
        break;
      case MessageType.agent:
        dynamic data = json["data"];
        if (data != null) {
          dynamic merchantCode = data["merchantCode"] as String;
          if (typeData == 'newProductAgent') {
          } else if (typeData == 'productAgentAccepted') {}
        }
        break;
      case MessageType.radar:
        dynamic data = json["data"];
        if (data != null) {
          dynamic userId = data["userId"] as String;
          dynamic customerId = data["customerId"] as String;
          dynamic merchantCode = data["merchantCode"] as String;
          dynamic clerkId = data["clerkId"] as String;
          if (userId != "" && customerId != "" && merchantCode != "") {
          } else if (clerkId != "") {}
        }
        break;
      case MessageType.settleIn:

        ///跳到工作台
        break;
      case MessageType.eSign:
        break;
      case MessageType.other:
        //个人代理申请
        if (typeData == "partnerDisagree" ||
            typeData == "partnerAgree" ||
            typeData == "promoterAgree" ||
            typeData == "partnerInvalid") {
        } else if (typeData == 'certificationCheckPass' ||
            typeData == 'certificationCheckRefuse') {
        }
        // 推广申请拒绝
        else if (typeData == 'promoterDisagree') {
        } else if (typeData == 'type_income') {}
        break;
    }
    return pageKey;
  }

  ///跳转参数
  void routeParams() {}

  ///返回消息类型
  MessageType changeType(String msg) {
    MessageType type = MessageType.other;
    if (msg == 'msg.type.clerk') {
      return MessageType.clerk;
    } else if (msg == "msg.type.checkin") {
      return MessageType.settleIn;
    } else if (msg == "msg.type.other") {
      return MessageType.other;
    } else if (msg == "msg.type.product") {
      return MessageType.product;
    } else if (msg == "msg.type.product") {
      return MessageType.product;
    } else if (msg == "msg.type.event") {
      return MessageType.event;
    } else if (msg == "msg.type.order") {
      return MessageType.order;
    } else if (msg == "msg.type.productagent") {
      return MessageType.agent;
    } else if (msg == "msg.type.collect") {
      return MessageType.radar;
    } else if (msg == "msg.type.news") {
      return MessageType.dynamic;
    } else if (msg == "msg.type.merchant") {
      return MessageType.merchant;
    } else if (msg == "msg.type.siegn") {
      return MessageType.eSign;
    }
    return type;
  }
}
