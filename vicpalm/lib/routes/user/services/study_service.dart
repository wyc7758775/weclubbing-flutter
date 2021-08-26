import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/study_center_response.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/study_repository.dart';

/// 学习园地数据层
mixin StudyService {
  /// 学习园地接口
  final _studyRepository = StudyRepository();

  Future<StudyCenterResponse> getStudyData() async {
    try {
      final _result = await _studyRepository.getStudyData();
    } catch (e) {
      Logger().debug('getStudyData', error: e);
    }
    return StudyCenterResponse();
  }
}
