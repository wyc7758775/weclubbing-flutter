import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'member_card_details_repository.g.dart';

///请求
class MemberCardDetailsRepository extends _MemberCardDetailsApis {
  ///构造
  MemberCardDetailsRepository() : super(ApiClient());
}

///
@RestApi()
abstract class MemberCardDetailsApis {
  ///构造
  factory MemberCardDetailsApis(Dio dio) = _MemberCardDetailsApis;

  /// 会员商家卡片分页(用户端)
  @GET("/cloud/vip/system/vip/store/card/cardInfoForUser")
  Future<ApiClientResult<MemberCardDetailsEntity>> memberCardDetailsRepository(

      ///用户code
      @Query("userCode") String userCode,
      ///会员商家code,二选一
      @Query("vipStoreCode") String vipStoreCode,
      );



}
