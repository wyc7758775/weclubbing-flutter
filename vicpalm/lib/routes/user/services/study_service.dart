import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/study_response.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/study_repository.dart';

/// 学习园地数据层
mixin StudyService {
  /// 学习园地接口
  final _studyRepository = StudyRepository();

  /// 获取学习园地首页数据
  Future<List<StudyResponse>> getStudyData() async {
    late ApiClientResult<List<StudyResponse>> _result;
    try {
      _result = await _studyRepository.getStudyData();
    } catch (e) {
      Logger().debug(e.toString());
    }
    if (_result.result && _result.data != null) {
      return _result.data!;
    } else {
      return [];
    }
  }
}
