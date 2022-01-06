import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_order_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_product_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_sale_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/repositories/business_team_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/recharge_cpopon_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/repositories/coupon_list_repository.dart';

/// 数据层服务
mixin BusinessTeamService {
  final _businseeTeamRepository = BusinseeTeamRepository();

  /// 企业团队管理-累计销量，累计销售额
  Future<ApiClientResult<BusinessTeamSaleEntity>> businseeTeamSaleService({
    String storeCode = "",
  }) async {
    try {
      final _result = await _businseeTeamRepository.businseeTeamSaleRepository(
        storeCode: storeCode,
      );
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '企业团队管理-累计销量，累计销售额',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<BusinessTeamSaleEntity>();
  }

  /// 销售排行版旗下精英
  Future<ApiClientResult<BusinessTeamPartnerListEntity>>
      businseeTeamListPartnerService({
    String storeCode = "",
    String userCode = "",
    String beginDate = "",
    String endDate = "",
    String orderBy = "",
    String rank = "",
    String searchKey = "",
  }) async {
    try {
      final _result =
          await _businseeTeamRepository.businseeTeamListPartnerRepository(
        storeCode: storeCode,
        // userCode: userCode,
        // beginDate: beginDate,
        // endDate: endDate,
        // orderBy: orderBy,
        // rank: rank,
        // searchKey: searchKey
      );
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '销售排行版旗下精英',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<BusinessTeamPartnerListEntity>();
  }

  /// 企业团队管理制定合伙人的详情
  Future<ApiClientResult<BusinessTeamPartnerInfoEntity>>
      businseeTeamPartnerInfoService({
    String storeCode = "",
    String userCode = "",
  }) async {
    try {
      final _result =
          await _businseeTeamRepository.businseeTeamPartnerInfoRepository(
        storeCode: storeCode,
        userCode: userCode,
      );
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '企业团队管理制定合伙人的详情',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<BusinessTeamPartnerInfoEntity>();
  }

  /// 企业团队，合伙人关联商品
  Future<ApiClientResult<BusinessTeamProductListEntity>>
      businseeTeamListProductsService({
    String storeCode = "",
    String userCode = "",
  }) async {
    try {
      final _result =
          await _businseeTeamRepository.businseeTeamListProductsRepository(
        storeCode: storeCode,
        userCode: userCode,
      );
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '企业团队，合伙人关联商品',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<BusinessTeamProductListEntity>();
  }

  /// 企业团队，合伙人销售订单
  Future<ApiClientResult<BusinessTeamOrderListEntity>>
      businseeTeamListOrdersService({
    String storeCode = "",
    String userCode = "",
    String beginDate = "",
    String endDate = "",
    String isFinish = "",
  }) async {
    try {
      final _result =
          await _businseeTeamRepository.businseeTeamListOrdersRepository(
              storeCode: storeCode,
              userCode: userCode,
              beginDate: beginDate,
              endDate: endDate,
              isFinish: isFinish);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '企业团队，合伙人销售订单',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<BusinessTeamOrderListEntity>();
  }
}
