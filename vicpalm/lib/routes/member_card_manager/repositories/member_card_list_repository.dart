import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'member_card_list_repository.g.dart';

///请求
class MemberCardListRepository extends _MemberCardListApis {
  ///构造
  MemberCardListRepository() : super(ApiClient());
}

///
@RestApi()
abstract class MemberCardListApis {
  ///构造
  factory MemberCardListApis(Dio dio) = _MemberCardListApis;

  /// 会员商家卡片分页(用户端)
  @GET("/cloud/vip/system/vip/store/card/pageListForUser")
  Future<ApiClientResult<MemberCardListEntity>> memberCardListRepository({

    ///用户code
    @Query("userCode")required String userCode,

    /// 第几页
    @Query("index")required int index,

    /// 分页偏移量
    @Query("limit")required int limit,

    /// 过滤字符串
    @Query("filter") String? filter,
  }
      );



}
