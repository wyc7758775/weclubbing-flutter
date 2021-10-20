import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_service.dart';

/// 控制器
class SetNicNameController extends GetxController with SettingService {
  /// 构造
  SetNicNameController();




  /// 设置昵称
  Future<ApiClientResult<dynamic>> setNicNameAction(
      {
        String nicname="",
      }) async {
    try {
      // if (index=="1"||index==1){
      //   subbranchList.clear();
      // }
      final result = await setNicNameService(nickname:nicname);
      print("设置昵称"+result.toJson().toString());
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
        '设置昵称',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<dynamic>();
  }



}
