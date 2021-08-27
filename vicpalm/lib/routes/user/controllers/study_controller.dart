import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/study_response.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/study_service.dart';

/// 学习园地控制器
class StudyController extends GetxController with StudyService {
  /// 学习园地数据
  final _studyResponse = <StudyResponse>[].obs;

  /// 学习园地数据
  List<StudyResponse> get studyResponse => _studyResponse;

  /// 学习园地数据
  set studyResponse(List<StudyResponse> val) {
    _studyResponse(val);
  }

  /// 初始化数据
  @override
  void onInit() {
    initData();
  }

  /// 初始化
  Future<void> initData() async {
    studyResponse = await getStudyData();
  }
}
