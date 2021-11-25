import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_clerk_book_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_tag_code_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/address_book_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class AddressBookController extends GetxController with AddressBook {
  /// 初始化
  AddressBookController();

  /// 用户详情
  UserInfoResponseData get userInfo => Get.find<UserController>().userInfo;

  /// 刷新控制器
  EasyRefreshController easyRefreshController = EasyRefreshController();

  /// 浏览名片
  final clerkBookController = DSListController<GetClerkBookResponseData>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// tab下标
  final _tabIndex = 0.obs;

  /// 获取tab下标
  int get tabIndex => _tabIndex.value;

  /// 设置tab下标
  set tabIndex(int value) {
    _tabIndex(value);
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 现在的下标
  final _currentFilterIndex = 0.obs;

  /// 外部获取下标
  int get currentFilterIndex => _currentFilterIndex.value;

  /// 外部设置下标
  set currentFilterIndex(int value) {
    _currentFilterIndex(value);
  }

  /// 通讯录中的行业类别
  final _tagCodeList = <GetTagCodeResponseData>[].obs;

  /// 获取通讯录中的行业类别
  List<GetTagCodeResponseData> get tagCodeList => _tagCodeList;

  /// 设置通讯录中的行业类别
  set tagCodeList(List<GetTagCodeResponseData> value) {
    _tagCodeList(value);
  }

  /// 排序
  List filterList = <dynamic>[
    {
      "dataList": [
        {"value": "名称排序", "params": "name"},
        {"value": "名称排序", "params": "name"}
      ],
      "index": 0
    },
    {
      "dataList": [
        {"value": "收藏时间", "params": "time"},
        {"value": "收藏时间", "params": "time"}
      ],
      "index": 0
    }
  ].obs;

  /// 处理筛选条件
  void handleFilterListIndex(int current, int sort) {
    filterList[current]["index"] = sort;
    filterList.assignAll(filterList.toList()); // 不添加这句数组不刷新
  }

  /// 提取参数
  String handleExtractParameters({
    required List list,
    required int index,
  }) {
    return list[index]["index"] == -1
        ? ""
        : list[index]["dataList"][list[index]["index"]]["params"].toString();
  }

  /// 获取收藏夹,通讯录中的行业类别
  Future<void> getTagCodeLists() async {
    if (userInfo.id == null) {
      DSToast.show(text: "用户id为空");
    }
    getTagCodeList(userId: userInfo.id!).then((value) {
      if (value != null) {
        _tagCodeList.clear();
        _tagCodeList.addAll(value);
      }
    });
  }

  /// 获取我的名片收藏列表
  Future<DSListRequestNetworkResult<GetClerkBookResponseData>>
      getClerkBookListNew(int page) async {
    final tagCode =
        tagCodeList.isNotEmpty ? tagCodeList[tabIndex].code : "other";

    if (tagCode == null) {
      return DSListRequestNetworkResult(
        noMore: true,
        data: [],
      );
    }

    final _result = await getClerkBookList(
      index: page.toString(),
      limit: "20",
      orderBy: (filterList[currentFilterIndex]["index"] as int) == 0
          ? "desc"
          : "asc",
      orderValue: handleExtractParameters(
        list: filterList,
        index: currentFilterIndex,
      ),
      tagCode: tagCode,
    );

    if (_result != null) {
      return DSListRequestNetworkResult(
        noMore: _result.isEmpty,
        data: _result,
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }
}
