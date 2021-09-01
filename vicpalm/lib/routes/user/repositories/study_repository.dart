import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/recommend_list.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/study_response.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'study_repository.g.dart';

/// 学习园地相关接口
class StudyRepository extends _StudyApis {
  /// 构造
  StudyRepository() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class StudyApis {
  /// 构造
  factory StudyApis(Dio dio) = _StudyApis;

  /// 学习园地首页数据
  @GET("/remote/biz/learn/public/index")
  Future<ApiClientResult<List<StudyResponse>>> getStudyData();

  /// 学习园地筛选列表
  @GET("/remote/biz/learn/public/filter/tag")
  Future<ApiClientResult<RecommendList>> getRecommendList({
    //  分页
    @Query("index") int? index,
    //  分页
    @Query("limit") int? limit,
    //  分类ID
    @Query("pid") int? pid,
    //  筛选标签
    @Query("tag") String? tag,
  });
}
