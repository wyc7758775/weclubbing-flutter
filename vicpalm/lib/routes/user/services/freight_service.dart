import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/freight_repository.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

///收益相关服务
mixin FreightService {
  /// 收益接口实例
  final _freightRepository = FreightRepository();

  ///  用户信息
  final _userInfo = UserController();

  ///  添加运费模板
  Future<void> addTemplate({
    required String name,
    required String sourceProvinceCode,
    required String sourceCityCode,
    required String sourceAreaCode,
    required String chargeType,
    String? freeShippAreaList,
    String? notlogisticAreaList,
    String? payAreaList,
    String? sourceAddress,
    String? code,
  }) async {
    try {
      if (_userInfo.userInfo.merchantCode != null) {
        final _result = await _freightRepository.addTemplate(
          code: code,
          name: name,
          storeCode: _userInfo.userInfo.merchantCode!,
          sourceProvinceCode: sourceProvinceCode,
          sourceCityCode: sourceCityCode,
          sourceAreaCode: sourceAreaCode,
          chargeType: chargeType,
          sourceAddress: sourceAddress,
          freeShippAreaList: freeShippAreaList,
          notlogisticAreaList: notlogisticAreaList,
          payAreaList: payAreaList,
        );
        DSToast.show(text: _result.message);
      } else {
        DSToast.show(text: '商家信息为空');
      }
    } catch (e) {
      Logger().debug("addTemplate", error: e);
    }
  }

  // ignore: public_member_api_docs
  Future<FerightEntity> getFreightList(
    int Index,
    int PageLimit,
    int storeCode,
  ) async {
    FerightEntity _ferightEntity = FerightEntity();
    try {
      final _result = await _freightRepository.getFreightList(
        PageIndex: Index,
        PageLimit: PageLimit,
          storeCode:storeCode,
      );
      if (_result.result && _result.data != null) {
        _ferightEntity = _result.data! as FerightEntity  ;
      }
    } catch (e) {
      Logger().debug(
        'FerightEbtity',
        error: e,
      );
    }
    return _ferightEntity;
  }
}
