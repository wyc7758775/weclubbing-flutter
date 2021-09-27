import 'dart:collection';

import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/dict_data.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city_classification_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/address/repositories/address_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:lpinyin/lpinyin.dart';

/// create by 韦斌 on 2021/9/26 09:42
/// 说明: 城市选择器 service层
mixin CityChooseService {
  // final _addressService = AddressRepository();

  ///
  final SplayTreeMap<String, List<CountyOrAreaClassifyData>> _countyOrAreaMap =
      SplayTreeMap<String, List<CountyOrAreaClassifyData>>();

  ///
  Map<String, List<CountyOrAreaClassifyData>> get countyOrAreaMap =>
      _countyOrAreaMap;

  /// 获取城市子列表-获取(区或者县)的列表
  /// * [pcode] 类型: String, 选填, 省份编号
  /// * [loading] 类型: bool, 选填, 是否显示列表
  Future<List<CountyOrAreaClassifyData>?> getCityChildren({
    String? pcode,
    bool? loading,
  }) async {
    // try {
    //   final _result = await _addressService.getCityChildren(pcode: pcode);
    //   if (_result.isDataValid) {
    //     return _result.data;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getCityChildren',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    final params = <String, String>{};

    if (pcode != null) {
      params["pcode"] = pcode;
    }

    final _result = await HttpControl().get<List<CountyOrAreaClassifyData>>(
      AddressApi.getCityChildren,
      data: {"pcode": pcode},
      loading: loading,
    );

    if (_result != null) {
      return _result;
    }

    return null;
  }

  /// 获取城市子列表-包括省市县(区)
  /// * [pcode] 类型: String, 选填, 省份编号
  Future<List<ProvinceClassifyData>?> getCityChildrenClassification({
    String? pcode,
  }) async {
    // try {
    //   final _result =
    //       await _addressService.getCityChildrenClassification(pcode: pcode);
    //   if (_result.isDataValid) {
    //     // if (_result.data != null) {
    //     //   await handleCityData(list: _result.data!);
    //     // }
    //     return _result.data;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getCityChildrenClassification',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    final params = <String, String>{};

    if (pcode != null) {
      params["pcode"] = pcode;
    }

    final _result = await HttpControl().get<List<ProvinceClassifyData>>(
      AddressApi.getCityChildrenClassification,
      data: params,
    );

    if (_result != null) {
      return _result;
    }
    return null;
  }

  /// 预处理城市数据
  Future<void> handleCityData(
      {required List<ProvinceClassifyData> list}) async {
    for (int i = 0; i < list.length; i++) {
      final cityLen = list[i].children?.length ?? 0;
      for (int j = 0; j < cityLen; j++) {
        final childrenTwoLen = list[i].children![j].children?.length ?? 0;
        for (int k = 0; k < childrenTwoLen; k++) {
          final _threeResult = list[i].children![j].children![k];
          List<String>? textList = _threeResult.name?.split("");
          if (textList != null) {
            final String firstText =
                PinyinHelper.getFirstWordPinyin(textList[0])
                    .substring(0, 1)
                    .toUpperCase();

            /// 判断map是否已经存在这个key
            bool isExistenceKey = _countyOrAreaMap.containsKey(firstText);

            if (isExistenceKey) {
              // 存在
              /// 取出key对应的值
              final tempList = _countyOrAreaMap[firstText];

              if (tempList != null) {
                tempList.add(_threeResult);
                _countyOrAreaMap[firstText] = tempList;
              }
            } else {
              // 不存在
              _countyOrAreaMap[firstText] = [_threeResult];
            }
          }
        }
      }
    }
  }

  /// 预处理城市数据
  Map<String, List<CountyOrAreaClassifyData>>? handleCityDatas({
    required List<ProvinceClassifyData> list,
  }) {
    for (int i = 0; i < list.length; i++) {
      final cityLen = list[i].children?.length ?? 0;
      for (int j = 0; j < cityLen; j++) {
        final childrenTwoLen = list[i].children![j].children?.length ?? 0;
        for (int k = 0; k < childrenTwoLen; k++) {
          final _threeResult = list[i].children![j].children![k];
          List<String>? textList = _threeResult.name?.split("");
          if (textList != null) {
            final String firstText =
                PinyinHelper.getFirstWordPinyin(textList[0])
                    .substring(0, 1)
                    .toUpperCase();

            /// 判断map是否已经存在这个key
            bool isExistenceKey = _countyOrAreaMap.containsKey(firstText);

            if (isExistenceKey) {
              // 存在
              final tempList = _countyOrAreaMap[firstText];

              if (tempList != null) {
                tempList.add(_threeResult);
                _countyOrAreaMap[firstText] = tempList;
              }
            } else {
              // 不存在
              _countyOrAreaMap[firstText] = [_threeResult];
            }
          }
        }
      }
    }

    if (_countyOrAreaMap.isNotEmpty) {
      return _countyOrAreaMap;
    }
    return null;
  }
}
