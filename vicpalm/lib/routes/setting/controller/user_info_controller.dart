import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_service.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

/// 控制器
class SettingUserInfoController extends GetxController with SettingService {
  /// 构造
  SettingUserInfoController();

  final age = DateTime.now().toString().obs;
  final nickName = "".obs;
  final sex = "".obs;
  final imageUrl = "".obs;
  final image = AssetEntity(id: "0", typeInt: 0, width: 0, height: 0).obs;

  /// 设置简介
  Future<ApiClientResult<dynamic>> setPersonalIntroAction({
    String intro = "",
  }) async {
    try {
      // if (index=="1"||index==1){
      //   subbranchList.clear();
      // }
      final result = await setPersonalIntroService(intro: intro);
      print("设置简介" + result.toJson().toString());
      // ApiClientResult<SubbranchListEntity> model = result;
      // final SubbranchListEntity entity = model.data!;
      //
      // if (entity.xList!.length > 0){
      //   subbranchList.addAll(entity.xList!);
      //   print("clerkList"+subbranchList.toString());
      // }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '设置简介',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<dynamic>();
  }
}
