import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bankcard_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bill_outs_response.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/default_bank_card.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/id_card_info.dart';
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
    // try {
    //   final _result = await _profitRepository.getBankcardList();
    //   if (_result.result && _result.data != null) {
    //     _bankcardEntity = _result.data!;
    //   }
    // } catch (e) {
    //   Logger().debug(e);
    // }

    final result =
        await HttpControl().get<List<BankcardEntity>>(ApiProfit.bankCardList);
    if (result != null) {
      _bankcardEntity = result;
    }
    return _bankcardEntity;
  }

  /// 用户是否有支付密码
  Future<bool> personalHavePin() async {
    /*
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

     */
    final result = await HttpControl().get<bool>(ApiProfit.havePin);
    return result ?? false;
  }

  /// 验证用户支付密码
  /*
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
   */
  /// 验证用户支付密码
  Future<bool> personalCheckPin(String pin) async {
    final result =
        await HttpControl().post<bool>(ApiProfit.checkPin, data: {"pin": pin});
    return result ?? false;
  }

  /// 添加银行卡
  /*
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

   */
  /// 添加银行卡
  Future<bool> addBankCard({
    required String name,
    required String idCard,
    required String bankCard,
    required String phone,
    required int isDefault,
    String? id,
  }) async {
    final data = {
      "merchantCode": userInfo.merchantCode!,
      "name": name,
      "idCard": idCard,
      "bankCard": bankCard,
      "phone": phone,
      "isCompanyAccount": 0,
      "isDefault": isDefault,
    };
    if (id != null) {
      data["id"] = id;
    }

    final result = await HttpControl().post<bool>(
      ApiProfit.bankCardAdd,
      data: data,
    );

    return result ?? false;
  }

  /// 解除绑定
  /*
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

   */
  Future<bool> delBandCard(String id) async {
    final result =
        await HttpControl().post<bool>(ApiProfit.bankCardDel, data: {"id": id});
    return result ?? false;
  }

  /// 获取未审核金额
  Future<UnExamineInfo> getUnreviewedList(int index, int type) async {
    UnExamineInfo _responseEntity = UnExamineInfo();
    /*
    try {
      final _result = await _profitRepository.getUnreviewedList(
        index: index,
        limit: 10,
        pendingStatus: true,
        mode: type == 0 ? 'order' : "merchant",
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

     */

    final result = await HttpControl()
        .post<UnExamineInfo>(ApiProfit.userSettlements, data: {
      "index": index,
      "limit": 10,
      "pendingStatus": true,
      "mode": type == 0 ? 'order' : "merchant"
    });

    if (result != null) {
      _responseEntity = result;
    }

    return _responseEntity;
  }

  /// 获取结算提现列表
  Future<UnExamineInfo> getSettlementList({
    required int index,
    required int limit,
    required String mode,
    required String? type,
    String? types,
    String? startTime,
    String? endTime,
    bool? pendingStatus,
    bool? waitingStatus,
  }) async {
    UnExamineInfo _responseEntity = UnExamineInfo();

    final data = {
      "index": index,
      "limit": limit,
      "waitingStatus": waitingStatus,
      "pendingStatus": pendingStatus,
      "startTime": startTime,
      "endTime": endTime,
      "mode": mode,
      "type": type,
      "types": types,
    };

    final result = await HttpControl()
        .post<UnExamineInfo>(ApiProfit.userSettlements, data: data);

    if (result != null) {
      _responseEntity = result;
    }

    /*
    try {
      final _result = await _profitRepository.getUnreviewedList(
        index: index ?? 1,
        limit: limit ?? 10,
        waitingStatus: waitingStatus,
        pendingStatus: pendingStatus,
        startTime: startTime,
        endTime: endTime,
        mode: mode,
        type: type,
        types: types,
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

     */
    return _responseEntity;
  }

  /// 获取出账金额、手续费
  Future<UserPayAllSum> getUserPayAllSum({required String mode}) async {
    UserPayAllSum _userPayALLSum = UserPayAllSum();
    /*
    try {
      final _result = await _profitRepository.getUserPayAllSum(mode);
      if (_result.result && _result.data != null) {
        _userPayALLSum = _result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getUserPayAllSum',
        error: e,
      );
    }

     */
    final result = await HttpControl()
        .get<UserPayAllSum>(ApiProfit.userPayAllSum, data: {"mode": mode});
    if (result != null) {
      _userPayALLSum = result;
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
    /*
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

     */

    final result = await HttpControl()
        .get<BillOutsResponse>(ApiProfit.billOutsList, data: {
      "pageIndex": pageIndex,
      "pageLimit": pageLimit,
      "startTime": startTime,
      "endTime": endTime,
    });

    if (result != null) {
      _userPayALLSum = result;
    }

    return _userPayALLSum;
  }

  /// 获取用户提现总计
  Future<String> getUserBillOutSum() async {
    String str = '';
    /*
    try {
      final _result = await _profitRepository.getUserBilloutSum();
      if (_result.result) {
        str = _result.data!['income'].toString();
      }
    } catch (e) {
      Logger().debug('getUserBilloutSum', error: e);
    }

     */

    final result = await HttpControl().get<Map>(ApiProfit.userBillOutSum);
    if (result != null) {
      str = result['income'].toString();
    }
    return str;
  }

  /// 获取未到账列表
  Future<List<UnArrivalInfo>> getOutstandingOrderList(
      String pageIndex, String pageLimit) async {
    List<UnArrivalInfo> _unArrivalInfo = [];
    /*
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

     */
    final result = await HttpControl()
        .get<List<UnArrivalInfo>>(ApiProfit.outstandingOrderList, data: {
      "skip": pageIndex,
      "limit": pageLimit,
    });
    if (result != null) {
      _unArrivalInfo = result;
    }
    return _unArrivalInfo;
  }

  /// 获取用户默认银行卡
  Future<DefaultBankCard> getDefaultBankcard() async {
    var defaultBankcard = DefaultBankCard();
    /*
    try {
      final _result = await _profitRepository.getDefaultBankcard();
      if (_result.result && _result.data != null) {
        defaultBankcard = _result.data!;
      }
    } catch (e) {
      Logger().debug('getDefaultBankcard', error: e);
    }

     */

    final result =
        await HttpControl().get<DefaultBankCard>(ApiProfit.bankCardDefault);
    if (result != null) {
      defaultBankcard = result;
    }

    return defaultBankcard;
  }

  /// 用户提现
  /*
  Future<ApiClientResult> userPayAll(String bankCardId) async {
    ApiClientResult apiClientResult =
        const ApiClientResult<Map<dynamic, dynamic>>();
    //创建时间对象，获取当前时间
    final now = DateTime.now();
    final time = DateTime.fromMillisecondsSinceEpoch(now.millisecondsSinceEpoch)
        .format(format: "yyyy-MM-dd HH:mm:ss");
    try {
      apiClientResult = await _profitRepository.userPayAll(
        mode: "order",
        memo: '掌创人生个人提现',
        bankCardId: bankCardId,
        time: time,
      );
    } catch (e) {
      Logger().debug('userPayAll', error: e);
    }
    return apiClientResult;
  }

   */
  /// 用户提现
  Future<bool> userPayAll(String bankCardId) async {
    final now = DateTime.now();
    final time = DateTime.fromMillisecondsSinceEpoch(now.millisecondsSinceEpoch)
        .format(format: "yyyy-MM-dd HH:mm:ss");

    final result =
        await HttpControl().post<ResultInfo>(ApiProfit.userPayAll, data: {
      "mode": "order",
      "memo": '掌创人生个人提现',
      "bankCardId": bankCardId,
      "time": time,
    });

    return result?.result ?? false;
  }

  /// 用户提现
  /*
  Future<ApiClientResult> merchantPayAll(String bankCardId) async {
    ApiClientResult apiClientResult =
        const ApiClientResult<Map<dynamic, dynamic>>();
    //创建时间对象，获取当前时间
    final now = DateTime.now();
    final time = DateTime.fromMillisecondsSinceEpoch(now.millisecondsSinceEpoch)
        .format(format: "yyyy-MM-dd HH:mm:ss");
    try {
      apiClientResult = await _profitRepository.merchantPayAll(
        mode: "merchant",
        memo: '掌创人生企业提现',
        bankCardId: bankCardId,
        time: time,
      );
    } catch (e) {
      Logger().debug('userPayAll', error: e);
    }
    return apiClientResult;
  }

   */

  /// 用户提现
  Future<bool> merchantPayAll(String bankCardId) async {
    final now = DateTime.now();
    final time = DateTime.fromMillisecondsSinceEpoch(now.millisecondsSinceEpoch)
        .format(format: "yyyy-MM-dd HH:mm:ss");

    final result =
        await HttpControl().post<ResultInfo>(ApiProfit.merchantPayAll, data: {
      "mode": "merchant",
      "memo": '掌创人生企业提现',
      "bankCardId": bankCardId,
      "time": time,
    });

    return result?.result ?? false;
  }

  /// 获取收支记录
  /*
  Future<UnExamineInfo> getIncomeAndPay({
    required int typeIndex,
    int? secondTypeIndex,
    int? index,
    int? limit,
    String? startTime,
    String? endTime,
  }) async {
    ApiClientResult<UnExamineInfo> _result = const ApiClientResult();
    try {
      // 0全部 1打赏（0全部 1收到的 2给ta的） 2商品购买 3商品售卖
      // 4提成分润（0all 1全民赚佣 2合伙人提成 3推广收益） 5售后退款

      final data = {
        "index": index ?? 1,
        "limit": limit ?? 10,
        "startTime": startTime,
        "endTime": endTime,
      };

      switch (typeIndex) {
        case 0:
          {
            _result = await _profitRepository.getUnreviewedList(
                index: index ?? 1,
                limit: limit ?? 10,
                startTime: startTime,
                endTime: endTime,
                types: "['type_pay','type_income','type_refund']");
          }
          break;
        case 1:
          {
            if (secondTypeIndex == 0) {
              _result = await _profitRepository.getUnreviewedList(
                  index: index ?? 1,
                  limit: limit ?? 10,
                  startTime: startTime,
                  endTime: endTime,
                  relationType: "relation_type_gift",
                  types: "['type_pay','type_income']");
            }
            if (secondTypeIndex == 1) {
              _result = await _profitRepository.getUnreviewedList(
                  index: index ?? 1,
                  limit: limit ?? 10,
                  startTime: startTime,
                  endTime: endTime,
                  relationType: "relation_type_gift",
                  type: 'type_income');
            }
            if (secondTypeIndex == 2) {
              _result = await _profitRepository.getUnreviewedList(
                  index: index ?? 1,
                  limit: limit ?? 10,
                  startTime: startTime,
                  endTime: endTime,
                  relationType: "relation_type_gift",
                  type: 'type_pay',
                  statuses: "['4']");
            }
          }
          break;
        case 2:
          {
            _result = await _profitRepository.getUnreviewedList(
                index: index ?? 1,
                limit: limit ?? 10,
                startTime: startTime,
                endTime: endTime,
                relationType: "relation_type_customer_order",
                type: 'type_pay',
                statuses: "['4']");
          }
          break;
        case 3:
          {
            _result = await _profitRepository.getUnreviewedList(
                index: index ?? 1,
                limit: limit ?? 10,
                startTime: startTime,
                endTime: endTime,
                relationType: "relation_type_customer_order",
                type: 'type_income',
                batchNums:
                    "['customer_order_income','customer_order_income_supply']");
          }
          break;
        case 4:
          {
            //0全部 1全民赚佣 2合伙人提成 3推广收益
            String? batchNums;
            switch (secondTypeIndex) {
              case 0:
                {
                  batchNums =
                      "['customer_order_bonus','customer_order_member_bonus','customer_order_manager_bonus','promoter_income','promoter_owner_income','promoter_owner_super_income','promoter_owner_level3_income','customer_order_income','customer_order_income_supply']";
                }
                break;
              case 1:
                {
                  batchNums = "['customer_order_bonus']";
                }
                break;
              case 2:
                {
                  batchNums =
                      "['customer_order_member_bonus','customer_order_manager_bonus']";
                }
                break;
              case 3:
                {
                  batchNums =
                      "['promoter_income','promoter_owner_income','promoter_owner_super_income','promoter_owner_level3_income']";
                }
                break;
            }
            _result = await _profitRepository.getUnreviewedList(
                index: index ?? 1,
                limit: limit ?? 10,
                startTime: startTime,
                endTime: endTime,
                relationType: "relation_type_customer_order",
                type: 'type_income',
                batchNums: batchNums);
          }
          break;
        case 5:
          {
            _result = await _profitRepository.getUnreviewedList(
                index: index ?? 1,
                limit: limit ?? 10,
                startTime: startTime,
                endTime: endTime ?? DateTime.now().toString().substring(0, 19),
                relationType: "relation_type_customer_order",
                type: "type_refund",
                statuses: "['1','2','3','4']");
          }
          break;
      }
    } catch (e) {
      Logger().debug(
        'getIncomeAndPay',
        error: e,
      );
    }
    return _result.data!;
  }

   */

  /// 获取收支记录
  Future<UnExamineInfo> getIncomeAndPay({
    required int typeIndex,
    int? secondTypeIndex,
    int? index,
    int? limit,
    String? startTime,
    String? endTime,
  }) async {
    // 0全部 1打赏（0全部 1收到的 2给ta的） 2商品购买 3商品售卖
    // 4提成分润（0all 1全民赚佣 2合伙人提成 3推广收益） 5售后退款

    final data = {
      "index": index ?? 1,
      "limit": limit ?? 10,
      "startTime": startTime,
      "endTime": endTime,
    };

    switch (typeIndex) {
      case 0:
        {
          data["types"] = "['type_pay','type_income','type_refund']";
        }
        break;
      case 1:
        {
          if (secondTypeIndex == 0) {
            data["types"] = "['type_pay','type_income']";
            data["relationType"] = "relation_type_gift";
          }
          if (secondTypeIndex == 1) {
            data["type"] = 'type_income';
            data["relationType"] = "relation_type_gift";
          }
          if (secondTypeIndex == 2) {
            data["type"] = 'type_pay';
            data["relationType"] = "relation_type_gift";
            data["statuses"] = "['4']";
          }
        }
        break;
      case 2:
        {
          data["type"] = 'type_pay';
          data["relationType"] = "relation_type_customer_order";
          data["statuses"] = "['4']";
        }
        break;
      case 3:
        {
          data["type"] = 'type_income';
          data["relationType"] = "relation_type_customer_order";
          data["batchNums"] =
              "['customer_order_income','customer_order_income_supply']";
        }
        break;
      case 4:
        {
          //0全部 1全民赚佣 2合伙人提成 3推广收益
          String? batchNums;
          switch (secondTypeIndex) {
            case 0:
              {
                batchNums =
                    "['customer_order_bonus','customer_order_member_bonus','customer_order_manager_bonus','promoter_income','promoter_owner_income','promoter_owner_super_income','promoter_owner_level3_income','customer_order_income','customer_order_income_supply']";
              }
              break;
            case 1:
              {
                batchNums = "['customer_order_bonus']";
              }
              break;
            case 2:
              {
                batchNums =
                    "['customer_order_member_bonus','customer_order_manager_bonus']";
              }
              break;
            case 3:
              {
                batchNums =
                    "['promoter_income','promoter_owner_income','promoter_owner_super_income','promoter_owner_level3_income']";
              }
              break;
          }

          data["type"] = 'type_income';
          data["relationType"] = "relation_type_customer_order";
          data["batchNums"] = batchNums;
        }
        break;
      case 5:
        {
          data["type"] = 'type_refund';
          data["relationType"] = "relation_type_customer_order";
          data["statuses"] = "['1','2','3','4']";
          data["endTime"] =
              endTime ?? DateTime.now().toString().substring(0, 19);
        }
        break;
    }

    // if (data["startTime"] != null) {
    //   data.remove("startTime");
    // }
    // if (data["endTime"] != null) {
    //   data.remove("endTime");
    // }
    // if (data["batchNums"] != null) {
    //   data.remove("batchNums");
    // }

    data.removeWhere((key, value) => value == "" || value == null);

    final result = await HttpControl()
        .get<UnExamineInfo>(ApiProfit.userSettlements, data: data);

    return result ?? UnExamineInfo();
  }

  /// 获取收支记录统计
  /*
  Future<Map> getSum({
    required int typeIndex,
    int? secondTypeIndex,
    String? startTime,
    String? endTime,
  }) async {
    ApiClientResult<Map<dynamic, dynamic>> _result = const ApiClientResult();
    Map<dynamic, dynamic> map = <dynamic, dynamic>{};
    try {
      // 0全部 1打赏（0全部 1收到的 2给ta的） 2商品购买 3商品售卖
      // 4提成分润（0all 1全民赚佣 2合伙人提成 3推广收益） 5售后退款
      switch (typeIndex) {
        case 0:
          {
            _result = await _profitRepository.getSum(
                startTime: startTime,
                endTime: endTime ?? DateTime.now().toString().substring(0, 19),
                types: "['type_pay','type_income','type_refund']");
          }
          break;
        case 1:
          {
            if (secondTypeIndex == 0) {
              _result = await _profitRepository.getSum(
                  startTime: startTime,
                  endTime: endTime,
                  relationType: "relation_type_gift",
                  types: "['type_pay','type_income']");
            }
            if (secondTypeIndex == 1) {
              _result = await _profitRepository.getSum(
                  startTime: startTime,
                  endTime: endTime,
                  relationType: "relation_type_gift",
                  type: 'type_income');
            }
            if (secondTypeIndex == 2) {
              _result = await _profitRepository.getSum(
                  startTime: startTime,
                  endTime: endTime,
                  relationType: "relation_type_gift",
                  type: 'type_pay',
                  statuses: "['4']");
            }
          }
          break;
        case 2:
          {
            _result = await _profitRepository.getSum(
                startTime: startTime,
                endTime: endTime,
                relationType: "relation_type_customer_order",
                type: 'type_pay',
                statuses: "['4']");
          }
          break;
        case 3:
          {
            _result = await _profitRepository.getSum(
                startTime: startTime,
                endTime: endTime,
                relationType: "relation_type_customer_order",
                type: 'type_income',
                batchNums:
                    "['customer_order_income','customer_order_income_supply']");
          }
          break;
        case 4:
          {
            //0全部 1全民赚佣 2合伙人提成 3推广收益
            String? batchNums;
            switch (secondTypeIndex) {
              case 0:
                {
                  batchNums =
                      "['customer_order_bonus','customer_order_member_bonus','customer_order_manager_bonus','promoter_income','promoter_owner_income','promoter_owner_super_income','promoter_owner_level3_income','customer_order_income','customer_order_income_supply']";
                }
                break;
              case 1:
                {
                  batchNums = "['customer_order_bonus']";
                }
                break;
              case 2:
                {
                  batchNums =
                      "['customer_order_member_bonus','customer_order_manager_bonus']";
                }
                break;
              case 3:
                {
                  batchNums =
                      "['promoter_income','promoter_owner_income','promoter_owner_super_income','promoter_owner_level3_income']";
                }
                break;
            }
            _result = await _profitRepository.getSum(
                startTime: startTime,
                endTime: endTime,
                relationType: "relation_type_customer_order",
                type: 'type_income',
                batchNums: batchNums);
          }
          break;
        case 5:
          {
            _result = await _profitRepository.getSum(
                startTime: startTime,
                endTime: endTime,
                relationType: "relation_type_customer_order",
                type: "type_refund",
                statuses: "['1','2','3','4']");
          }
          break;
      }
      if (_result.result && _result.data != null) {
        map = _result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getIncomeAndPay',
        error: e,
      );
    }
    return map;
  }

   */

  /// 获取收支记录统计
  Future<Map> getSum({
    required int typeIndex,
    int? secondTypeIndex,
    String? startTime,
    String? endTime,
  }) async {
    final data = {
      "startTime": startTime,
      "endTime": endTime,
    };
    // 0全部 1打赏（0全部 1收到的 2给ta的） 2商品购买 3商品售卖
    // 4提成分润（0all 1全民赚佣 2合伙人提成 3推广收益） 5售后退款
    switch (typeIndex) {
      case 0:
        {
          data["endTime"] =
              endTime ?? DateTime.now().toString().substring(0, 19);
          data["types"] = "['type_pay','type_income','type_refund']";
        }
        break;
      case 1:
        {
          if (secondTypeIndex == 0) {
            data["types"] = "['type_pay','type_income']";
            data["relationType"] = "relation_type_gift";
          }
          if (secondTypeIndex == 1) {
            data["type"] = "type_income";
            data["relationType"] = "relation_type_gift";
          }
          if (secondTypeIndex == 2) {
            data["type"] = "type_pay";
            data["relationType"] = "relation_type_gift";
            data["statuses"] = "['4']";
          }
        }
        break;
      case 2:
        {
          data["type"] = "type_pay";
          data["relationType"] = "relation_type_customer_order";
          data["statuses"] = "['4']";
        }
        break;
      case 3:
        {
          data["type"] = "type_income";
          data["relationType"] = "relation_type_customer_order";
          data["batchNums"] =
              "['customer_order_income','customer_order_income_supply']";
        }
        break;
      case 4:
        {
          //0全部 1全民赚佣 2合伙人提成 3推广收益
          String? batchNums;
          switch (secondTypeIndex) {
            case 0:
              {
                batchNums =
                    "['customer_order_bonus','customer_order_member_bonus','customer_order_manager_bonus','promoter_income','promoter_owner_income','promoter_owner_super_income','promoter_owner_level3_income','customer_order_income','customer_order_income_supply']";
              }
              break;
            case 1:
              {
                batchNums = "['customer_order_bonus']";
              }
              break;
            case 2:
              {
                batchNums =
                    "['customer_order_member_bonus','customer_order_manager_bonus']";
              }
              break;
            case 3:
              {
                batchNums =
                    "['promoter_income','promoter_owner_income','promoter_owner_super_income','promoter_owner_level3_income']";
              }
              break;
          }
          data["type"] = "type_income";
          data["relationType"] = "relation_type_customer_order";
          data["batchNums"] = batchNums ?? "";
        }
        break;
      case 5:
        {
          data["type"] = "type_refund";
          data["relationType"] = "relation_type_customer_order";
          data["statuses"] = "['1','2','3','4']";
        }
        break;
    }

    // if (data["startTime"]!.isEmpty) {
    //   data.remove("startTime");
    // }
    // if (data["endTime"]!.isEmpty) {
    //   data.remove("endTime");
    // }
    // if (data["batchNums"]!.isEmpty) {
    //   data.remove("batchNums");
    // }

    data.removeWhere((key, value) => value == "" || value == null);

    final result =
        await HttpControl().get<Map>(ApiProfit.userSettlementSum, data: data);

    return result ?? <dynamic, dynamic>{};
  }

  /// 扫描身份证  configure  0正面 1背面
  /*
  Future<ApiClientResult<IdCardInfo>> scanIdCard(
      {required String url, int? configure = 0}) async {
    ApiClientResult<IdCardInfo> idCardInfo =
        const ApiClientResult<IdCardInfo>();
    try {
      final _result = await _profitRepository.scanIdCard(
          imageUrl: url, configure: configure == 0 ? "face" : "back");
      if (_result.result && _result.data != null) {
        idCardInfo = _result;
      }
    } catch (e) {
      Logger().debug('scanIdCard', error: e);
    }
    return idCardInfo;
  }

   */

  /// 扫描身份证  configure  0正面 1背面
  Future<IdCardInfo> scanIdCard(
      {required String url, int? configure = 0}) async {
    final result = await HttpControl().post<IdCardInfo>(ApiProfit.scanIdCard,
        data: {"imageUrl": url, "configure": configure == 0 ? "face" : "back"});

    return result ?? IdCardInfo();
  }

  /// 扫描银行卡
  Future<Map<dynamic, dynamic>> scanBankcard({required String url}) async {
    /*
    try {
      final _result = await _profitRepository.scanBankcard(imageUrl: url);
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug('scanBankcard', error: e);
    }
    return <dynamic, dynamic>{};

     */

    final result = await HttpControl()
        .post<Map>(ApiProfit.scanBankcard, data: {"imageUrl": url});
    return result ?? <dynamic, dynamic>{};
  }
}
