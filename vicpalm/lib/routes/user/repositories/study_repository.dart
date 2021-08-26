import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/study_center_response.dart';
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
  @GET("/remote/biz/learn/public/web/index")
  Future<ApiClientResult<StudyCenterResponse>> getStudyData();
}
