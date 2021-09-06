import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/address_list_response.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address_response.dart';
import 'package:com_weclubbing_vicpalm/routes/address/repositories/address_repository.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 数据层服务
mixin AddressService {
  final _addressService = AddressRepository();

  final _cityList = <City>[].obs;

  /// 选择城市的城市列表
  List<City> get cityList => _cityList.toList();

  /// 获取城市列表
  Future<bool> getCityList() async {
    try {
      final _result = await _addressService.getCityList(pcode: '01');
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

  ///  wzj 2021/9/6 15:47
  ///  获取城市选择器三级列表
  Future<List<DSPickerCascadeDataItem>> getCityChildren() async {
    //获取34省
    final List<DSPickerCascadeDataItem> date = <DSPickerCascadeDataItem>[];
    try {
      final _result = await _addressService.getProvince(pcode: '01');
      if (_result.data != null && _result.result) {
        for (final list in _result.data!) {
          date.add(DSPickerCascadeDataItem(
              name: list.name ?? "", value: list.code ?? ""));
        }
      }
    } catch (e) {
      e.printError();
    }
    //读34次接口
    int i = 0;
    for (final list in date) {
      try {
        final _result =
            await _addressService.getProvinceChildren(pcode: list.value);
        if (_result.result && _result.data != null) {
          List<DSPickerCascadeDataItem> temp = <DSPickerCascadeDataItem>[];
          //遍历返回值 获取市并塞到date里
          for (final city in _result.data!) {
            if (city.pcodeStr == list.value) {
              temp.add(DSPickerCascadeDataItem(
                  name: city.name ?? "", value: city.code ?? ""));
            }
          }
          if (temp.isNotEmpty) {
            date[i].children = temp;
            temp = [];
            //再遍历N次返回值（N为市区的数量） 获取县并塞到date里
            for (int j = 0; j < date[i].children!.length; j++) {
              //遍历返回值
              for (final city in _result.data!) {
                if (city.pcodeStr == date[i].children![j].value) {
                  temp.add(DSPickerCascadeDataItem(
                      name: city.name ?? "", value: city.code ?? ""));
                }
              }
              if (temp.isNotEmpty) {
                date[i].children![j].children = temp;
                temp = [];
              }
            }
          }
        }
      } catch (e) {
        e.printError();
      }
      i++;
    }
    return date;
  }
}
