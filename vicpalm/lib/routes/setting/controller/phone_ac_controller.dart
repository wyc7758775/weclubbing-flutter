import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/personal_ac_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_service.dart';


/// 控制器
class PhoneACController extends GetxController with SettingService {
  /// 构造
  PhoneACController();

  final personalPhoneAcEntity = PersonalAcEntity().obs;


  /// 设置简介
  Future<ApiClientResult<PersonalAcEntity>> getPersonalPhoneCertFindAction(
      {
        String type="",
      }) async {
    try {
      // if (index=="1"||index==1){
      //   subbranchList.clear();
      // }
      final result = await getPersonalCertFindService(type:type);
      print("设置简介"+result.toJson().toString());
      ApiClientResult<PersonalAcEntity> model = result;
      final PersonalAcEntity entity = model.data!;
      personalPhoneAcEntity(entity);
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

    return ApiClientResult<PersonalAcEntity>();
  }




}