import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/chatroom_info.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/gift_info.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/inre_ward_response.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_get_file_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/merchant_clerk.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/c_service.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/live_push_service.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/gift_request.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'live_chat_controller.dart';

/// 控制器
class LivePlayController extends GetxController with CService, LivePushService {
  /// 初始化
  LivePlayController();

  ///  获取用户信息
  final _userController = UserController();

  ///  地址
  final _url = "".obs;

  ///  地址
  Rx<String> get urlValue => _url;

  ///   地址
  String get url => _url.value;

  ///   地址
  set url(String val) {
    _url(val);
  }

  ///  直播间详情
  final _chatroomInfo = ChatroomInfo().obs;

  ///  直播间详情
  ChatroomInfo get chatroomInfo => _chatroomInfo.value;

  ///  直播间详情
  set chatroomInfo(ChatroomInfo val) {
    _chatroomInfo(val);
    _chatroomInfo.refresh();
  }

  ///  商家信息
  final _merchantInfo = MerchantInfo().obs;

  ///  商家信息
  MerchantInfo get merchantInfo => _merchantInfo.value;

  ///  商家信息
  set merchantInfo(MerchantInfo val) {
    _merchantInfo(val);
    _merchantInfo.refresh();
  }

  ///  关联企业列表
  final _merchantList = <MerchantClerk>[].obs;

  ///  关联企业列表
  List<MerchantClerk> get merchantList => _merchantList;

  ///  关联企业列表
  set merchantList(List<MerchantClerk> value) {
    _merchantList.clear();
    _merchantList.addAll(value);
  }

  ///  选中的商家下标
  final _selectMerchant = 0.obs;

  ///  选中的商家下标
  int get selectMerchant => _selectMerchant.value;

  ///  选中的商家下标
  set selectMerchant(int value) {
    _selectMerchant(value);
  }

  ///  分类
  final _type = EventTypesEntity().obs;

  ///  分类
  EventTypesEntity get type => _type.value;

  ///  分类
  set type(EventTypesEntity value) {
    _type(value);
  }

  ///  选中的分类下标
  final _selectType = 0.obs;

  ///  选中的分类下标
  int get selectType => _selectType.value;

  ///  选中的分类下标
  set selectType(int value) {
    _selectType(value);
  }

  ///  红包列表
  final _gift = <GiftInfo>[].obs;

  ///  红包列表
  List<GiftInfo> get gift => _gift;

  ///  红包列表
  set gift(List<GiftInfo> value) {
    _gift.clear();
    _gift.addAll(value);
  }

  ///  红包下标
  final _redBagIndex = 0.obs;

  ///  红包下标
  int get redBagIndex => _redBagIndex.value;

  ///  红包下标
  set redBagIndex(int value) {
    _redBagIndex(value);
  }

  ///  阿里播放器控制器
  final _aliPlayerController = AliPlayerController(url: '').obs;

  ///  阿里播放器控制器
  AliPlayerController get aliPlayerController => _aliPlayerController.value;

  ///  阿里播放器控制器
  set aliPlayerController(AliPlayerController value) {
    _aliPlayerController(value);
  }

  ///  im 控制器
  final chatController = Get.find<LiveChatController>();

  ///  socket 控制器
  final socketController = Get.find<WBSocketController>();

  ///  推送内容
  final _msg = LivePushGetFileListItem().obs;

  ///  推送内容
  LivePushGetFileListItem get msg => _msg.value;

  ///  推送内容
  set msg(LivePushGetFileListItem value) {
    _msg(value);
    _msg.refresh();
  }

  ///  推送商品
  final _products = LivePushProductsList().obs;

  ///  推送商品
  LivePushProductsList get products => _products.value;

  ///  推送商品
  set products(LivePushProductsList value) {
    _products(value);
    _products.refresh();
  }

  ///  是否展示资料库
  final _showDatabase = false.obs;

  ///  是否展示资料库
  bool get showDatabase => _showDatabase.value;

  ///  是否展示资料库
  set showDatabase(bool value) {
    _showDatabase(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    // 开启socket
    socketController.start();
    init();
  }

  /// 销毁
  @override
  void onClose() {
    aliPlayerController.dispose();
    // // 关闭socket
    // socketController.stop();
    super.onClose();
  }

  /// 初始化控制器
  Future<void> init() async {
    gift = await getGiftList();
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
  Future<void> initChatroomInfo({required String id}) async {
    if (id != "") {
      chatroomInfo = await getChatroomInfo(id: id);
      if (chatroomInfo.id != null) {
        chatController.init(chatroomInfo.id!);
        getFile(index: 1).then((value) {
          showDatabase = (value.data != null && value.data!.isNotEmpty);
        });
      }
    } else {
      DSToast.show(text: "id为空！");
    }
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
  ///
  Future<void> initMerchantInfo({required String code}) async {
    merchantInfo = await getMerchantInfo(code: code);
    final _result = await getMerchantClerkList(
        storeCode: code, userId: _userController.userId ?? "");
    _merchantList.addAll(_result);
    // 自己的店排在最前面
    final temp = <MerchantClerk>[];

    for (var list in merchantList) {
      (_userController.userId == list.merchant?.userId)
          ? temp.insert(0, list)
          : temp.add(list);
    }
    merchantList = temp;

    //  选择默认的店 要有商品
    int i = 0;
    for (var list in merchantList) {
      list.eventNum != null && list.eventNum! > 0 ? selectMerchant = i : i++;
    }
    getType();
  }

  /// 刷新分类
  /// wzj 2021/11/19 15:42
  ///
  /// 参数：
  ///
  /// * [rootCode] 类型: [String], 必填 根节点编号
  ///
  /// 结果：
  ///
  ///
  Future<void> getType() async {
    type = await getEventTypes(
        code: merchantList[selectMerchant].merchant?.code ?? "",
        typeCode: json.encode(["inreward"]));
    if ((type.typeList ?? []).isNotEmpty) {
      type.typeList!.insert(
          0,
          EventTypesTypeList()
            ..name = "全部商品"
            ..count = type.allCount);
      type.typeList!.add(EventTypesTypeList()
        ..name = "其他"
        ..code = "0"
        ..count = type.otherCount);
    }
  }

  /// 收藏
  /// wzj 2021/11/16 10:17
  ///
  /// 参数：
  ///
  /// 结果：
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

  /// 获取商品列表
  /// wzj 2021/11/18 19:20
  ///
  /// 参数：
  ///
  /// * [pageIndex] 类型: [String], 选传 分页
  ///
  /// 结果：
  ///
  /// * [InreWardResponse] - 如果为null则返回空的实体
  ///
  Future<InreWardResponse> getData({String? pageIndex}) async {
    String code = "";
    if (merchantList.length > selectMerchant) {
      code = merchantList[selectMerchant].merchant?.code ?? "";
    }
    String typeCode = "";
    if ((type.typeList ?? []).length > selectType) {
      typeCode = type.typeList![selectType].code ?? "";
    }
    return await internalRewardEventPage(
      storeCode: code,
      productStoreCode: code == merchantInfo.merchant?.code
          ? ""
          : merchantInfo.merchant?.code,
      typeCode: typeCode,
      pageIndex: pageIndex,
    );
  }

  /// 资料库
  /// wzj 2021/11/26 10:12
  ///
  /// 参数：
  ///
  /// * [rootCode] 类型: [String], 必填 根节点编号
  ///
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
  Future<DSListRequestNetworkResult<LivePushGetFileListItem>> getFile(
      {int? index}) async {
    final _result = await getLivePushFileList(
        userId: chatroomInfo.owner ?? "", index: index ?? 1);
    return DSListRequestNetworkResult(
      noMore: !(_result.isDataValid && _result.data!.isNotEmpty),
      data: _result.data ?? [],
    );
  }

  /// 直播间赠送红包
  /// wzj 2021/12/6 9:37
  ///
  /// 参数：
  ///
  /// * [rootCode] 类型: [String], 必填 根节点编号
  ///
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
  Future<void> sendGift() async {
    //  赠送
    final payController = Get.find<PayController>();
    // 提交实体      数量 礼物code 直播间code
    var model = GiftRequest(
      num: 1,
      giftCode: gift[redBagIndex].code,
      relationCode: chatroomInfo.id,
    );
    payController.paySubmit(
        type: BuyType.gift,
        model: model,
        callBack: (_) {
          DSToast.show(text: "$_");
        });

    // 支付成功后Socket推送
    // _pushGiftToGroup(gift[redBagIndex]);
  }

  /// [WBSocketController] 红包推送
  Future<void> _pushGiftToGroup(GiftInfo item) async {
    DSOverlayFutureFunc? _cancelToast;
    bool _success = false;
    try {
      _cancelToast = DSToast.show(type: DSToastType.loading);
      _success = await Get.find<WBSocketController>().pushGiftToGroup(
        chatroomInfo.id.toString(),
        data: item.toJson(),
      );
    } catch (error, stackTrace) {
      Logger().error(
        'livePlayPushGiftToGroup',
        error: error,
        stackTrace: stackTrace,
      );
    }
    if (_success) {
      // controller.pushFile = item;
      // controller.onPressPushFile(item);
    }
    await _cancelToast?.call();
    DSToast.show(text: '推送${_success ? '成功' : '失败'}');
  }
}
