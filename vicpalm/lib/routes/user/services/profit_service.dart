import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bankcard_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/profit_repository.dart';

///收益相关服务
mixin ProfitService {
  /// 收益接口实例
  final _profitRepository = ProfitRepository();

  /// 用户控制器
  final _userController = UserController();

  /// 登录用户详情
  UserInfoResponseData get userInfo => _userController.userInfo;

  /// 获取用户银行卡列表
  Future<List<BankcardEntity>> getBankcardList() async {
    List<BankcardEntity> _bankcardEntity = <BankcardEntity>[];
    try {
      final _result = await _profitRepository.getBankcardList();
      if (_result.result && _result.data != null) {
        _bankcardEntity = _result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return _bankcardEntity;
  }

  /// 用户是否有支付密码
  Future<bool> personalHavePin() async {
    var tag = false;
    try {
      final _result = await _profitRepository.personalHavePin();
      if (_result.result && _result.data != null) {
        tag = _result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return tag;
  }

  /// 验证用户支付密码
  Future<bool> personalCheckPin(String pin) async {
    var tag = false;
    try {
      final _result = await _profitRepository.personalCheckPin(pin);
      if (_result.result && _result.data != null) {
        tag = _result.result;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return tag;
  }

  /// 添加银行卡
  Future<bool> addBankCard({
    String? name,
    String? idCard,
    String? bankCard,
    String? phone,
    int? isDefault,
    String? id,
  }) async {
    var tag = false;
    try {
      if (userInfo.merchantCode != null) {
        final _result = await _profitRepository.addBankCard(
          merchantCode: userInfo.merchantCode,
          name: name,
          idCard: idCard,
          bankCard: bankCard,
          phone: phone,
          isCompanyAccount: 0,
          isDefault: isDefault,
          id: id,
        );
        if (_result.result && _result.data != null) {
          tag = _result.result;
        }
      }
    } catch (e) {
      Logger().debug(e);
    }
    return tag;
  }

  /// 解除绑定
  Future<bool> delBandCard(String id) async {
    var tag = false;
    try {
      final _result = await _profitRepository.delBankCard(id: id);
      if (_result.result && _result.data != null) {
        tag = _result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return tag;
  }

  /// 获取未审核金额
  Future<bool> getUnreviewedList(int index, int limit) async {
    var tag = false;
    try {
      final _result = await _profitRepository.getUnreviewedList(
        index: 1,
        limit: 20,
        pendingStatus: true,
        mode: 'order',
      );
      if (_result.result && _result.data != null) {
        tag = _result.result;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return tag;
  }
}
