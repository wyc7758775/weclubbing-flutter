import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/models/check_in_fee_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/models/check_in_service_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/repositories/check_in_fee_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/repositories/check_in_service_repository.dart';

/// 数据层服务
mixin CheckInService {
  /// 请求
  final _checkInFeeRepository = CheckInFeeRepository();
  final _checkInServiceRepository = CheckInServiceRepository();

  /// 入驻费用列表
  List<CheckInFeeListEntity> get checkInFeeList => _checkInFeeList.toList();
  final _checkInFeeList =
      (const ApiClientResult<List<CheckInFeeListEntity>>().dataFromCache(
                cacheKey: CheckInCacheKeys.checkInFeeListCacheKey,
                shouldAddUserIdPrefix: true,
              ) ??
              <CheckInFeeListEntity>[])
          .obs;

  /// 获取入驻费用列表
  Future<bool> getCheckInFeeList({CheckInFeeListEntity? request}) async {
    try {
      final _result = await _checkInFeeRepository.getCheckInFeeList();
      if (_result.isDataValid && _result.data!.isNotEmpty) {
        // 更新
        _checkInFeeList.assignAll(_result.data!);
        // 缓存
        _result.toCache(
          cacheKey: CheckInCacheKeys.checkInFeeListCacheKey,
          shouldAddUserIdPrefix: true,
        );
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCheckInFeeList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 入驻类型选择页面增值服务列表，只拿公域流量的增值服务
  List<CheckInServiceListEntity> get serviceCheckInSelectList {
    final List<CheckInServiceListEntity> checkInSelectList = [];
    final List<CheckInServiceListEntity> serviceList = _serviceList.toList();
    for (int i = 0; i < serviceList.length; i++) {
      final CheckInServiceListEntity item = serviceList[i];
      //公域流量
      if (item.code == 'merchant.public.flow') {
        checkInSelectList.add(item);
        break;
      }
    }
    return checkInSelectList;
  }

  final _serviceList = <CheckInServiceListEntity>[].obs;

  /// 获取增值服务列表
  Future<bool> getServiceList({CheckInServiceListEntity? request}) async {
    try {
      final _result =
          await _checkInServiceRepository.getServiceList('merchant');
      if (_result.isDataValid && _result.data!.isNotEmpty) {
        // 更新
        _serviceList.assignAll(_result.data!);
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getServiceList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
}
