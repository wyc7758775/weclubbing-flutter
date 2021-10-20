import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/constants/merchant_api.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';

/// 数据层服务
mixin RealEstateServices {
  /// 企业详情
  /// wzj 2021/10/15 11:36
  ///
  /// 参数：
  ///
  /// * [code] 类型: [String], 选填企业code 不传就是查自己
  ///
  /// 结果：
  ///
  /// * [MerchantInfo] - 如果为null则返回空的实体
  ///
  Future<CompanyInfo> getMerchantInfo({String? code}) async {
    try {
      final _result = await ApiClient().getResult<CompanyInfo>(
        path: MerchantApi.merchantInfo,
        query: <String, String>{'merchantCode': code ?? ''},
      );
      if (_result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("getMerchantInfo", error: e);
    }
    return CompanyInfo();
  }
}
