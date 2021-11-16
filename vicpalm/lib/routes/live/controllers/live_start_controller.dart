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

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    if (_userController.userInfo.name != null &&
        _userController.userInfo.code != null) {
      /// 创建直播间
      final roomData = await getCreateChatroom(
          _userController.userInfo.name.toString(),
          '未设置',
          5000,
          _userController.userInfo.merchantCode.toString());
      _chatroomData(roomData);

      /// 获取推流链接
      if (roomData != null && roomData.id != null) {
        final pushUrlStr = await getRequestPushUrl(roomData.id.toString());
        if (pushUrlStr != null) {
          _pushUrl(pushUrlStr);
        }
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
}
