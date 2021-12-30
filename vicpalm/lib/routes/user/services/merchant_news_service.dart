import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/merchant_news_api.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/convert_image.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/tag_response.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/merchant_news_repository.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///  wzj 2021/9/13 11:22
///  企业动态数据层
mixin MerchantNewService {
  ///  企业动态
  final _merchantNewsRepository = MerchantNewsRepository();

  ///  用户信息
  final _userInfo = UserController();

  ///  获取企业分类code
  Future<String> getTagCode({required String code}) async {
    try {
      final _result = await ApiClient().getResult<List<TagResponse>>(
          // showLoading: true,
          path: MerchantNewsCreateApi.merchantTagList,
          query: <String, String>{
            "merchantCode": code,
          });
      if (_result.result && _result.data != null) {
        return _result.data![0].tagCode ?? "";
      }
    } catch (e) {
      Logger().debug("message", error: e);
    }
    return "";
  }

  ///  获取商家动态类型列表
  Future<List<TagResponse>> getMerchantNewTypeList(
      {required String code}) async {
    try {
      if (_userInfo.userInfo.merchantCode != null) {
        final _result = await ApiClient().getResult<List<TagResponse>>(
            showLoading: true,
            path: MerchantNewsCreateApi.merchantNewsTypeList,
            query: <String, String>{
              "merchantCode": code,
              "tagCode": await getTagCode(code: code),
            });

        if (_result.result && _result.data != null) {
          return _result.data!;
        }
      }
    } catch (e) {
      Logger().debug("getMerchantNewTypeList", error: e);
    }
    return [];
  }

  ///  添加动态类型
  Future<TagResponse> addNewsType({required String typeName}) async {
    try {
      final _result = await _merchantNewsRepository.addNewsType(
          typeName: typeName, sort: 0);
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("message", error: e);
    }
    return TagResponse();
  }

  ///  删除动态类型
  Future<ApiClientResult> delNewsType({required String id}) async {
    try {
      final _result = await _merchantNewsRepository.delNewsType(id: id);
      if (_result.result && _result.data != null) {
        return _result;
      }
    } catch (e) {
      Logger().debug("message", error: e);
    }
    return const ApiClientResult<dynamic>();
  }

  ///  编辑动态类型
  Future<TagResponse> editNewsType(
      {required String id, required String typeName}) async {
    try {
      final _result = await _merchantNewsRepository.editNewsType(
          id: id, typeName: typeName, sort: 0);
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("message", error: e);
    }
    return TagResponse();
  }

  ///  获取商品列表
  Future<GoodsManageReponseData> getStorePage({
    int? pageIndex,
    int? pageLimit,
  }) async {
    try {
      if (_userInfo.userInfo.merchantCode != null) {
        final _result = await _merchantNewsRepository.getStorePage(
          pageIndex: pageIndex ?? 0,
          pageLimit: pageLimit ?? 10,
          statuses: json.encode([1]),
          storeCode: _userInfo.userInfo.merchantCode!,
          productStatus: json.encode([1]),
          excludedTypeCodes: json.encode(["inreward"]),
        );
        if (_result.result && _result.data != null) {
          return _result.data!;
        }
      }
    } catch (e) {
      Logger().debug("getStorePage", error: e);
    }
    return GoodsManageReponseData();
  }

  ///  发布动态
  Future<bool> addNews({
    required String type,
    required String typeName,
    required String description,
    List? jsonMap,
    int? clerk,
    required List<String> evenList,
    String? syncToBranch,
  }) async {
    try {
      if (_userInfo.userInfo.merchantCode != null) {
        final _result = await _merchantNewsRepository.addNews(
          type: type,
          typeName: typeName,
          description: description,
          clerk: clerk ?? 1,
          merchantCode: _userInfo.userInfo.merchantCode!,
          json: json.encode(jsonMap ?? <Map<String, String>>[]),
          eventList: json.encode(evenList),
          syncToBranch: syncToBranch,
        );
        if (_result.result && _result.data != null) {
          DSToast.show(text: _result.message);
          return _result.data!;
        }
      }
    } catch (e) {
      Logger().debug("addNews", error: e);
    }
    return false;
  }

  ///  获取转换信息
  Future<ConvertImage> convertImageInfo({required String url}) async {
    int i = 0;
    while (i < 6) {
      try {
        final _result = await ApiClient().getResult<ConvertImage>(
            path: ApiProfit.imageTo3d,
            query: <String, String>{
              "srcUri": url,
            });

        if (_result.result) {
          if (_result.data != null && _result.data?.desUri != null) {
            return _result.data!;
          }
        }
      } catch (e) {
        Logger().debug("getStorePage", error: e);
      }
      if (i == 5) {
        DSToast.show(text: '转换超时，请确认图片为3D图片重新上传');
      }
      i++;
    }
    return ConvertImage();
  }

  ///  图片检测
  Future<bool> scanImageFlag({String? url}) async {
    try {
      final _result = await _merchantNewsRepository.scanImageFlag(
          imageUrl: url ?? '', lv: '2');
      if (_result.result && _result.data != null) {
        return _result.data!;
      } else {
        DSToast.show(text: _result.message);
      }
    } catch (e) {
      Logger().debug("scanImageFlag", error: e);
      DSToast.show(text: e.toString());
    }
    return false;
  }
}
