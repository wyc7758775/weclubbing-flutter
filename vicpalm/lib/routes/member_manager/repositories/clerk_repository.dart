import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'clerk_repository.g.dart';

///请求
class ClerkRepository extends _ClerkApis {
  ///构造
  ClerkRepository() : super(ApiClient());
}

///获取合伙人相关接口
@RestApi()
abstract class ClerkApis {
  ///构造
  factory ClerkApis(Dio dio) = _ClerkApis;

  /// 获取合伙人列表
  @GET("/remote/radar/clerk/clerkList")
  Future<ApiClientResult<MemberListModelEntity>> getClerkListAll(
      ///商家code
      @Query("merchantCode") String merchantCode,

      /// 排序（正序asc，倒序desc）
      @Query("orderBy") String orderBy,

      /// 按营业额amount、带给事业合伙人的收入parent_income、带个商家的收入merchant_income、订单量orderCount
      @Query("orderValue") String orderValue,

      /// 筛选名片角色，传0共享合伙人，传1事业合伙人，all或者不传查看全部
      @Query("role") String role,

      /// 分页页码
      @Query("index") int index,

      /// 查询条数
      @Query("limit") int limit,


      );

  /// 获取合伙人列表
  @GET("/remote/radar/clerk/clerkList")
  Future<ApiClientResult<MemberListModelEntity>> getClerkList(
      ///商家code
      @Query("merchantCode") String merchantCode,

      /// 排序（正序asc，倒序desc）
      @Query("orderBy") String orderBy,

      /// 按营业额amount、带给事业合伙人的收入parent_income、带个商家的收入merchant_income、订单量orderCount
      @Query("orderValue") String orderValue,

      /// 筛选名片角色，传0共享合伙人，传1事业合伙人，all或者不传查看全部
      @Query("role") String role,

      /// 分页页码
      @Query("index") int index,

      /// 查询条数
      @Query("limit") int limit,


      /// 事业合伙人userId、商家查看合伙人列表可以不用传userId
      @Query("parentUserId") String parentUserId,


      );

}
