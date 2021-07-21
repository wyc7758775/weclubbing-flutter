import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/address_list_response.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address_response.dart';
import 'package:com_weclubbing_vicpalm/routes/address/repositories/address_repository.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 数据层服务
mixin AddressService {
  final _addressService = AddressRepository();

  final _cityList = <CityEntity>[].obs;

  /// 选择城市的城市列表
  List<CityEntity> get cityList => _cityList.toList();

  /// 获取城市列表
  Future<bool> getCityList() async {
    try {
      final _result = await _addressService.getCityList();
      if (_result.isDataValid && _result.data!.isNotEmpty) {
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
  bool cacheAdvertList(ApiClientResult<List<CityEntity>> result) {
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
  List<CityEntity>? getCachedCityList() {
    ApiClientResult<List<CityEntity>>? _result;
    try {
      final jsonString =
          MMKVStorage().getString(AddressCacheKeys.cityListCacheKey);
      if (jsonString != null) {
        _result = ApiClientResult<List<CityEntity>>.fromJson(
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

  ///获取客户地址列表
  Future<List<CustomerAddress>?> getCustomerAddressList(String ssid) async {
    late AddressListResponse _result;
    try {
      _result = await _addressService.getAddressList(ssid);
    } catch (e) {
      e.printError();
    }
    final addressList = _result.data;
    return addressList;
  }

  ///删除客户地址
  Future<bool> delCustomerAddress(String userId, String id) async {
    late CustomerAddressResponse _result;
    try {
      _result = await _addressService.delAddress(userId, id);
    } catch (e) {
      e.printError();
    }
    return _result.result!;
  }

  ///添加客户地址
  Future<bool> addCustomerAddress(
      String userId, CustomerAddress customerAddress) async {
    late CustomerAddressResponse _result;
    try {
      _result = await _addressService.saveAddress(
          userId,
          customerAddress.address!,
          customerAddress.linkman!,
          customerAddress.phone!,
          customerAddress.provinceName!,
          customerAddress.provinceCode!,
          customerAddress.cityName!,
          customerAddress.cityCode!,
          customerAddress.areaName!,
          customerAddress.areaCode!,
          customerAddress.isDefault!.toString());
      DSToast.show(text: '添加成功');
    } catch (e) {
      e.printError();
      DSToast.show(text: '添加失败，${_result.message}');
    }
    return _result.result!;
  }

  ///编辑客户地址
  Future<bool> editCustomerAddress(
      String userId, CustomerAddress customerAddress) async {
    late CustomerAddressResponse _result;
    try {
      _result = await _addressService.editAddress(
          userId,
          customerAddress.id!,
          customerAddress.address!,
          customerAddress.linkman!,
          customerAddress.phone!,
          customerAddress.provinceName!,
          customerAddress.provinceCode!,
          customerAddress.cityName!,
          customerAddress.cityCode!,
          customerAddress.areaName!,
          customerAddress.areaCode!,
          customerAddress.isDefault!.toString());
    } catch (e) {
      e.printError();
      DSToast.show(text: '编辑失败，${_result.message}');
    }
    return _result.result!;
  }
}
