import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/benchmark_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/services/benchmarking_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/tag_tree_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';

///标杆商家控制器
class BenchmarkController extends GetxController
    with UserService, BenchmarkingService {
  ///构造
  BenchmarkController();

  /// tab数据
  final _tabList = <TagTreeSubs>[].obs;

  /// tab数据
  List<TagTreeSubs> get tabList => _tabList;

  /// tab数据
  set tabList(List<TagTreeSubs> value) {
    _tabList(value);
  }

  /// 标杆企业数据
  final _dataList = <BenchmarkEntity>[].obs;

  /// 标杆企业数据
  List<BenchmarkEntity> get dataList => _dataList;

  /// 标杆企业数据
  set dataList(List<BenchmarkEntity> value) {
    _dataList(value);
  }

  /// 初始化
  Future<void> init() async {
    //初始化标签树
    final tagTreeEntity = await getTag('benchmarkingMerchant');
    _tabList(tagTreeEntity.subs);
    final all = TagTreeSubs();
    all.name = '全部';
    _tabList.insert(0, all);

    _dataList(await getBenchmark());
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }
}
