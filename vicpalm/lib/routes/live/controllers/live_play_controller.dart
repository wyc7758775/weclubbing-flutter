import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/chatroom_info.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/c_service.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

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
    _chatroomInfo.refresh();
  }

  ///  商家信息
  final _merchantInfo = MerchantInfo().obs;

  ///
  MerchantInfo get merchantInfo => _merchantInfo.value;

  ///
  set merchantInfo(MerchantInfo val) {
    _merchantInfo(val);
    _merchantInfo.refresh();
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

  /// 获取商家信息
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

  /// 收藏
  /// wzj 2021/11/16 10:17
  ///
  /// 参数：
  ///
  ///
  /// 结果：
  ///
  ///
  void collect() async {
    var temp = MerchantInfo();
    temp = merchantInfo;
    bool tag = await addCollection(
        merchantInfo.merchant?.code ?? "", CollectionType.company);
    if (tag) {
      DSToast.show(text: "收藏成功");
      temp.merchant!.isFavorites = 1;
    } else {
      DSToast.show(text: "收藏失败");
      temp.merchant!.isFavorites = 0;
    }
    merchantInfo = temp;
  }

  /// 获取拉流地址 就是直播地址
  Future<String> getUrl({required String chatroomId, String? isTra}) async {
    return getPullUrl(
        chatroomId: chatroomId, urlType: "HTTP_FLV", isTra: isTra);
  }
}
