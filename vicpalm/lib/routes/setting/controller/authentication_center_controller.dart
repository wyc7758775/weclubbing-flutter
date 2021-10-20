import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/personal_ac_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_service.dart';


/// 控制器
class AuthenticCenterController extends GetxController with SettingService {
  /// 构造
  AuthenticCenterController();
  final personalPhoneAcEntity = PersonalAcEntity().obs;


  /// 手机认证
  Future<ApiClientResult<PersonalAcEntity>> getPersonalPhoneCertFindAction(
      {
        String type="",
      }) async {
    try {
      // if (index=="1"||index==1){
      //   subbranchList.clear();
      // }
      final result = await getPersonalCertFindService(type:type);
      print("手机认证"+result.toJson().toString());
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
        '手机认证',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<PersonalAcEntity>();
  }



  final personalRealNameAcEntity = PersonalAcEntity().obs;


  /// 实名认证
  Future<ApiClientResult<PersonalAcEntity>> getPersonalRealNameCertFindAction(
      {
        String type="",
      }) async {
    try {
      // if (index=="1"||index==1){
      //   subbranchList.clear();
      // }
      final result = await getPersonalCertFindService(type:type);
      print("实名认证"+result.toJson().toString());
      ApiClientResult<PersonalAcEntity> model = result;
      final PersonalAcEntity entity = model.data!;
      personalRealNameAcEntity(entity);
      // if (entity.xList!.length > 0){
      //   subbranchList.addAll(entity.xList!);
      //   print("clerkList"+subbranchList.toString());
      // }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '实名认证',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<PersonalAcEntity>();
  }

  final personalAppleAcEntity = PersonalAcEntity().obs;


  /// 苹果认证
  Future<ApiClientResult<PersonalAcEntity>> getPersonalAppleCertFindAction(
      {
        String type="",
      }) async {
    try {
      // if (index=="1"||index==1){
      //   subbranchList.clear();
      // }
      final result = await getPersonalCertFindService(type:type);
      print("苹果认证"+result.toJson().toString());
      ApiClientResult<PersonalAcEntity> model = result;
      final PersonalAcEntity entity = model.data!;
      personalAppleAcEntity(entity);
      // if (entity.xList!.length > 0){
      //   subbranchList.addAll(entity.xList!);
      //   print("clerkList"+subbranchList.toString());
      // }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '苹果认证',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<PersonalAcEntity>();
  }



}