import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/search/get_address_book_search_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/search_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class AddressBookSearchController extends GetxController with SearchService {
  /// 初始化
  AddressBookSearchController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 名片列表DSList控制器
  final getSearchController = DSRefresherController();

  /// 搜索结果列表
  final _searchList = <GetAddressBookSearchData>[].obs;

  /// 获取搜索结果列表
  List<GetAddressBookSearchData> get searchList => _searchList;

  /// 设置搜索结果列表
  set searchList(List<GetAddressBookSearchData> value) {
    _searchList(value);
  }

  /// 搜索内容
  final _keyword = "".obs;

  /// 获取搜索内容
  String get keyword => _keyword.value;

  /// 设置搜索内容
  set keyword(String value) {
    _keyword(value);
  }

  /// 获取名片列表
  Future<void> getAddressBookSearchResult() async {
    final result = await getAddressBookSearch(
      type: "clerk",
      filter: keyword,
      loading: false,
    );

    if (result != null) {
      _searchList.clear();
      _searchList(result);
    }
  }
}
