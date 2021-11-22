import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/post_Create_Chatroom_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 控制器
class LiveStartController extends GetxController with LiveService {
  /// 初始化
  LiveStartController();

  /// 用户信息控制器
  final _userController = Get.find<UserController>();

  PostCreateChatroomEntity get chatroomData => _chatroomData.value;
  final _chatroomData = PostCreateChatroomEntity().obs;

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

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    print(_userController.userInfo.headimg);
    if (_userController.userInfo.name != null &&
        _userController.userInfo.code != null) {
      /// 创建直播间
      final roomData = await getCreateChatroom(
          _userController.userInfo.name.toString(),
          '',
          5000,
          _userController.userInfo.merchantCode.toString());
      _chatroomData(roomData);

      if (roomData != null) {
        /// 直播间昵称
        if (roomData.description != '') {
          _liveText(roomData.description);
        }

        /// 直播间图片
        if (roomData.bgUrl != '') {
          _liveImage(roomData.bgUrl);
        }

        /// 直播间被拒绝时的图片
        if (roomData.auditUrl != '') {
          _auditUrl(roomData.auditUrl);
        }

        /// 获取推流链接
        if (roomData.id != null) {
          final pushUrlStr = await getRequestPushUrl(roomData.id.toString());
          if (pushUrlStr != null) {
            _pushUrl(pushUrlStr);
          }
        }

        String aa = await remainingTime(roomData);
        print(aa);
      }
    }
  }

  Future<PostCreateChatroomEntity?> getCreateChatroom(
    String name,
    String description,
    int maxusers,
    String merchantCode,
  ) async {
    return postRequestCreateChatroom(name, description, maxusers, merchantCode);
  }

  void requestUpdateChatroomInfo() {
    String liveBgUrl = chatroomData.bgStatus == 2 ? auditUrl : liveImage;
    final str = postUpdateChatroomInfo(
      liveText,
      liveBgUrl,
      chatroomData.id.toString(),
    );
    print(str);
  }

  Future<String> remainingTime(PostCreateChatroomEntity roomData) async {
    String remaining = '';
    // if (api.d.user && api.d.user.merchantType && (api.d.user.merchantType == 'merchant' || api.d.user.merchantType == '365')){
    //
    // }
    num remainingNum = 0;
    if (roomData != null) {
      if (roomData.timePack == -1) {
      } else if (roomData.timePack != -1 &&
          (roomData.timePack - roomData.liveDuration) > 0) {
        // 剩余时长
        num subtractNum = roomData.timePack - roomData.liveDuration;
        if (subtractNum >= 60) {}
        remainingNum = subtractNum >= 60 ? subtractNum / 60 : subtractNum;
        print(remainingNum);
        // remaining = subtractNum >= 60 ? remaining.toFixed(2) + '小时' : remaining + '分钟';

      } else if (chatroomData.timePack != -1 &&
          (chatroomData.timePack - chatroomData.liveDuration) <= 0) {
        // 用完了
        return '0分钟';
      }
    }
    return remaining;
  }
}
