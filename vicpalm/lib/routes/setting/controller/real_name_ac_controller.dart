import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/personal_ac_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_service.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';


/// 控制器
class RealNameACController extends GetxController with SettingService {
  /// 构造
  RealNameACController();

  final imageUrlZ = "".obs;
  final imageUrlF = "".obs;
  final imageZ = AssetEntity(id: "0", typeInt: 0, width: 0, height: 0).obs;
  final imageF = AssetEntity(id: "0", typeInt: 0, width: 0, height: 0).obs;
  final expiringDate = "".obs;
  final cardNumber = "".obs;
  final cardOperatorTime = "".obs;
  final name = "".obs;




  // final personalRealNameAcEntity = PersonalAcEntity().obs;


  /// 设置简介
  Future<ApiClientResult<dynamic>> realNameAcAction(
      {
        String name="",
        String url="",
        String urls="",
        String validST="",
        String validET="",
      }) async {
    try {
      // if (index=="1"||index==1){
      //   subbranchList.clear();
      // }
      final result = await realNameAcService(name: name,url:url,urls:urls,validST:validST,validET:validET);
      print("实名认证"+result.toJson().toString());
      // ApiClientResult<PersonalAcEntity> model = result;
      // final PersonalAcEntity entity = model.data!;
      // personalRealNameAcEntity(entity);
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