import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/freight_api.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/usage_info.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

///收益相关服务
mixin FreightService {
  ///  用户信息
  final _userInfo = UserController();

  ///  添加/修改运费模板
  /// wzj 2021/10/9 10:58
  ///
  /// 参数：
  ///
  /// * [name] 类型: [String], 必填 模板名称
  /// * [sourceProvinceCode] 类型: [String], 必填 发货省份code
  /// * [sourceCityCode] 类型: [String], 必填 发货城市code
  /// * [sourceAreaCode] 类型: [String], 必填 发货区code
  /// * [chargeType] 类型: [String], 类型 2计件 1计重
  /// * [freeShippAreaList] 类型: [String], 选填 包邮地址列表
  /// * [notlogisticAreaList] 类型: [String], 选填 不配送地址列表
  /// * [payAreaList] 类型: [String],选填 用户付邮费地址列表
  /// * [sourceAddress] 类型: [String], 选填 发货详细地址
  /// * [code] 类型: [String], 选填 模板code 编辑时传
  ///
  ///
  /// 结果：
  ///
  Future<bool> addTemplate({
    required String name,
    required String sourceProvinceCode,
    required String sourceCityCode,
    required String sourceAreaCode,
    required String chargeType,
    String? freeShippAreaList,
    String? notlogisticAreaList,
    String? payAreaList,
    String? sourceAddress,
    String? code,
  }) async {
    try {
      if (_userInfo.userInfo.merchantCode != null) {
        final param = {
          'name': name,
          'storeCode': _userInfo.userInfo.merchantCode!,
          'sourceProvinceCode': sourceProvinceCode,
          'sourceCityCode': sourceCityCode,
          'sourceAreaCode': sourceAreaCode,
          'chargeType': chargeType,
          'sourceAddress': sourceAddress,
          'freeShippAreaList': freeShippAreaList,
          'notlogisticAreaList': notlogisticAreaList,
          'payAreaList': payAreaList,
        };

        if (code != null) {
          param.addAll({'code': code});
          final _result = await ApiClient().postResult<dynamic>(
              path: FreightApi.updateFreight, query: param);
          return _result.result;
        } else {
          final _result = await ApiClient()
              .postResult<dynamic>(path: FreightApi.addFreight, query: param);
          return _result.result;
        }
      } else {
        DSToast.show(text: '商家信息为空');
      }
    } catch (e) {
      Logger().debug("addTemplate", error: e);
    }
    return false;
  }

  /// 删除运费模板前查询受影响的货源数量
  /// wzj 2021/9/30 11:36
  ///
  /// 参数：
  ///
  /// * [logistictempCode] 类型: [String], 必填 物流模板编号
  ///
  /// 结果：
  ///
  /// * [int] - 受影响的货源数量
  ///
  Future<int> delFreightBefore({required String logsTicTempCode}) async {
    try {
      final _result = await ApiClient().getResult<int>(
        path: FreightApi.beforeDelFreight,
        query: <String, dynamic>{'logistictempCode': logsTicTempCode},
        showLoading: true,
      );
      return _result.data ?? 0;
    } on Exception catch (e) {
      Logger().debug("delFreightBefore", error: e);
    }
    return 0;
  }

  /// 删除运费模板
  /// wzj 2021/9/30 11:36
  ///
  /// 参数：
  ///
  /// * [logistictempCode] 类型: [String], 必填 物流模板编号
  ///
  /// 结果：
  ///
  /// * [String] - 完成信息
  ///
  Future<String?> delFreight({required String logsTicTempCode}) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: FreightApi.delete,
        query: <String, dynamic>{'logistictempCode': logsTicTempCode},
        showLoading: true,
      );
      return _result.message;
    } on Exception catch (e) {
      Logger().debug("delFreight", error: e);
    }
  }

  /// 查询物流模板相关商品
  /// wzj 2021/10/11 19:13
  ///
  /// 参数：
  ///
  /// * [logistictempCode] 类型: [String], 必填 物流模板code
  ///
  /// 结果：
  ///
  /// * [UsageInfo] - 如果为null则返回空的实体
  ///
  Future<ApiClientResult?> getUsage(
      {required String logistictempCode,
      int? pageIndex,
      int? pageLimit}) async {
    if (_userInfo.userInfo.merchantCode != null) {
      var params = {
        'logistictempCode': logistictempCode,
        'pageIndex': pageIndex ?? 1,
        'pageLimit': pageLimit ?? 10,
        'sourceTypes': json.encode(['self_sell', 'agent']),
        'storeCode': _userInfo.userInfo.merchantCode,
        'statuses': json.encode([1, 2, 4]),
      };
      try {
        final result = await ApiClient()
            .getResult<dynamic>(path: FreightApi.storePage, query: params);
        return result;
      } on Exception catch (e) {
        Logger().debug("getUsage", error: e);
      }
    }
  }

  Future<FerightEntity> getFreightList({int? index}) async {
    if (_userInfo.userInfo.merchantCode != null) {
      var params = {
        'index': index,
        'storeCode': _userInfo.userInfo.merchantCode,
      };
      final result = await HttpControl()
          .get<FerightEntity>('/order/logisticstemple/page', data: params);
      return result ?? FerightEntity();
    }
    return FerightEntity();
  }
  // ignore: public_member_api_docs
  // Future<FerightEntity> getFreightList({
  //   int? index,
  // }) async {
  //   FerightEntity _ferightEntity = FerightEntity();
  //   try {
  //     final _result = await _freightRepository.getFreightList(
  //       index: index ?? 1,
  //       storeCode: _userInfo.userInfo.merchantCode!,
  //     );
  //     if (_result.result && _result.data != null) {
  //       _ferightEntity = _result.data!;
  //     }
  //   } catch (e) {
  //     Logger().debug(
  //       'FerightEbtity',
  //       error: e,
  //     );
  //   }
  //   return _ferightEntity;
  // }

  /// 根据商品物流模板ID，获取物流模板详情
  Future<FerightEbtityList> getFreightDetailsService(
      {required String code}) async {
    try {
      final result = await ApiClient().getResult<FerightEbtityList>(
          path: FreightApi.logisticsTempleInfo,
          query: <String, String>{"code": code});
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("getFreightDetails", error: e);
    }
    return FerightEbtityList();
  }

  /// 根据商品物流模板ID，获取物流模板详情
  Future<FerightEbtityList> getFreightProDetailsService(
      String productCode, String provinceCodes) async {
    try {
      final result = await ApiClient().getResult<FerightEbtityList>(
          path: FreightApi.logisticsProTempleInfo,
          query: <String, String>{
            "productCode": productCode,
            "provinceCodes": provinceCodes
          });
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("getFreightDetails", error: e);
    }
    return FerightEbtityList();
  }
}
