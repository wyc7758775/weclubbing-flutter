import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/chatroom_info.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/c_service.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';

/// 控制器
class LivePlayController extends GetxController with CService {
  /// 初始化
  LivePlayController();

  ///  地址
  final _url = "".obs;

  ///
  Rx<String> get urlValue => _url;

  ///
  String get url => _url.value;

  ///
  set url(String val) {
    _url(val);
  }

  ///  直播间详情
  final _chatroomInfo = ChatroomInfo().obs;

  ///
  ChatroomInfo get chatroomInfo => _chatroomInfo.value;

  ///
  set chatroomInfo(ChatroomInfo val) {
    _chatroomInfo(val);
  }

  ///  商家信息
  final _merchantInfo = MerchantInfo().obs;

  ///
  MerchantInfo get merchantInfo => _merchantInfo.value;

  ///
  set merchantInfo(MerchantInfo val) {
    _merchantInfo(val);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  ///  获取聊天室信息
  /// wzj 2021/11/15 16:38
  ///
  /// 参数：
  ///
  /// * [id] 类型: [String], 必填 主播用户id
  ///
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
  Future<void> initChatroomInfo({required String id}) async {
    chatroomInfo = await getChatroomInfo(id: id);
  }

  ///  获取聊天室信息
  /// wzj 2021/11/15 16:38
  ///
  /// 参数：
  ///
  /// * [id] 类型: [String], 必填 主播用户id
  ///
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
  Future<void> initMerchantInfo({required String code}) async {
    merchantInfo = await getMerchantInfo(code: code);
  }

  /// 初始化控制器
  Future<String> getUrl({required String chatroomId, String? isTra}) async {
    return getPullUrl(
        chatroomId: chatroomId, urlType: "HTTP_FLV", isTra: isTra);
  }
}
