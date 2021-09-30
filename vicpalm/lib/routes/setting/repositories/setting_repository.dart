import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'setting_repository.g.dart';

///请求
class SettingRepository extends _SettingApis {
  ///构造
  SettingRepository() : super(ApiClient());
}

///
@RestApi()
abstract class SettingApis {
  ///构造
  factory SettingApis(Dio dio) = _SettingApis;

  /// 会员商家卡片分页(用户端)
  @GET("/remote/personal/setNickname")
  Future<ApiClientResult<RecordListEntity>> recordListRepository(
      {
        ///用户nickname
        @Query("nickname")required String nickname,

      });



}
