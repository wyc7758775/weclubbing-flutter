import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/my_collection_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 收藏类型
enum CollectionType {
  /// 企业
  company,

  /// 商品
  event,

  /// 资讯
  article,

  /// 动态
  news,

  ///
}

/// 控制器
class UserCollectionController extends GetxController with UserService {
  /// 构造
  UserCollectionController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();

    initTempData();
  }

  /// typeIndex  0全部 1企业 2商品 3资讯
  final _typeIndex = 0.obs;

  /// typeIndex
  int get typeIndex => _typeIndex.value;

  /// typeIndex
  set typeIndex(int value) {
    _typeIndex(value);
  }

  ///
  final _dataList = <MyCollectionResponseList>[].obs;

  ///
  List<MyCollectionResponseList> get dataList => _dataList;

  ///
  set dataList(List<MyCollectionResponseList> value) {
    _dataList(value);
  }

  /// 是否管理
  final _isManager = false.obs;

  /// 是否管理
  bool get isManager => _isManager.value;

  /// 是否管理
  set isManager(bool value) {
    _isManager(value);
  }

  /// 搜索关键字
  final _keyword = ''.obs;

  /// 搜索关键字
  String get keyword => _keyword.value;

  /// 搜索关键字
  set keyword(String value) {
    _keyword(value);
  }

  /// 页码
  final _pageIndex = '1'.obs;

  /// 页码
  String get pageIndex => _pageIndex.value;

  /// 页码
  set pageIndex(String value) {
    _pageIndex(value);
  }

  ///初始化
  Future<void> initTempData() async {
    getCollectionList();
  }

  ///获取收藏列表
  Future<void> getCollectionList() async {
    switch (_typeIndex.value) {
      case 0:
        _dataList(await getCollection('', keyword, pageIndex, '10'));
        break;
      case 1:
        _dataList(await getCollection('company', keyword, pageIndex, '10'));
        break;
      case 2:
        _dataList(await getCollection('event', keyword, pageIndex, '10'));
        break;
      case 3:
        _dataList(await getCollection('news', keyword, pageIndex, '10'));
        break;
    }
  }

  ///删除收藏
  Future<void> delCollection(int index) async {
    // _dataList[index]
    print(_dataList[index].typeName);
    bool flag = false;
    switch (_dataList[index].type) {
      case 0:
        flag = await cancelCollection(
            _dataList[index].code!, CollectionType.company);
        break;
      case 1:
        flag = await cancelCollection(
            _dataList[index].code!, CollectionType.event);
        break;
      case 2:
        flag = await cancelCollection(
            _dataList[index].info!.id!, CollectionType.article);
        break;
      case 3:
        flag = await cancelCollection(
            _dataList[index].info!.id!, CollectionType.news);
        break;
    }
    if (flag) {
      DSToast.show(text: '删除成功');
      //删除成功读一次列表
      getCollectionList();
    }
  }
}
