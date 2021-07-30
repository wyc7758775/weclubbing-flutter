import 'package:com_weclubbing_vicpalm/routes/check_in/models/check_in_fee_list_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';

part 'check_in_fee_repository.g.dart';

/// 入驻费用请求
class CheckInFeeRepository extends _CheckInFeeApis {
  /// 构造
  CheckInFeeRepository() : super(ApiClient());


  void get(){

  }
}

@RestApi()
abstract class CheckInFeeApis {
  /// 构造
  factory CheckInFeeApis(Dio dio) = _CheckInFeeApis;

  /// 获取入驻资费列表
  @GET("/remote/biz/user/merchant/pay/checkin/fee/list")
  Future<ApiClientResult<List<CheckInFeeListEntity>>> getCheckInFeeList(
  );
}
