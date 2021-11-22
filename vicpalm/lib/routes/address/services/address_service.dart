import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:dio/dio.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 数据层服务
mixin AddressService {
  final _cityList = <City>[].obs;

  /// 选择城市的城市列表
  List<City> get cityList => _cityList.toList();

  /// 获取城市列表
  Future<bool> getCityList() async {
    try {
      final _result = await ApiClient().getResult<List<City>>(
          path: AddressApi.cityList, query: <String, String>{'pcode': '01'});
      if (_result.result && _result.data != null) {
        _cityList.assignAll(_result.data!);
        cacheAdvertList(_result);
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCityList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 缓存城市列表
  bool cacheAdvertList(ApiClientResult<List<City>> result) {
    try {
      return MMKVStorage()
          .setString(AddressCacheKeys.cityListCacheKey, json.encode(result));
    } catch (error, stackTrace) {
      Logger().debug(
        'cacheAdvertList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取缓存的选择城市城市列表
  List<City>? getCachedCityList() {
    ApiClientResult<List<City>>? _result;
    try {
      final jsonString =
          MMKVStorage().getString(AddressCacheKeys.cityListCacheKey);
      if (jsonString != null) {
        _result = ApiClientResult<List<City>>.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }
      if (_result != null && _result.isDataValid && _result.data!.isNotEmpty) {
        _cityList.assignAll(_result.data!);
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCachedCityList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _result?.data;
  }

  /// 清除缓存的首页广告列表
  bool clearCachedCityList() {
    try {
      MMKVStorage().removeValue(AddressCacheKeys.cityListCacheKey);
      return true;
    } catch (error, stackTrace) {
      Logger().debug(
        'clearCachedCityList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取客户地址列表
  /// wzj 2021/10/22 16:33
  ///
  /// 参数：
  ///
  ///
  /// 结果：
  ///
  /// * [List] - List<CustomerAddress>如果为null则返回空的列表
  ///
  Future<List<CustomerAddress>> getCustomerAddressList() async {
    final List<CustomerAddress> addressList = [];
    try {
      final _result = await ApiClient()
          .getResult<List<CustomerAddress>>(path: AddressApi.addressList);
      addressList.addAll(_result.data ?? []);
    } catch (e) {
      e.printError();
    }
    return addressList;
  }

  /// 删除客户地址
  /// wzj 2021/10/22 16:33
  ///
  /// 参数：
  ///
  /// * [id] 类型: [String], 必填 地址ID
  ///
  /// 结果：
  ///
  /// * [bool] - 是否成功
  ///
  Future<bool> delCustomerAddress({required String id}) async {
    var result = const ApiClientResult<dynamic>();
    try {
      result = await ApiClient().postResult<dynamic>(
          path: AddressApi.addressDel, query: <String, String>{"id": id});
    } catch (e) {
      e.printError();
    }
    return result.result;
  }

  /// 添加、编辑客户地址
  /// wzj 2021/10/22 16:31
  ///
  /// 参数：
  ///
  /// * [customerAddress] 类型: [CustomerAddress], 必填 客户地址实体类
  ///
  /// 结果：
  ///
  /// * [ApiClientResult] - 如果为null则返回空的实体
  ///
  Future<ApiClientResult> addCustomerAddress(
      {required CustomerAddress customerAddress}) async {
    final result = await ApiClient().postResult<dynamic>(
        path: AddressApi.saveAddress,
        query: customerAddress.toJson(),
        showLoading: true);
    return result;
  }

  ///  wzj 2021/9/6 15:47
  ///  获取城市选择器三级列表
  Future<List<DSPickerCascadeDataItem>> getCityChildren() async {
    final List<DSPickerCascadeDataItem> date = <DSPickerCascadeDataItem>[];
    ApiClientResult<List<City>>? result;
    try {
      // 有缓存读缓存
      final jsonString =
          MMKVStorage().getString(AddressCacheKeys.cityLevelThirdKey);
      if (jsonString != null) {
        result = ApiClientResult<List<City>>.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }
      //没有缓存读接口
      if (result == null || result.data!.isEmpty) {
        result = await ApiClient().getResult<List<City>>(
            options: Options(receiveTimeout: 10000),
            path: AddressApi.provinceChildren,
            query: <String, String>{'pcode': '01'});
      }
      //然后存到缓存中
      MMKVStorage().setString(
          AddressCacheKeys.cityLevelThirdKey, json.encode(result.toJson()));
      // 处理数据
      if (result.data != null && result.result) {
        //  1级目录 省 如果pcodeStr==01则是省
        for (final list in result.data!) {
          if (list.pcodeStr == "01") {
            date.add(DSPickerCascadeDataItem(
                name: list.name ?? "", value: list.code ?? ""));
          }
        }
        //  二级目录  市 如果pcodeStr==省的code则是市
        for (int i = 0; i < date.length; i++) {
          List<DSPickerCascadeDataItem> temp = <DSPickerCascadeDataItem>[];
          for (final list in result.data!) {
            if (list.pcodeStr == date[i].value) {
              temp.add(DSPickerCascadeDataItem(
                  name: list.name ?? "", value: list.code ?? ""));
            }
          }
          if (temp.isNotEmpty) {
            date[i].children = temp;
            temp = [];
          }
        }
        //  三级目录  区、县 如果pcodeStr==市的code则是区、县
        for (int i = 0; i < date.length; i++) {
          if (date[i].children != null) {
            for (int j = 0; j < date[i].children!.length; j++) {
              List<DSPickerCascadeDataItem> temp = <DSPickerCascadeDataItem>[];
              for (final list in result.data!) {
                if (list.pcodeStr == date[i].children![j].value) {
                  temp.add(DSPickerCascadeDataItem(
                      name: list.name ?? "", value: list.code ?? ""));
                }
              }
              if (temp.isNotEmpty) {
                date[i].children![j].children = temp;
                temp = [];
              }
            }
          }
        }
      }
    } catch (e) {
      Logger().debug("getCityChildren", error: e);
    }
    return date;
  }

  // ///  wzj 2021/9/6 15:47
  // ///  获取城市选择器三级列表
  // Future<List<City>?> getCity() async {
  //   try {
  //     final _result = await ApiClient().getResult<List<City>>(
  //         options: Options(receiveTimeout: 10000),
  //         path: AddressApi.provinceChildren,
  //         query: <String, String>{'pcode': '01'});
  //     return _result.data;
  //   } catch (e) {
  //     e.printError();
  //   }
  // }

  /// 获取城市选择器三级列表 带缓存
  Future<List<City>?> getCity() async {
    ApiClientResult<List<City>>? _result;
    try {
      final jsonString = MMKVStorage().getString(AddressCacheKeys.cityCacheKey);
      if (jsonString != null) {
        _result = ApiClientResult<List<City>>.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }
      // 有缓存读缓存   没有缓存读接口 然后存到缓存中
      if (_result != null && _result.isDataValid && _result.data!.isNotEmpty) {
        return _result.data!;
      } else {
        _result = await ApiClient().getResult<List<City>>(
            options: Options(receiveTimeout: 10000),
            path: AddressApi.provinceChildren,
            query: <String, String>{'pcode': '01'});
        final temp = _result.toJson();
        //缓存数据
        MMKVStorage()
            .setString(AddressCacheKeys.cityCacheKey, json.encode(temp));
        if (_result.isDataValid && _result.data!.isNotEmpty) {
          return _result.data!;
        }
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCachedCity',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _result?.data;
  }
}
