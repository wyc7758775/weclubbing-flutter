import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/tag_response.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/merchant_news_repository.dart';

///  wzj 2021/9/13 11:22
///  企业动态数据层
mixin MerchantNewService {
  ///  企业动态
  final _merchantNewsRepository = MerchantNewsRepository();

  ///  用户信息
  final _userInfo = UserController();

  ///  获取企业分类code
  Future<String> getTagCode() async {
    try {
      if (_userInfo.userInfo.merchantCode != null) {
        final _result = await _merchantNewsRepository.getTagCode(
            merchantCode: _userInfo.userInfo.merchantCode!);
        if (_result.result && _result.data != null) {
          return _result.data![0].tagCode ?? "";
        }
      }
    } catch (e) {
      Logger().debug("message", error: e);
    }
    return "";
  }

  ///  获取商家动态类型列表
  Future<List<TagResponse>> getMerchantNewTypeList() async {
    try {
      if (_userInfo.userInfo.merchantCode != null) {
        final _result = await _merchantNewsRepository.getMerchantNewTypeList(
            merchantCode: _userInfo.userInfo.merchantCode!,
            tagCode: await getTagCode());
        if (_result.result && _result.data != null) {
          return _result.data!;
        }
      }
    } catch (e) {
      Logger().debug("message", error: e);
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
}
