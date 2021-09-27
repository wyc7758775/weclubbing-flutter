import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city_classification_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/address/repositories/address_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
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
  Future<List<CustomerAddress>> getCustomerAddressList() async {
    final List<CustomerAddress> addressList = [];
    // try {
    //   final _result = await _addressService.getAddressList();
    //   addressList.addAll(_result.data);
    // } catch (e) {
    //   e.printError();
    // }
    final result =
        await HttpControl().get<List<CustomerAddress>>(AddressApi.addressList);
    if (result != null) {
      addressList.addAll(result);
    }
    return addressList;
  }

  ///删除客户地址
  Future<bool> delCustomerAddress(String id) async {
    // late ApiClientResult _result;
    // try {
    //   _result = await _addressService.delAddress(id);
    // } catch (e) {
    //   e.printError();
    // }
    // return _result.result;
    final result = await HttpControl()
        .post<ResultInfo>(AddressApi.addressDel, data: {"id": id});

    return result == null ? false : result.result ?? false;
  }

  ///添加客户地址
  Future<bool> addCustomerAddress(CustomerAddress customerAddress) async {
    // late ApiClientResult _result;
    // try {
    //   _result = await _addressService.saveAddress(
    //       customerAddress.address!,
    //       customerAddress.linkman!,
    //       customerAddress.phone!,
    //       customerAddress.provinceName!,
    //       customerAddress.provinceCode!,
    //       customerAddress.cityName!,
    //       customerAddress.cityCode!,
    //       customerAddress.areaName!,
    //       customerAddress.areaCode!,
    //       customerAddress.isDefault!.toString());
    //   DSToast.show(text: '添加成功');
    // } catch (e) {
    //   e.printError();
    //   DSToast.show(text: '添加失败，${_result.message}');
    // }
    // return _result.result;

    final result = await HttpControl().post<ResultInfo>(AddressApi.saveAddress,
        model: customerAddress.toJson());

    return result?.result ?? false;
  }

  ///编辑客户地址
  Future<bool> editCustomerAddress(CustomerAddress customerAddress) async {
    /*
    late ApiClientResult _result;
    try {
      _result = await _addressService.editAddress(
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

    return _result.result;
    */

    final result = await HttpControl().post<ResultInfo>(AddressApi.saveAddress,
        model: customerAddress.toJson());

    return result?.result ?? false;
  }

  ///  wzj 2021/9/6 15:47
  ///  获取城市选择器三级列表
  Future<List<DSPickerCascadeDataItem>> getCityChildren() async {
    final List<DSPickerCascadeDataItem> date = <DSPickerCascadeDataItem>[];
    try {
      final _result = await _addressService.getProvinceChildren(pcode: '01');
      if (_result.data != null && _result.result) {
        //  1级目录 省 如果pcodeStr==01则是省
        for (final list in _result.data!) {
          if (list.pcodeStr == "01") {
            date.add(DSPickerCascadeDataItem(
                name: list.name ?? "", value: list.code ?? ""));
          }
        }
        //  二级目录  市 如果pcodeStr==省的code则是市
        for (int i = 0; i < date.length; i++) {
          List<DSPickerCascadeDataItem> temp = <DSPickerCascadeDataItem>[];
          for (final list in _result.data!) {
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
              for (final list in _result.data!) {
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
      e.printError();
    }
    return date;
  }
}
