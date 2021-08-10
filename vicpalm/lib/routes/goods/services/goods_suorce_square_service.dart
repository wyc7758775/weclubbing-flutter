import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_square_repository_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/params_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/repositories/goods_source_square_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///货源广场数据层
mixin GoodsSourceSquareService {
  ///用户控制器
  final _userController = Get.find<UserController>();

  final _goodsSourceSquareRepository = GoodsSourceSquareRepository();

  ///获取货源广场数据
  /// 参数statuses,tagCodes需传json
  Future<GoodsSourceSquareData> getGoodsSpecList({
    String? pageIndex = '1',
    String? pageLimit = '10',
    String? hidden,
    String? excludedTypeCodes,
    String? tagCodes,
    String? sortType,
    String? sortOrder,
    required String keyword,
    required String statuses,
  }) async {
    late GoodsSourceSquareData _goodSourceSquare;
    //判读分店则传总店商家code  仅显示总店的货源
    if (_userController.merchantInfo.merchantType == 'branchStore') {
      try {
        late ApiClientResult<GoodsSourceSquareData> _result;
        if (tagCodes != '' && keyword != '') {
          _result = await _goodsSourceSquareRepository.getGoodsSpecList(
            pageIndex: pageIndex,
            pageLimit: pageLimit,
            statuses: statuses,
            hidden: hidden,
            excludedTypeCodes: excludedTypeCodes,
            sortType: sortType,
            sortOrder: sortOrder,
            keyword: keyword,
            tagCodes: tagCodes,
            storeCode: _userController.userInfo.mainStoreCode,
          );
        } else if (keyword != '') {
          _result = await _goodsSourceSquareRepository.getGoodsSpecList(
            pageIndex: pageIndex,
            pageLimit: pageLimit,
            statuses: statuses,
            hidden: hidden,
            excludedTypeCodes: excludedTypeCodes,
            sortType: sortType,
            sortOrder: sortOrder,
            keyword: keyword,
            storeCode: _userController.userInfo.mainStoreCode,
          );
        } else if (tagCodes != '') {
          _result = await _goodsSourceSquareRepository.getGoodsSpecList(
            pageIndex: pageIndex,
            pageLimit: pageLimit,
            statuses: statuses,
            hidden: hidden,
            excludedTypeCodes: excludedTypeCodes,
            sortType: sortType,
            sortOrder: sortOrder,
            tagCodes: tagCodes,
            storeCode: _userController.userInfo.mainStoreCode,
          );
        } else {
          _result = await _goodsSourceSquareRepository.getGoodsSpecList(
            pageIndex: pageIndex,
            pageLimit: pageLimit,
            statuses: statuses,
            hidden: hidden,
            excludedTypeCodes: excludedTypeCodes,
            sortType: sortType,
            sortOrder: sortOrder,
            storeCode: _userController.userInfo.mainStoreCode,
          );
        }
        if (_result.result && _result.data != null) {
          _goodSourceSquare = _result.data!;
        } else {
          _goodSourceSquare = GoodsSourceSquareData();
        }
      } catch (e) {
        e.printError();
      }
    } else {
      try {
        late ApiClientResult<GoodsSourceSquareData> _result;
        if (tagCodes != '' && keyword != '') {
          _result = await _goodsSourceSquareRepository.getGoodsSpecList(
            pageIndex: pageIndex,
            pageLimit: pageLimit,
            statuses: statuses,
            hidden: hidden,
            excludedTypeCodes: excludedTypeCodes,
            sortType: sortType,
            sortOrder: sortOrder,
            keyword: keyword,
            tagCodes: tagCodes,
          );
        } else if (keyword != '') {
          _result = await _goodsSourceSquareRepository.getGoodsSpecList(
            pageIndex: pageIndex,
            pageLimit: pageLimit,
            statuses: statuses,
            hidden: hidden,
            excludedTypeCodes: excludedTypeCodes,
            sortType: sortType,
            sortOrder: sortOrder,
            keyword: keyword,
          );
        } else if (tagCodes != '') {
          _result = await _goodsSourceSquareRepository.getGoodsSpecList(
            pageIndex: pageIndex,
            pageLimit: pageLimit,
            statuses: statuses,
            hidden: hidden,
            excludedTypeCodes: excludedTypeCodes,
            sortType: sortType,
            sortOrder: sortOrder,
            tagCodes: tagCodes,
          );
        } else {
          _result = await _goodsSourceSquareRepository.getGoodsSpecList(
            pageIndex: pageIndex,
            pageLimit: pageLimit,
            statuses: statuses,
            hidden: hidden,
            excludedTypeCodes: excludedTypeCodes,
            sortType: sortType,
            sortOrder: sortOrder,
          );
        }
        if (_result.result && _result.data != null) {
          _goodSourceSquare = _result.data!;
        } else {
          _goodSourceSquare = GoodsSourceSquareData();
        }
      } catch (e) {
        e.printError();
      }
    }

    return _goodSourceSquare;
  }

  ///获取货源详情
  Future<GoodsSourceEntity> getProductInfo(String productCode) async {
    late GoodsSourceEntity _goodsSourceEntity;
    try {
      final _result =
          await _goodsSourceSquareRepository.getProductInfo(productCode);
      if (_result.result && _result.data != null) {
        _goodsSourceEntity = _result.data!;
      } else {
        _goodsSourceEntity = GoodsSourceEntity();
      }
    } catch (e) {
      Logger().debug(e);
    }
    return _goodsSourceEntity;
  }

  ///获取货源销售情况
  Future<ParamsEntity> getParams(String productCode) async {
    late ParamsEntity _paramsEntity;
    try {
      final _result = await _goodsSourceSquareRepository.getParams(productCode);
      if (_result.result && _result.data != null) {
        _paramsEntity = _result.data!;
      } else {
        _paramsEntity = ParamsEntity();
      }
    } catch (e) {
      Logger().debug(e);
    }
    return _paramsEntity;
  }

  ///单货源代理
  Future<bool> agentSupply(String productCode) async {
    late ApiClientResult<dynamic> _result;
    String agentCode = '';
    if (_userController.userInfo.merchantCode != null) {
      agentCode = _userController.userInfo.merchantCode!;
    }
    //判断公共事务  判断是否公共事务的方法
    // merchantType=='official' || (merchantType = ='merchat' && official == 1)
    if (_userController.userInfo.merchantType == 'official' ||
        (_userController.userInfo.merchantType == 'merchat' &&
            _userController.userInfo.official == 1)) {
      DSToast.show(text: '当前角色不适用');
      return false;
    }
    //判断企业状态是否过期
    final merchantStatus = _userController.userInfo.status;
    if (merchantStatus != 1) {
      if (merchantStatus == 3) {
        DSToast.show(text: '您的企业已过期');
        return false;
      } else {
        DSToast.show(text: '您还未入驻企业或品牌厂家');
        return false;
      }
    }
    try {
      _result = await _goodsSourceSquareRepository.agentSupply(
          agentCode, productCode);
      if (_result.result == false) {
        DSToast.show(text: _result.message);
      }
    } catch (e) {
      e.printError();
      return false;
    }
    return _result.result;
  }

  ///整店代理
  Future<bool> agentTheShop(String storeCode) async {
    late ApiClientResult<dynamic> _result;
    //判断公共事务  判断是否公共事务的方法
    // merchantType=='official' || (merchantType = ='merchat' && official == 1)
    if (_userController.userInfo.merchantType == 'official' ||
        (_userController.userInfo.merchantType == 'merchat' &&
            _userController.userInfo.official == 1)) {
      DSToast.show(text: '当前角色不适用');
      return false;
    }
    //判断企业状态是否过期
    final merchantStatus = _userController.userInfo.status;
    if (merchantStatus != 1) {
      if (merchantStatus == 3) {
        DSToast.show(text: '您的企业已过期');
        return false;
      } else {
        DSToast.show(text: '您还未入驻企业或品牌厂家');
        return false;
      }
    }
    try {
      _result = await _goodsSourceSquareRepository.agentTheShop(storeCode);
      if (_result.result == false) {
        DSToast.show(text: _result.message);
      }
    } catch (e) {
      e.printError();
    }
    return _result.result;
  }
}
