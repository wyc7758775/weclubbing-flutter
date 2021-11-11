import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_merchant_bank_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/qualification_and_identity_certification_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_settlement_sum_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_manage_all_data_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_promoter_relation_merchant_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promote_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// create by 韦斌 on 2021/8/16 17:23
/// 说明: 我的推广-控制器
class PromoteController extends GetxController with PromoteService {
  /// 初始化
  PromoteController();

  ///
  late RxMap<String, String> info;

  /// 用户id
  final userId = Get.find<UserController>().userId;

  /// 收益提现刷新控制器
  EasyRefreshController incomeEasyRefresh = EasyRefreshController();

  /// 收益提现刷新控制器
  DSRefresherController incomeRefresher = DSRefresherController();

  /// 管理刷新控制器
  EasyRefreshController manageEasyRefresh = EasyRefreshController();

  /// 管理刷新控制器
  DSRefresherController manageRefresher = DSRefresherController();

  /// 列表刷新控制器
  final listController =
      DSListController<GetPromoterRelationMerchantListResponseData>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();

    if (Get.arguments is Map) {
      info = (Get.arguments as Map<String, String>).obs;

      if (info["currentIndex"] != null) {
        _currentIndex(int.parse(info["currentIndex"]!));
      }
    }

    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    // if (info["currentIndex"] != null &&
    //     (int.parse(info["currentIndex"]!)) == 0) {
    //   getSettlementSums();
    //   getCertification();
    // } else {
    //   getManageAllDatas();
    // }
    // // getSettlementSums();
    // // getCertification();
    // // getManageAllDatas();
    // await getData(isRefresh: true);
    Future.delayed(Duration.zero, () {
      incomeRequest();
      manageRequest();
    });
  }

  /// 收益提现请求数据
  Future<void> incomeRequest({bool? loading}) async {
    /// 获取用户金额
    await getSettlementSums(loading: loading);

    /// 获取认证数据
    await getCertification(loading: loading);
  }

  /// 推广管理请求数据
  Future<void> manageRequest() async {
    /// 获取推广管理的所有数据

    getManageData();

    /// 获取列表
    await getData(isRefresh: true);
  }

  /// 下标
  final _currentIndex = 0.obs;

  /// 外界获取下标
  int get currentIndex => _currentIndex.value;

  /// 外界设置下标
  set currentIndex(int value) {
    _currentIndex(value);
  }

  /// 推广管理-收入和企业数下标
  final _manageCurrentIndex = 0.obs;

  ///
  int get manageCurrentIndex => _manageCurrentIndex.value;

  ///
  set manageCurrentIndex(int value) {
    _manageCurrentIndex(value);
  }

  /// 时间下标
  final _timeCurrentIndex = 0.obs;

  /// 获取时间下标
  int get timeCurrentIndex => _timeCurrentIndex.value;

  /// 设置时间下标
  set timeCurrentIndex(int value) {
    _timeCurrentIndex(value);
  }

  /// 认证数据
  final _certification = QualificationAndIdentityCertificationEntity().obs;

  /// 获取认证数据
  QualificationAndIdentityCertificationEntity get certification =>
      _certification.value;

  /// 设置认证数据
  set certification(QualificationAndIdentityCertificationEntity value) {
    _certification(value);
  }

  /// 结算金额
  final _settlementSum = GetSettlementSumResponseData().obs;

  /// 获取结算金额
  GetSettlementSumResponseData get settlementSum => _settlementSum.value;

  /// 设置结算金额
  set settlementSum(GetSettlementSumResponseData value) {
    _settlementSum(value);
  }

  /// 对公银行卡数据
  final _merchantBankCard = GetMerchantBankCardResponseData().obs;

  /// 获取对公银行卡数据
  GetMerchantBankCardResponseData get merchantBankCard =>
      _merchantBankCard.value;

  /// 设置对公银行卡数据
  set merchantBankCard(GetMerchantBankCardResponseData value) {
    _merchantBankCard(value);
  }

  // /// 推广管理总数据
  // final _manageAllData = GetManageAllDataResponseEntity().obs;
  //
  // /// 获取推广管理总数据
  // GetManageAllDataResponseEntity get manageAllData => _manageAllData.value;
  //
  // /// 设置推广管理总数据
  // set manageAllData(GetManageAllDataResponseEntity value) {
  //   _manageAllData(value);
  // }

  /// *****************
  /// 推广管理
  /// *****************

  /// 是否筛选
  final _isFilter = false.obs;

  /// 获取是否筛选
  bool get isFilter => _isFilter.value;

  /// 设置是否筛选
  set isFilter(bool value) {
    _isFilter(value);
  }

  /// 获取我的个人代理信息
  final _agentPartnerStatus = GetAgentPartnerStatusResponseData().obs;

  ///
  GetAgentPartnerStatusResponseData get agentPartnerStatus =>
      _agentPartnerStatus.value;

  ///
  set agentPartnerStatus(GetAgentPartnerStatusResponseData value) {
    _agentPartnerStatus(value);
  }

  /// 获取用户统计信息
  final _promoterRelationUserInfo =
      GetPromoterRelationUserInfoResponseData().obs;

  ///
  GetPromoterRelationUserInfoResponseData get promoterRelationUserInfo =>
      _promoterRelationUserInfo.value;

  ///
  set promoterRelationUserInfo(GetPromoterRelationUserInfoResponseData value) {
    _promoterRelationUserInfo(value);
  }

  /// 获取用户已推广的分类
  final _promoterRelationMerchantCount = 0.obs;

  ///
  int get promoterRelationMerchantCount => _promoterRelationMerchantCount.value;

  ///
  set promoterRelationMerchantCount(int value) {
    _promoterRelationMerchantCount(value);
  }

  /// ********************
  /// 推广管理结束
  /// ********************

  /// 用户推广企业列表
  final _merchantList = <GetPromoterRelationMerchantListResponseData>[].obs;

  /// 获取用户推广企业列表
  List<GetPromoterRelationMerchantListResponseData> get merchantList =>
      _merchantList;

  /// 设置用户推广企业列表
  set merchantList(List<GetPromoterRelationMerchantListResponseData> value) {
    _merchantList(value);
  }

  /// 是否显示筛选栏
  final _isShowFilterBar = false.obs;

  /// 获取是否显示筛选栏
  bool get isShowFilterBar => _isShowFilterBar.value;

  /// 设置是否显示筛选栏
  set isShowFilterBar(bool value) {
    _isShowFilterBar(value);
  }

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

  /// 筛选是否已经更改
  final _isFilterChange = false.obs;

  /// 获取筛选是否已经更改
  bool get isFilterChange => _isFilterChange.value;

  /// 设置筛选是否已经更改
  set isFilterChange(bool value) {
    _isFilterChange(value);
  }

  /// 筛选类型
  final filterList = <dynamic>[
    {
      "dataList": [
        {
          "value": "",
          "params": "",
        },
      ],
      "index": -1,
      "title": "推广的城市",
      "noTitle": "暂未有可选城市",
    },
    {
      "dataList": [
        {
          "value": "",
          "params": "",
        },
      ],
      "index": -1,
      "title": "推广的分类",
      "noTitle": "暂未有可选分类",
    }
  ].obs;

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

  /// 获取认证数据
  Future<void> getCertification({bool? loading}) async {
    final result =
        await getQualificationAndIdentityCertification(loading: loading);

    if (result != null) {
      _certification(result);
    }
  }

  /// 获取用户金额
  Future<void> getSettlementSums({bool? loading}) async {
    final result = await getSettlementSum(loading: loading);

    if (result != null) {
      _settlementSum(result);
    }
  }

  /// 获取对公银行卡
  Future<bool> getMerchantBankCards() async {
    final result = await getMerchantBankCard();

    if (result != null) {
      _merchantBankCard(result);
      return true;
    }
    return false;
  }

  /// 已遗弃
  ///
  /// 获取管理总数据
  ///
  Future<void> getManageAllDatas() async {
    if (userId == null) {
      DSToast.show(text: "用户id为空!");
      return;
    }

    final List<Map<String, String>> cityList = [];
    final List<Map<String, String>> tagList = [];

    try {
      final result = await getManageAllData(userId: userId!);

      if (result != null) {
        // _manageAllData(result);

        /// 推广的城市
        if (result.promoterRelationCityList != null) {
          result.promoterRelationCityList?.map((e) {
            final Map<String, String> cityMap = {};
            cityMap["value"] = e.name!;
            cityMap["params"] = e.id!;
            cityList.add(cityMap);
          }).toList();
        }

        /// 推广分类
        if (result.promoterRelationTagList != null) {
          result.promoterRelationTagList?.map((e) {
            final Map<String, String> tagMap = {};
            tagMap["value"] = e.name!;
            tagMap["params"] = e.code!;
            tagList.add(tagMap);
          }).toList();
        }
        filterList[0]["dataList"] = cityList;
        filterList[1]["dataList"] = tagList;
        filterList.assignAll(filterList.toList());
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getManageAllDatas',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取我的个人代理信息
  Future<void> getAgentPartnerStatusInfo() async {
    if (userId == null) {
      DSToast.show(text: "用户id为空!");
      return;
    }

    getAgentPartnerStatus(
      userId: userId!,
    ).then((value) {
      if (value != null) {
        _agentPartnerStatus(value);
      }
    });
  }

  /// 获取推广人城市列表
  Future<void> getPromoterRelationCityLists() async {
    if (userId == null) {
      DSToast.show(text: "用户id为空!");
      return;
    }
    final List<Map<String, String>> cityList = [];

    getPromoterRelationCityList(
      userId: userId!,
    ).then((value) {
      if (value != null) {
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

  /// 获取用户统计信息
  Future<void> getPromoterRelationUserInfos() async {
    if (userId == null) {
      DSToast.show(text: "用户id为空!");
      return;
    }

    getPromoterRelationUserInfo(
      userId: userId!,
    ).then((value) {
      if (value != null) {
        _promoterRelationUserInfo(value);
      }
    });
  }

  /// 获取用户推广企业列表
  Future<void> getPromoterRelationTagLists() async {
    if (userId == null) {
      DSToast.show(text: "用户id为空!");
      return;
    }
    final List<Map<String, String>> tagList = [];

    getPromoterRelationTagList(
      userId: userId!,
    ).then((value) {
      if (value != null) {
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

  /// 获取用户已推广的分类
  Future<void> getPromoterRelationMerchantCounts() async {
    if (userId == null) {
      DSToast.show(text: "用户id为空!");
      return;
    }

    getPromoterRelationMerchantCount(
      userId: userId!,
    ).then((value) {
      if (value != null) {
        _promoterRelationMerchantCount(value);
      }
    });
  }

  /// 第二版推广管理请求数据
  Future<void> getManageData() async {
    getAgentPartnerStatusInfo();
    getPromoterRelationCityLists();
    getPromoterRelationUserInfos();
    getPromoterRelationTagLists();
    getPromoterRelationMerchantCounts();
  }

  /// 页码
  int pageIndex = 1;

  /// 刷新
  Future<bool> refreshs() async {
    await getData(isRefresh: true);
    _merchantList.clear();
    return true;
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

  /// 获取用户推广企业列表
  Future<void> getData({bool isRefresh = false}) async {
    if (userId == null) {
      DSToast.show(text: "用户id为空!");
      return;
    }
    if (isRefresh) {
      pageIndex = 1;
    } else {
      pageIndex++;
    }

    print(
        'print 18:02: ${startDT.isNotEmpty ? DateTime.parse(startDT).format(format: "yyyyMMdd") : ""}');

    const int limit = 20;
    final int skip = (pageIndex - 1) * limit;

    getPromoterRelationMerchantList(
      limit: limit,
      skip: skip,
      userId: userId!,
      startDT: startDT.isNotEmpty
          ? DateTime.parse(startDT).format(format: "yyyyMMdd")
          : "",
      endDT: endDT.isNotEmpty
          ? DateTime.parse(endDT).format(format: "yyyyMMdd")
          : "",
      merchantCityId: handleParams(index: 0),
      tagCode: handleParams(index: 1),
    ).then((value) {
      if (value != null) {
        _merchantList.addAll(value);
      }
    });
  }

  /// 获取用户推广企业列表
  Future<
      DSListRequestNetworkResult<
          GetPromoterRelationMerchantListResponseData>> getDatas(
    int page,
  ) async {
    if (userId == null) {
      DSToast.show(text: "用户id为空!");
      return DSListRequestNetworkResult(
        noMore: true,
        data: [],
      );
    }

    print(
        'print 18:02: ${startDT.isNotEmpty ? DateTime.parse(startDT).format(format: "yyyyMMdd") : ""}');

    const int limit = 20;
    final int skip = (page - 1) * limit;

    final _result = await getPromoterRelationMerchantList(
      limit: limit,
      skip: skip,
      userId: userId!,
      startDT: startDT.isNotEmpty
          ? DateTime.parse(startDT).format(format: "yyyyMMdd")
          : "",
      endDT: endDT.isNotEmpty
          ? DateTime.parse(endDT).format(format: "yyyyMMdd")
          : "",
      // merchantCityId: handleParams(index: 0),
      // tagCode: handleParams(index: 1),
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

  /// 审核状态
  Widget approvalStatusView({
    required int status,
  }) {
    var text = "未认证";
    var textColor = Colors.black;
    var bgColors = DSColors.white;

    if (status == 0) {
      text = '审核不通过';
      textColor = DSColors.color_FF3B30;
      bgColors = const Color(0xE0EFFF);
    } else if (status == 1) {
      text = '审核中';
      textColor = DSColors.color_FF3B30;
      bgColors = DSColors.white;
    } else if (status == 2) {
      text = "已认证";
      textColor = DSColors.color_2F95FB;
      bgColors = DSColors.white;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 5,
      ),
      decoration: BoxDecoration(
        color: bgColors,
        borderRadius: BorderRadius.circular(10),
      ),
      child: DSText(
        data: text,
        style: TextStyle(
          fontSize: 10,
          color: textColor,
        ),
      ),
    );
  }
}
