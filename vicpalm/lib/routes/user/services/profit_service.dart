import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bankcard_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bill_outs_response.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/default_bank_card.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_arrival_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_examine_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/user_pay_all_sum.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/profit_repository.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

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
  Future<ApiClientResult<bool>> personalCheckPin(String pin) async {
    var tag = const ApiClientResult<bool>();
    try {
      final _result = await _profitRepository.personalCheckPin(pin);
      if (_result.result && _result.data != null) {
        tag = _result;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return tag;
  }

  /// 添加银行卡
  Future<ApiClientResult<bool>> addBankCard({
    String? name,
    String? idCard,
    String? bankCard,
    String? phone,
    int? isDefault,
    String? id,
  }) async {
    var tag = const ApiClientResult<bool>();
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
        tag = _result;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return tag;
  }

  /// 解除绑定
  Future<ApiClientResult<bool>> delBandCard(String id) async {
    var tag = const ApiClientResult<bool>();
    try {
      final _result = await _profitRepository.delBankCard(id: id);
      tag = _result;
    } catch (e) {
      Logger().debug(e);
    }
    return tag;
  }

  /// 获取未审核金额
  Future<UnExamineInfo> getUnreviewedList(int index, int limit) async {
    UnExamineInfo _responseEntity = UnExamineInfo();
    try {
      final _result = await _profitRepository.getUnreviewedList(
        index: index,
        limit: limit,
        pendingStatus: true,
        mode: 'order',
      );
      if (_result.result && _result.data != null) {
        _responseEntity = _result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getUnreviewedList',
        error: e,
      );
    }
    return _responseEntity;
  }

  /// 获取结算提现列表
  Future<UnExamineInfo> getSettlementList(int index, int limit) async {
    UnExamineInfo _responseEntity = UnExamineInfo();
    try {
      final _result = await _profitRepository.getUnreviewedList(
        index: index,
        limit: limit,
        waitingStatus: true,
        mode: 'order',
        type: 'type_income',
      );
      if (_result.result && _result.data != null) {
        _responseEntity = _result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getUnreviewedList',
        error: e,
      );
    }
    return _responseEntity;
  }

  /// 获取出账金额、手续费
  Future<UserPayAllSum> getUserPayAllSum() async {
    UserPayAllSum _userPayALLSum = UserPayAllSum();
    try {
      final _result = await _profitRepository.getUserPayAllSum('order');
      if (_result.result && _result.data != null) {
        _userPayALLSum = _result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getUserPayAllSum',
        error: e,
      );
    }
    return _userPayALLSum;
  }

  /// 获取提现记录列表
  Future<BillOutsResponse> getBillList(
    String pageIndex,
    String pageLimit, {
    String? startTime,
    String? endTime,
  }) async {
    BillOutsResponse _userPayALLSum = BillOutsResponse();
    try {
      final _result = await _profitRepository.getBillList(
        pageIndex: pageIndex,
        pageLimit: pageLimit,
        startTime: startTime,
        endTime: endTime,
      );
      if (_result.result && _result.data != null) {
        _userPayALLSum = _result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getUserPayAllSum',
        error: e,
      );
    }
    return _userPayALLSum;
  }

  /// 获取用户提现总计
  Future<String> getUserBilloutSum() async {
    String str = '';
    try {
      final _result = await _profitRepository.getUserBilloutSum();
      if (_result.result) {
        str = _result.data!['income'].toString();
      }
    } catch (e) {
      Logger().debug('getUserBilloutSum', error: e);
    }
    return str;
  }

  /// 获取未到账列表
  Future<List<UnArrivalInfo>> getOutstandingOrderList(
      String pageIndex, String pageLimit) async {
    List<UnArrivalInfo> _unArrivalInfo = [];
    try {
      final _result = await _profitRepository.getOutstandingOrderList(
        skip: pageIndex,
        limit: pageLimit,
      );
      if (_result.result && _result.data != null) {
        _unArrivalInfo = _result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getUserPayAllSum',
        error: e,
      );
    }
    return _unArrivalInfo;
  }

  /// 获取用户默认银行卡
  Future<DefaultBankCard> getDefaultBankcard() async {
    var defaultBankcard = DefaultBankCard();
    try {
      final _result = await _profitRepository.getDefaultBankcard();
      if (_result.result && _result.data != null) {
        defaultBankcard = _result.data!;
      }
    } catch (e) {
      Logger().debug('getDefaultBankcard', error: e);
    }
    return defaultBankcard;
  }

  /// 用户提现
  Future<ApiClientResult> userPayAll(String bankCardId) async {
    ApiClientResult apiClientResult =
        const ApiClientResult<Map<dynamic, dynamic>>();
    //创建时间对象，获取当前时间
    final now = DateTime.now();
    final time = DateTime.fromMillisecondsSinceEpoch(now.millisecondsSinceEpoch)
        .format(format: "yyyy-MM-dd HH:mm:ss");
    try {
      apiClientResult = await _profitRepository.userPayAll(
        mode: 'order',
        memo: '掌创人生个人提现',
        bankCardId: bankCardId,
        time: time,
      );
    } catch (e) {
      Logger().debug('userPayAll', error: e);
    }
    return apiClientResult;
  }
}
