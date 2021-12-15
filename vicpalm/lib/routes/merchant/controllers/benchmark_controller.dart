import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/city_choose/city_choose_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/benchmark_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/services/benchmarking_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/tag_tree_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///标杆商家控制器
class BenchmarkController extends GetxController
    with UserService, BenchmarkingService {
  ///构造
  BenchmarkController();

  ///  城市控制器
  final cityController = Get.find<CityChooseController>();

  ///  企业类型
  var merchantType = [
    '365',
    '365store',
    'official',
    'merchant',
    'channel',
    'channelPro',
    'ultimate',
    'mainStore',
    'branchStore',
  ];

  /// tab数据
  final _tabList = <TagTreeSubs>[].obs;

  /// tab数据
  List<TagTreeSubs> get tabList => _tabList;

  /// tab数据
  set tabList(List<TagTreeSubs> value) {
    _tabList(value);
  }

  /// 标签索引
  final _tabIndex = 0.obs;

  /// 标签索引
  int get tabIndex => _tabIndex.value;

  /// 标签索引
  set tabIndex(int value) {
    _tabIndex(value);
    pageIndex = 1;
  }

  /// 页码
  int pageIndex = 1;

  /// 排序
  final _sortIndex = 0.obs;

  /// 排序
  int get sortIndex => _sortIndex.value;

  /// 排序
  set sortIndex(int value) {
    _sortIndex(value);
    pageIndex = 1;
  }

  ///关键词
  final _keyword = ''.obs;

  ///关键词
  String get keyword => _keyword.value;

  ///关键词
  set keyword(String val) {
    _keyword(val);
  }

  /// 标杆企业数据
  final _dataList = <BenchmarkEntity>[].obs;

  /// 标杆企业数据
  List<BenchmarkEntity> get dataList => _dataList;

  /// 标杆企业数据
  set dataList(List<BenchmarkEntity> value) {
    _dataList(value);
  }

  ///  按钮的字
  final btText = '去入驻/升级'.obs;

  /// 初始化
  Future<void> init() async {
    //初始化标签树
    final tagTreeEntity = await getTag('benchmarkingMerchant');
    _tabList(tagTreeEntity.subs);
    final all = TagTreeSubs();
    all.name = '全部';
    _tabList.insert(0, all);

    _dataList(await getBenchmark());

    ///
    final userController = Get.find<UserController>();
    final merchantInfo = await userController.getMerchantInfo();
    final status = merchantInfo?.status;
    if (merchantType.contains(merchantInfo?.merchantType) &&
        (status == 1 || status == 2 || status == 3 || status == 4)) {
      if (userController.userInfo.myMerchant?.upgradeAble ?? false) {
        btText("去入驻/升级");
      } else {
        btText("企业续费");
      }
    }
  }

  /// 获取数据
  Future<void> getData() async {
    _dataList.clear();
    final cancel = DSToast.show(type: DSToastType.loading, text: '加载中');
    if (tabIndex == 0) {
      _dataList(await getBenchmark(
          sort: sortIndex,
          keyword: keyword,
          cityID: cityController.selectCity.id));
    } else {
      _dataList(await getBenchmark(
          sort: sortIndex,
          keyword: keyword,
          tagCode: tabList[tabIndex].code,
          cityID: cityController.selectCity.id));
    }
    await cancel();
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }
}
