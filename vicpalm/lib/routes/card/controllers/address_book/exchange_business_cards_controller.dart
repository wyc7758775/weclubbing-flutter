import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_apply_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/address_book_service.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';

/// 控制器
class ExchangeBusinessCardsController extends GetxController with AddressBook {
  /// 初始化
  ExchangeBusinessCardsController();

  /// 刷新控制器
  EasyRefreshController easyRefreshController = EasyRefreshController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 名片交换数据源
  final _dataList = <GetApplyListResponseData>[].obs;

  /// 获取数据源
  List<GetApplyListResponseData> get dataList => _dataList;

  /// 设置数据源
  set dataList(List<GetApplyListResponseData> value) {
    _dataList(value);
  }

  /// 页码
  int pageIndex = 1;

  /// 获取数据
  Future<void> getApplyLists() async {
    const int limit = 20;
    getApplyList(
      orderBy: 'desc',
      orderValue: 'time',
      index: pageIndex.toString(),
      limit: limit.toString(),
    ).then((value) {
      if (pageIndex == 1) {
        _dataList.clear();
        if (value.isNotEmpty) {}
      }
      _dataList.addAll(value);
      if (value.isEmpty || value.length < limit * pageIndex) {
        easyRefreshController.finishLoad(noMore: true);
      }
    });
  }

  @override
  void dispose() {
    easyRefreshController.dispose();
    super.dispose();
  }
}
