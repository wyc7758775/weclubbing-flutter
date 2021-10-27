import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/browse_records_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/tag_tree_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 控制器
class BrowseRecordsController extends GetxController with UserService {
  /// 构造
  BrowseRecordsController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    //初始化列表
    // getBrowseRecord('all', '1');
  }

  /// tab索引
  final _tabIndex = 99.obs;

  /// tab索引
  int get tabIndex => _tabIndex.value;

  /// 页码
  final _page = 1.obs;

  /// 页码
  int get page => _page.value;

  ///刷新控制器
  final DSListController<BrowseRecordsResponseList> listController =
      DSListController<BrowseRecordsResponseList>();

  /// 页码
  set page(int value) {
    _page(value);
  }

  /// 刷新控制器
  // EasyRefreshController easyRefreshController = EasyRefreshController();
  // EasyRefreshControllerEx easyRefreshController = EasyRefreshControllerEx();

  /// tab索引
  set tabIndex(int value) {
    _tabIndex(value);
    _page(1);
    // dataList.clear();
    // getBrowseRecord(tabList[value].code, page.toString());
    // getData(page);
    listController.callRefresh();
  }

  ///tabList
  final _tabList = <TagTreeSubs>[].obs;

  ///
  List<TagTreeSubs> get tabList => _tabList;

  ///
  set tabList(List<TagTreeSubs> value) {
    _tabList(value);
  }

  ///浏览记录数据
  // final _dataList = <BrowseRecordsResponseList>[].obs;
  //
  // ///浏览记录数据
  // List<BrowseRecordsResponseList> get dataList => _dataList;
  //
  // ///浏览记录数据
  // set dataList(List<BrowseRecordsResponseList> value) {
  //   _dataList(value);
  // }

  ///初始化标签树
  Future<void> initTagTree() async {
    _tabList.clear();
    final _tagTreeEntity = await getTag('productBrowsingHistory');
    final list = _tagTreeEntity.subs ?? [];
    for (final tag in list) {
      if (tag.code != "official") {
        _tabList.add(tag);
      }
    }
    final TagTreeSubs tagTreeSubs = TagTreeSubs();
    tagTreeSubs.name = "全部";
    tagTreeSubs.code = "all";
    _tabList.insert(0, tagTreeSubs);
  }

  /*
  /// 获取数据
  Future<void> getData() async {
    await getBrowseRecord(
        tabList.isEmpty ? 'all' : tabList[_tabIndex.value].code,
        page.toString());
  }

  ///获取全部收藏
  Future<void> getBrowseRecord(String? catalog, String pageIndex) async {
    if (catalog == null) {
      return;
    }
    if (pageIndex == "1") {
      _dataList.clear();
    }
    getUserBrowseRecord(catalog, pageIndex).then((value) {
      _dataList.addAll(value.xList);
      if (value.count == _dataList.length) {
        easyRefreshController.finishLoad(noMore: true);
      }
    });
  }

   */

  /// 清空用户浏览记录
  void delBrowseRecord() {
    clearUserBrowseRecord().then((value) {
      if (value) {
        DSToast.show(text: "清空浏览记录成功");
        listController.callRefresh();
      }
    });
  }

  /// 获取浏览记录
  Future<DSListRequestNetworkResult<BrowseRecordsResponseList>> getData(
      int page) async {
    // final List<BrowseRecordsResponseList> data = [];

    final result = await getUserBrowseRecord(
        tabIndex == 99 ? "all" : tabList[_tabIndex.value].code!,
        page.toString());

    // data.addAll(result.xList ?? []);

    return DSListRequestNetworkResult<BrowseRecordsResponseList>(
      noMore: result.xList == null || result.xList!.isEmpty,
      data: result.xList,
    );
  }
}
