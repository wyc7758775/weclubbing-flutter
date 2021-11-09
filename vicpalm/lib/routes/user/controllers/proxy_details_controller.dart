import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_lower_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_lower_team_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_merchant_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_team_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promote_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// create by 韦斌 on 2021/11/1 15:14
/// 说明: 代理人详情控制器
class ProxyDetailsController extends GetxController with PromoteService {
  /// 初始化
  ProxyDetailsController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 路由参数
  final info = (Get.arguments as Map<String, dynamic>).obs;

  /// 入驻企业刷新控制器
  final settledEnterpriseController =
      DSListController<GetUserMerchantListResponseData>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    getUserLowerInfos();
    getUserTagLists();
    getUserCityLists();
    getUserLowerTeamCounts();
    getUserMerchantCounts();
  }

  /// 一级下标
  final _firstIndex = 0.obs;

  /// 获取一级下标
  int get firstIndex => _firstIndex.value;

  /// 设置一级下标
  set firstIndex(int value) {
    _firstIndex(value);
  }

  /// 二级下标
  final _secondIndex = 0.obs;

  /// 获取二级下标
  int get secondIndex => _secondIndex.value;

  /// 设置二级下标
  set secondIndex(int value) {
    _secondIndex(value);
  }

  /// 时间下标
  final _timeCurrentIndex = 0.obs;

  /// 获取时间下标
  int get timeCurrentIndex => _timeCurrentIndex.value;

  /// 设置时间下标
  set timeCurrentIndex(int value) {
    _timeCurrentIndex(value);
  }

  /// 下级用户团队统计信息
  final _lowerInfo = GetUserLowerInfoResponseData().obs;

  /// 获取下级用户团队统计信息
  GetUserLowerInfoResponseData get lowerInfo => _lowerInfo.value;

  /// 设置下级用户团队统计信息
  set lowerInfo(GetUserLowerInfoResponseData value) {
    _lowerInfo(value);
  }

  /// 统计入驻商家
  final _userMerchantCount = 0.obs;

  /// 获取统计入驻商家
  int get userMerchantCount => _userMerchantCount.value;

  /// 设置统计入驻商家
  set userMerchantCount(int value) {
    _userMerchantCount(value);
  }

  /// 下级用户的团队数量(个人代理,推广员)
  final _userLowerTeamCount = 0.obs;

  /// 获取下级用户的团队数量(个人代理,推广员)
  int get userLowerTeamCount => _userLowerTeamCount.value;

  /// 设置下级用户的团队数量(个人代理,推广员)
  set userLowerTeamCount(int value) {
    _userLowerTeamCount(value);
  }

  /// 下级用户的团队数量(个人代理,推广员)
  final _userMerchantList = <GetUserMerchantListResponseData>[].obs;

  /// 获取下级用户的团队数量(个人代理,推广员)
  List<GetUserMerchantListResponseData> get userMerchantList =>
      _userMerchantList;

  /// 设置下级用户的团队数量(个人代理,推广员)
  set userMerchantList(List<GetUserMerchantListResponseData> value) {
    _userMerchantList(value);
  }

  /// 代理人详情-旗下推广员
  final _userLowerTeamList = <GetUserLowerTeamListResponseData>[].obs;

  /// 获取代理人详情-旗下推广员
  List<GetUserLowerTeamListResponseData> get userLowerTeamList =>
      _userLowerTeamList;

  /// 设置代理人详情-旗下推广员
  set userLowerTeamList(List<GetUserLowerTeamListResponseData> value) {
    _userLowerTeamList(value);
  }

  /// 筛选类型
  /// {
  ///   "value": "",
  ///    "params": "",
  ///  },
  final filterList = <dynamic>[
    {
      "dataList": <Map<String, dynamic>>[],
      "index": -1,
      "title": "推广的城市",
      "noTitle": "暂未有可选城市",
    },
    {
      "dataList": <Map<String, dynamic>>[],
      "index": -1,
      "title": "推广的分类",
      "noTitle": "暂未有可选分类",
    }
  ].obs;

  /// 筛选开始时间
  final _startDT = "".obs;

  /// 获取筛选开始时间
  String get startDT => _startDT.value;

  /// 设置开始时间
  set startDT(String value) {
    _startDT(value);
  }

  /// 筛选筛选结束时间
  final _endDT = "".obs;

  /// 获取筛选结束时间
  String get endDT => _endDT.value;

  /// 设置筛选结束时间
  set endDT(String value) {
    _endDT(value);
  }

  /// 处理重置
  void handleReset() {
    for (int i = 0; i < filterList.length; i++) {
      filterList[i]["index"] = -1;
      filterList.assignAll(filterList.toList());
    }
  }

  /// 修改数组下标
  void changeFilterTitle(int index, int sort) {
    filterList[index]["index"] = sort;
    filterList.assignAll(filterList.toList());
  }

  /// 获取下级用户团队统计信息
  Future<void> getUserLowerInfos() async {
    if ((_userController.userId ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return;
    }

    var item = GetUserTeamListResponseData();
    if (info["item"] != null) {
      item = info["item"] as GetUserTeamListResponseData;
    }

    if ((item.id ?? "").isEmpty) {
      DSToast.show(text: "下级id为空");
      return;
    }

    getUserLowerInfo(
      userId: _userController.userId!,
      lowerId: item.id!,
    ).then((value) {
      if (value != null) {
        _lowerInfo(value);
      }
    });
  }

  /// 获取用户已推广的城市
  Future<void> getUserCityLists() async {
    var item = GetUserTeamListResponseData();
    if (info["item"] != null) {
      item = info["item"] as GetUserTeamListResponseData;
    }

    if ((item.id ?? "").isEmpty) {
      DSToast.show(text: "下级id为空");
      return;
    }

    getUserCityList(userId: item.id!).then((value) {
      if (value != null) {
        final List<Map<String, String>> cityList = [];

        value.map((e) {
          final Map<String, String> cityMap = {};
          cityMap["value"] = e.name!;
          cityMap["params"] = e.id!;
          cityList.add(cityMap);
        }).toList();

        filterList[0]["dataList"] = cityList;
        filterList.assignAll(filterList.toList());
      }
    });
  }

  /// 获取用户推广的分类
  Future<void> getUserTagLists() async {
    var item = GetUserTeamListResponseData();
    if (info["item"] != null) {
      item = info["item"] as GetUserTeamListResponseData;
    }

    if ((item.id ?? "").isEmpty) {
      DSToast.show(text: "下级id为空");
      return;
    }

    getUserTagList(userId: item.id!).then((value) {
      if (value != null) {
        final List<Map<String, String>> tagList = [];

        value.map((e) {
          final Map<String, String> tagMap = {};
          tagMap["value"] = e.name!;
          tagMap["params"] = e.code!;
          tagList.add(tagMap);
        }).toList();

        filterList[1]["dataList"] = tagList;
        filterList.assignAll(filterList.toList());
      }
    });
  }

  /// 统计入驻商家
  Future<void> getUserMerchantCounts() async {
    var item = GetUserTeamListResponseData();
    if (info["item"] != null) {
      item = info["item"] as GetUserTeamListResponseData;
    }

    if ((item.id ?? "").isEmpty) {
      DSToast.show(text: "下级id为空");
      return;
    }

    getUserMerchantCount(userId: item.id!).then((value) {
      if (value != null) {
        _userMerchantCount(value);
      }
    });
  }

  /// 获取下级用户的团队数量(个人代理,推广员)
  Future<void> getUserLowerTeamCounts() async {
    if ((_userController.userId ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return;
    }

    var item = GetUserTeamListResponseData();
    if (info["item"] != null) {
      item = info["item"] as GetUserTeamListResponseData;
    }

    if ((item.id ?? "").isEmpty) {
      DSToast.show(text: "下级id为空");
      return;
    }
    getUserLowerTeamCount(
      userId: _userController.userId!,
      lowerId: item.id!,
    ).then((value) {
      if (value != null) {
        _userLowerTeamCount(value);
      }
    });
  }

  /// 处理参数问题
  String? handleParams({
    int index = 0,
  }) {
    if (filterList[index]["index"] == -1) {
      return "";
    }
    if (filterList[index]["dataList"][filterList[index]["index"]]["params"] !=
        "") {
      return filterList[index]["dataList"][filterList[index]["index"]]["params"]
          .toString();
    }

    return "";
  }

  /// 获取下级用户的团队数量(个人代理,推广员)
  Future<DSListRequestNetworkResult<GetUserMerchantListResponseData>>
      getUserMerchantLists(
    int page,
  ) async {
    var item = GetUserTeamListResponseData();
    if (info["item"] != null) {
      item = info["item"] as GetUserTeamListResponseData;
    }

    if ((item.id ?? "").isEmpty) {
      DSToast.show(text: "下级id为空");
      return DSListRequestNetworkResult(
        noMore: true,
        data: [],
      );
    }

    final int skip = (page - 1) * 20;

    final start = startDT.isNotEmpty
        ? DateTime.parse(startDT).format(format: "yyyyMMdd")
        : "";

    final end = endDT.isNotEmpty
        ? DateTime.parse(endDT).format(format: "yyyyMMdd")
        : "";

    handleParams();

    final result = await getUserMerchantList(
      skip: skip,
      limit: 20,
      userId: item.id!,
      startDT: start,
      endDT: end,
      merchantCityId: handleParams(index: 0),
      tagCode: handleParams(index: 1),
    );

    if (result != null) {
      if (page == 1) {
        userMerchantList.clear();
      }

      userMerchantList.addAll(result);

      return DSListRequestNetworkResult(
        noMore: result.isEmpty,
        data: result,
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }

  /// 获取下级用户的团队数量(个人代理,推广员)
  Future<DSListRequestNetworkResult<GetUserLowerTeamListResponseData>>
      getUserLowerTeamLists(
    int page,
  ) async {
    if ((_userController.userId ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return DSListRequestNetworkResult(
        noMore: true,
        data: [],
      );
    }

    var item = GetUserTeamListResponseData();
    if (info["item"] != null) {
      item = info["item"] as GetUserTeamListResponseData;
    }

    if ((item.id ?? "").isEmpty) {
      DSToast.show(text: "下级id为空");
      return DSListRequestNetworkResult(
        noMore: true,
        data: [],
      );
    }

    final int skip = (page - 1) * 20;

    final result = await getUserLowerTeamList(
      userId: _userController.userId!,
      lowerId: item.id!,
      skip: skip,
      limit: 20,
    );

    if (result != null) {
      if (page == 1) {
        userLowerTeamList.clear();
      }

      userLowerTeamList.addAll(result);

      return DSListRequestNetworkResult(
        noMore: result.isEmpty,
        data: result,
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }
}
