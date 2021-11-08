import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/ds_listview.dart';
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
  final _tabIndex = 0.obs;

  /// tab索引
  int get tabIndex => _tabIndex.value;

  /// 页码
  final _page = 1.obs;

  /// 页码
  int get page => _page.value;

  ///刷新控制器
  final listController = DSListController<BrowseRecordsResponseList>();

  /// 页码
  set page(int value) {
    _page(value);
  }

  /// 刷新控制器
  // EasyRefreshController easyRefreshController = EasyRefreshController();
  EasyRefreshControllerEx easyRefreshController = EasyRefreshControllerEx();

  /// tab索引
  set tabIndex(int value) {
    _tabIndex(value);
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
  final _dataList = <BrowseRecordsResponseList>[].obs;

  ///浏览记录数据
  List<BrowseRecordsResponseList> get dataList => _dataList;

  ///浏览记录数据
  set dataList(List<BrowseRecordsResponseList> value) {
    _dataList(value);
  }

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

  /// 获取数据
  Future<void> getData() async {
    await getBrowseRecords(
        tabList.isEmpty ? 'all' : tabList[_tabIndex.value].code,
        page.toString());
  }

  ///获取全部收藏
  Future<void> getBrowseRecords(String? catalog, String pageIndex) async {
    if (catalog == null) {
      return;
    }
    getUserBrowseRecord(catalog, pageIndex).then((value) {
      if (pageIndex == "1") {
        _dataList.clear();
      }

      // _dataList.addAll(value.xList ?? []);

      if (value.count == _dataList.length) {
        easyRefreshController.finishLoad(noMore: true);
      } else {
        easyRefreshController.loadFinish(_dataList);
      }
    });
  }

  /// 清空用户浏览记录
  void delBrowseRecord() {
    clearUserBrowseRecord().then((value) {
      if (value) {
        DSToast.show(text: "清空浏览记录成功");
        listController.callRefresh();
      }
    });
  }

  ///获取全部收藏
  Future<BrowseRecordsResponseEntity> getBrowseRecord(
      String? catalog, String pageIndex) async {
    return await getUserBrowseRecord(catalog ?? "all", pageIndex);
  }
}
