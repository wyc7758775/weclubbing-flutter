import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/recommend_list.dart';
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

  /// 举荐列表数据
  final _recommendList = <RecommendListList>[].obs;

  /// 举荐列表数据
  List<RecommendListList> get recommendList => _recommendList;

  /// 举荐列表数据
  set recommendList(List<RecommendListList> val) {
    _recommendList(val);
  }

  /// 翻页页码
  final _pageIndex = 1.obs;

  /// 翻页页码
  int get pageIndex => _pageIndex.value;

  /// 翻页页码
  set pageIndex(int val) {
    _pageIndex(val);
  }

  /// 初始化数据
  @override
  void onInit() {
    initData();
  }

  /// 初始化
  Future<void> initData() async {
    studyResponse = await getStudyData();
    final _result = await getRecommendList(
        pageIndex: 1, pageLimit: 10, pid: int.parse(studyResponse[2].id ?? ''));
    if (_result.xList != null) {
      recommendList.clear();
      recommendList.addAll(_result.xList!);
    }
  }
}
