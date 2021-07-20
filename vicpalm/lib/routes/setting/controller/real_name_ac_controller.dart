import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';


/// 控制器
class RealNameACController extends GetxController {
  /// 构造
  RealNameACController();

  final imageUrlZ = "".obs;
  final imageUrlF = "".obs;
  final imageZ = AssetEntity(id: "0", typeInt: 0, width: 0, height: 0).obs;
  final imageF = AssetEntity(id: "0", typeInt: 0, width: 0, height: 0).obs;
  final expiringDate = "".obs;
  final cardNumber = "".obs;
  final name = "".obs;
}