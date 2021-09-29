
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

/// 控制器
class UserInfoController extends GetxController {
  /// 构造
  UserInfoController();

  final age = DateTime.now().toString().obs;
  final nickName = "".obs;
  final sex = "".obs;
  final imageUrl = "".obs;
  final image = AssetEntity(id: "0", typeInt: 0, width: 0, height: 0).obs;

}