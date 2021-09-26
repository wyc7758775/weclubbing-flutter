
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/coupon_list_service.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/coupon_list_service.dart';

/// 控制器
class Page2Controller extends GetxController with CouponListService    {




  final couponList = <CouponList>[].obs;
  final couponListRulesShowOrNotArr = <bool>[].obs;
  final recordListLength = 0.obs;
  final selectedModelID = "".obs;
  final selectedModel = CouponList().obs;
  /// 构造
  Page2Controller();



  ///  优惠券列表
  Future<ApiClientResult<CouponEntity>> getCouponListAction(
      {
        String userCode="",
        String storeCode="",
        int index=1,
        int limit=20,
        String status="",
      }) async {
    try {
      if (index=="1"||index==1){
        couponList.clear();
        couponListRulesShowOrNotArr.clear();
      }
      final result = await getCouponListService(userCode: userCode,index: index,limit: limit,storeCode: storeCode,status: status);
      print("优惠券列表"+result.toJson().toString());
      ApiClientResult<CouponEntity> model = result;
      final CouponEntity entity = model.data!;

      if (entity.xList!.length > 0){
        couponList.addAll(entity.xList as List<CouponList>);
        for (int i = 0;i < couponList.length;i++){
          couponListRulesShowOrNotArr.add(false);
        }
        print("clerkList$couponList");
      }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '优惠券列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<CouponEntity>();
  }


}
