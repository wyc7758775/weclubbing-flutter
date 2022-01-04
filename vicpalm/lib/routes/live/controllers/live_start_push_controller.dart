import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/post_Create_Chatroom_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/chatroom_info.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_start_get_recording_template_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/pages/live_push_child/live_push_products_page.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/live_start_push_service.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/tabs/tabs.dart';

/// 控制器
class LiveStartPushController extends GetxController with LiveStartPushService {
  /// 初始化
  LiveStartPushController();

  /// 用户信息控制器
  final _userController = Get.find<UserController>();

  PostCreateChatroomEntity get chatroomData => _chatroomData.value;

  /// 创建直播间返回信息
  final _chatroomData = PostCreateChatroomEntity().obs;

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

  /// 直播间ID
  final _chatroomId = ''.obs;

  String get chatroomId => _chatroomId.value;

  set chatroomId(String value) {
    _chatroomId(value);
  }

  /// 推流链接
  final _pushUrl = ''.obs;

  String get pushUrl => _pushUrl.value;

  /// 直播间标题
  final _liveText = ''.obs;

  String get liveText => _liveText.value;

  set liveText(String value) {
    _liveText(value);
  }

  /// 直播间图片
  final _liveImage = ''.obs;

  String get liveImage => _liveImage.value;

  set liveImage(String value) {
    _liveImage(value);
  }

  /// 直播间被拒时的图片
  final _auditUrl = ''.obs;

  String get auditUrl => _auditUrl.value;

  set auditUrl(String value) {
    _auditUrl(value);
  }

  /// 监听标题或者图片是否改变
  final _textOrImgChange = false.obs;

  bool get textOrImgChange => _textOrImgChange.value;

  set textOrImgChange(bool value) {
    _textOrImgChange(value);
  }

  /// 直播间总时长
  final _liveTotaTimeStr = ''.obs;

  String get liveTotaTimeStr => _liveTotaTimeStr.value;

  set liveTotaTimeStr(String value) {
    _liveTotaTimeStr(value);
  }

  /// 直播间已使用时长
  final _liveUseTimeStr = ''.obs;

  String get liveUseTimeStr => _liveUseTimeStr.value;

  set liveUseTimeStr(String value) {
    _liveUseTimeStr(value);
  }

  /// 直播间剩余时长
  final _liveRemaiTimeStr = ''.obs;

  String get liveRemaiTimeStr => _liveRemaiTimeStr.value;

  set liveRemaiTimeStr(String value) {
    _liveRemaiTimeStr(value);
  }

  /// 是否打开音效
  final _isOpenSound = false.obs;

  /// 是否打开音效
  bool get isOpenSound => _isOpenSound.value;

  /// 设置是否打开音效
  set isOpenSound(bool value) {
    _isOpenSound(value);
  }

  /// 是否私密房间
  final _openPrivate = false.obs;

  /// 是否私密房间
  bool get openPrivate => _openPrivate.value;

  set openPrivate(bool value) {
    _openPrivate(value);
    final _id = chatroomData.id.toString();
    final isPrivate = value ? 1 : 0;
    if (!value || (value && privatePassword.isNotEmpty)) {
      if (value && privatePassword.isNotEmpty && privatePassword.length != 6) {
        DSToast.show(text: '请输入六位数字密码');
        return;
      }
      final _cancelToast = DSToast.show(type: DSToastType.loading);
      postSetChatroomPrivate(
        isPrivate,
        _id,
        password: !value ? null : privatePassword,
      ).then((value) async {
        await _cancelToast();
        if (value) {
          DSToast.show(text: '设置成功');
        } else {
          DSToast.show(text: '设置失败');
        }
      });
    }
  }

  /// 是否选中订单音效
  final _selectedOrderSound = false.obs;

  /// 是否选中订单音效
  bool get selectedOrderSound => _selectedOrderSound.value;

  /// 设置是否选中订单音效
  set selectedOrderSound(bool value) {
    _selectedOrderSound(value);
  }

  /// 是否选中红包音效
  final _selectedRedSound = false.obs;

  /// 是否选中红包音效
  bool get selectedRedSound => _selectedRedSound.value;

  /// 设置是否选中红包音效
  set selectedRedSound(bool value) {
    _selectedRedSound(value);
  }

  /// 私密直播间密码输入控制器
  final privatePasswordCtrl = TextEditingController();

  /// 私密直播间密码格式化器
  final privatePasswordFt = DSTextInputMaskFormatter(mask: '[000000]');

  /// 私密直播间密码
  final _privatePassword = ''.obs;

  /// 私密直播间密码
  String get privatePassword => _privatePassword.value;

  /// 设置私密直播间密码
  set privatePassword(String value) {
    _privatePassword(value);
  }

  /// 直播间商品列表分类标签数组
  final _tabList = <CompanyGoodsTypeList>[].obs;

  List<CompanyGoodsTypeList> get tabList => _tabList;

  set tabList(List<CompanyGoodsTypeList> val) {
    _tabList(val);
  }

  /// 页码
  final goodsListController = DSListController<LivePushProductsList>();

  /// 直播间商品标签拦
  final _tabBarList = <Widget>[].obs;

  List<Widget> get tabBarList => _tabBarList;

  set tabBarList(List<Widget> list) {
    // goodsListController.silentRefresh();
    _tabBarList(list);
  }

  /// 直播间商品标签页
  final _tabBarViewList = <Widget>[].obs;

  List<Widget> get tabBarViewList => _tabBarViewList;

  set tabBarViewList(List<Widget> list) {
    _tabBarViewList(list);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 请求直播数据
  Future<DSLoaderEvent> loadData() async {
    // 权限校验
    if (_userController.userInfo.name == null ||
        _userController.userInfo.code == null) {
      return const DSLoaderEvent.error(message: "无权限访问");
    }

    // 创建直播间
    final roomData = await getCreateChatroom();
    if (roomData == null || roomData.id == null) {
      return const DSLoaderEvent.error(message: "直播数据错误");
    } else {
      _chatroomId(roomData.id.toString());
    }

    // 获取推流链接
    final pushUrlStr = await getRequestPushUrl(roomData.id.toString());
    if (pushUrlStr == null || pushUrlStr.isEmpty) {
      return const DSLoaderEvent.error(message: "获取推流链接错误");
    }

    // 更新推流链接
    _pushUrl(pushUrlStr);
    // 获取直播间商品列表分类
    requestCompanyGoodsTypeList();
    // 获取录播模板
    getRecordingTemplateList();

    // _merchantInfo(_userController.merchantInfo as MerchantInfo);
    initMerchantInfo(code: _userController.userInfo.merchantCode.toString());

    return const DSLoaderEvent.done();
  }

  /// 创建直播间
  Future<PostCreateChatroomEntity?> getCreateChatroom() async {
    if (_userController.userInfo.name == null ||
        _userController.userInfo.code == null) {
      return null;
    }
    final _data = await postRequestCreateChatroom(
      _userController.userInfo.name.toString(),
      '',
      5000,
      _userController.userInfo.merchantCode.toString(),
    );

    if (_data != null) {
      // 更新直播间信息
      _chatroomData(_data);
      // 获取聊天室详情
      if (_data.owner != null) {
        // initChatroomInfo(id: _data.owner.toString());
      }
      // 直播间昵称
      if (_data.description != '') {
        _liveText(_data.description);
      }
      // 直播间图片
      if (_data.bgUrl != '') {
        _liveImage(_data.bgUrl);
      }
      // 直播间被拒绝时的图片
      if (_data.auditUrl != '') {
        _auditUrl(_data.auditUrl);
      }
      // 是否私密直播间
      if (_data.isPrivate == 1) {
        _openPrivate(true);
      }
      // 私密直播间密码
      if (_data.password != null) {
        _privatePassword(_data.password);
      }
      // 统计直播时长
      remainingTime(chatroomData.timePack ?? 0, chatroomData.liveDuration ?? 0);
    }
    return _data;
  }

  ///  获取聊天室详情信息
  /// 参数：
  ///
  /// * [id] 类型: [String], 必填 主播用户id
  ///
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
  Future<void> initChatroomInfo({required String id}) async {
    final _data = await getChatroomInfo(id: id);
    if (_data.id != null) {
      _chatroomInfo(_data);
    }
  }

  /// 修改直播间头像昵称
  void requestUpdateChatroomInfo() async {
    try {
      String liveBgUrl = chatroomData.bgStatus == 2 ? auditUrl : liveImage;
      final _result = await postUpdateChatroomInfo(
        liveText,
        liveBgUrl,
        chatroomData.id.toString(),
      );
      if (_result != null && _result.result && _result.data != null) {
        DSToast.show(text: "保存成功!");
      } else {
        DSToast.show(text: _result?.message ?? "保存失败!");
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'postUpdateChatroomInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 计算直播间剩余直播时长
  void remainingTime(int timePack, int liveDuration) async {
    String remaining = '';

    /// 判断是不是商家
    // if (_userController.merchantInfo.merchantType != null &&
    //     (_userController.merchantInfo.merchantType == 'merchant' ||
    //         _userController.merchantInfo.merchantType == '365')) {
    //
    // }
    if (timePack == -1) {
      /// 不需要
    } else if (timePack != -1 && (timePack - liveDuration) > 0) {
      /// 获取总时长
      num totaNum = timePack >= 60 ? timePack / 60 : timePack;
      String totaStr =
          timePack >= 60 ? '${totaNum.toStringAsFixed(2)}小时，' : '$totaNum分钟，';
      _liveTotaTimeStr(totaStr);

      /// 已用时长
      num useNum = liveDuration >= 60 ? liveDuration / 60 : liveDuration;
      String useStr =
          useNum >= 60 ? '${useNum.toStringAsFixed(2)}小时，' : '$useNum分钟，';
      _liveUseTimeStr(useStr);

      // 剩余时长
      num subtractNum = timePack - liveDuration;

      /// 取小时或分钟
      num remainingNum = subtractNum >= 60 ? subtractNum / 60 : subtractNum;

      /// 最终剩余时长
      remaining = subtractNum >= 60
          ? '${remainingNum.toStringAsFixed(2).toString()}小时'
          : '$remainingNum分钟';
      _liveRemaiTimeStr(remaining);
    } else if (chatroomData.timePack != -1 && (timePack - liveDuration) <= 0) {
      // 用完了
    }
  }

  /// 获取直播间分类标签数组
  void requestCompanyGoodsTypeList() async {
    CompanyGoodsType? companyGoodsType = await getCompanyGoodsTypeList(
        merchantCode: _userController.userInfo.merchantCode ?? '');
    if (companyGoodsType != null) {
      final CompanyGoodsTypeList all = CompanyGoodsTypeList();
      int count = 0;
      for (var temp in companyGoodsType.typeList) {
        count += temp.count ?? 0;
      }
      all.name = "全部商品";
      all.count = count;
      companyGoodsType.typeList.insert(0, all);
      _tabList(companyGoodsType.typeList);
      for (var i = 0; i < companyGoodsType.typeList.length; i++) {
        _tabBarList.add(DSTabBarTab(text: companyGoodsType.typeList[i].name));
        _tabBarViewList.add(
            LivePushProductsPage(typeCode: companyGoodsType.typeList[i].code));
      }
    }
  }

  /// 录制模板列表
  List<LiveStartGetRecordingTemplateListEntity> get recordingTemplateList =>
      _recordingTemplateList;
  final _recordingTemplateList =
      <LiveStartGetRecordingTemplateListEntity>[].obs;

  /// 根据模板名称获取模板
  LiveStartGetRecordingTemplateListEntity? getRecordingTemplateByName(
      String name) {
    return recordingTemplateList
        .firstWhere((e) => e.templateId != null && e.templateName == name);
  }

  /// 获取MP4模板id
  LiveStartGetRecordingTemplateListEntity? getRecordingMP4Template() {
    return getRecordingTemplateByName('MP4');
  }

  /// 获取录制模板列表
  Future<void> getRecordingTemplateList() async {
    final _result = await getRecordingTemplateListService();
    if (_result != null) {
      _recordingTemplateList(_result.data!);
    }
  }

  /// 获取商家信息
  ///
  /// 参数：
  ///
  /// * [code] 类型: [String], 企业code
  Future<void> initMerchantInfo({required String code}) async {
    merchantInfo = await getMerchantInfo(code: code);
  }
}
