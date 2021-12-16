import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bankcard_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bill_outs_response.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/default_bank_card.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/gift_history_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/id_card_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_arrival_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_examine_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/user_pay_all_sum.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

///收益相关服务
mixin ProfitService {
  /// 用户控制器
  final _userController = UserController();

  /// 登录用户详情
  UserInfoResponseData get userInfo => _userController.userInfo;

  /// 获取用户银行卡列表
  Future<List<BankcardEntity>> getBankcardList() async {
    List<BankcardEntity> _bankcardEntity = <BankcardEntity>[];
    try {
      final result = await ApiClient()
          .getResult<List<BankcardEntity>>(path: ApiProfit.bankCardList);
      if (result.data != null) {
        _bankcardEntity = result.data!;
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
      final result = await ApiClient()
          .postResult<bool>(path: ApiProfit.havePin, showLoading: true);
      if (result.data != null) {
        tag = result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return tag;
  }

  /// 验证用户支付密码
  Future<bool> personalCheckPin(String pin) async {
    bool tag = false;

    try {
      final result = await ApiClient().postResult<bool>(
          path: ApiProfit.checkPin,
          query: <String, String>{"pin": pin},
          showLoading: true);
      if (result.data != null) {
        tag = result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }

    return tag;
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
  Future<ApiClientResult?> addBankCard({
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

    try {
      final result = await ApiClient().postResult<ApiClientResult>(
        path: ApiProfit.bankCardAdd,
        query: data,
        showLoading: true,
      );
      return result;
    } catch (e) {
      Logger().debug(e);
    }
    return null;
  }

  /// 添加对公银行卡
  Future<ApiClientResult?> addMerchantBankCardService({
    required String merchantName,
    required String bankCard,
    required String bankName,
    required String phone,
    required String bankCode,
    required int isDefault,
    String? id,
  }) async {
    final data = {
      "merchantCode": userInfo.merchantCode!,
      "name": merchantName,
      "bankCard": bankCard,
      "bankName": bankName,
      "phone": phone,
      "bankCode": bankCode,
      "isDefault": isDefault,
      "isCompany": 1,
    };
    if (id != null) {
      data["id"] = id;
    }

    try {
      final result = await ApiClient().postResult<ApiClientResult>(
        showErrorToast: true,
        showLoading: true,
        path: ApiProfit.companyBankCardAdd,
        query: data,
      );
      return result;
    } catch (e) {
      Logger().debug(e);
    }
    return null;
  }

  /// 解除绑定
  Future<ApiClientResult?> delBandCard(String id) async {
    try {
      final result = await ApiClient().postResult<ApiClientResult>(
          showErrorToast: true,
          showLoading: true,
          path: ApiProfit.bankCardDel,
          query: <String, String>{"id": id});
      return result;
    } catch (e) {
      Logger().debug(e);
    }
    return null;
  }

  /// 获取未审核金额
  Future<UnExamineInfo> getUnreviewedList(int index, int type) async {
    UnExamineInfo _responseEntity = UnExamineInfo();
    try {
      final result = await ApiClient().getResult<UnExamineInfo>(
          path: ApiProfit.userSettlements,
          query: <String, dynamic>{
            "index": index,
            "limit": 10,
            "pendingStatus": true,
            "mode": type == 0 ? 'order' : "merchant"
          });

      if (result.data != null) {
        _responseEntity = result.data!;
      }
    } catch (e) {
      Logger().debug(e);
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

    try {
      final result = await ApiClient().getResult<UnExamineInfo>(
          path: ApiProfit.userSettlements, query: data);

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }

    return _responseEntity;
  }

  /// 获取出账金额、手续费
  Future<UserPayAllSum> getUserPayAllSum({required String mode}) async {
    UserPayAllSum _userPayALLSum = UserPayAllSum();
    try {
      final result = await ApiClient().postResult<UserPayAllSum>(
          showErrorToast: true,
          showLoading: true,
          path: ApiProfit.userPayAllSum,
          query: <String, String>{"mode": mode});

      if (result.data != null) {
        return result.data!;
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
      final result = await ApiClient().getResult<BillOutsResponse>(
          path: ApiProfit.billOutsList,
          query: <String, dynamic>{
            "pageIndex": pageIndex,
            "pageLimit": pageLimit,
            "startTime": startTime,
            "endTime": endTime,
          });

      if (result.data != null) {
        return result.data!;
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
  Future<String> getUserBillOutSum() async {
    String str = '0';

    try {
      final result =
          await ApiClient().getResult<Map>(path: ApiProfit.userBillOutSum);

      if (result.data != null) {
        return result.data!["income"].toString();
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
      final result = await ApiClient().getResult<List<UnArrivalInfo>>(
          path: ApiProfit.outstandingOrderList,
          query: <String, String>{
            "skip": pageIndex,
            "limit": pageLimit,
          });

      if (result.data != null) {
        return result.data!;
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
      final result = await ApiClient()
          .getResult<DefaultBankCard>(path: ApiProfit.bankCardDefault);

      if (result.data != null) {}
    } catch (e) {
      Logger().debug('getDefaultBankcard', error: e);
    }

    return defaultBankcard;
  }

  /// 用户提现
  Future<bool> userPayAll(String bankCardId) async {
    final now = DateTime.now();
    final time = DateTime.fromMillisecondsSinceEpoch(now.millisecondsSinceEpoch)
        .format(format: "yyyy-MM-dd HH:mm:ss");

    try {
      final result = await ApiClient().postResult<bool>(
          showLoading: true,
          showErrorToast: true,
          path: ApiProfit.userPayAll,
          query: <String, String>{
            "mode": "order",
            "memo": '掌创人生个人提现',
            "bankCardId": bankCardId,
            "time": time,
          });

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }

    return false;
  }

  /// 用户提现
  Future<bool> merchantPayAll(String bankCardId) async {
    final now = DateTime.now();
    final time = DateTime.fromMillisecondsSinceEpoch(now.millisecondsSinceEpoch)
        .format(format: "yyyy-MM-dd HH:mm:ss");

    try {
      final result = await ApiClient().postResult<bool>(
          showErrorToast: true,
          showLoading: true,
          path: ApiProfit.merchantPayAll,
          query: <String, String>{
            "mode": "merchant",
            "memo": '掌创人生企业提现',
            "bankCardId": bankCardId,
            "time": time,
          });

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }

    return false;
  }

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
    // 4提成分润（0all 1全民赚佣 2合伙人提成 3推广收益） 5售后退款 6红包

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
      case 6:
        {
          data["relationType"] = "relation_type_group";
          switch (secondTypeIndex) {
            case 0:
              {
                data["types"] = "['type_pay','type_income']";
              }
              break;
            case 1:
              {
                data["types"] = "['type_income']";
              }
              break;
            case 2:
              {
                data["types"] = "['type_pay']";
              }
              break;
          }
        }
        break;
    }

    data.removeWhere((key, value) => value == "" || value == null);

    try {
      final result = await ApiClient().getResult<UnExamineInfo>(
          path: ApiProfit.userSettlements, query: data);

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }

    return UnExamineInfo();
  }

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
    // 4提成分润（0all 1全民赚佣 2合伙人提成 3推广收益） 5售后退款 6红包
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
      case 6:
        {
          data["relationType"] = "relation_type_group";
          switch (secondTypeIndex) {
            case 0:
              {
                data["type"] = "['type_pay','type_income']";
              }
              break;
            case 1:
              {
                data["type"] = "['type_income']";
              }
              break;
            case 2:
              {
                data["type"] = "['type_pay']";
              }
              break;
          }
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
    try {
      final result = await ApiClient()
          .getResult<Map>(path: ApiProfit.userSettlementSum, query: data);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }

    return <dynamic, dynamic>{};
  }

  /// 扫描身份证  configure  0正面 1背面
  Future<IdCardInfo> scanIdCard(
      {required String url, int? configure = 0}) async {
    try {
      final result = await ApiClient().postResult<IdCardInfo>(
          path: ApiProfit.scanIdCard,
          showLoading: true,
          showErrorToast: true,
          query: <String, String>{
            "imageUrl": url,
            "configure": configure == 0 ? "face" : "back"
          });

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }

    return IdCardInfo();
  }

  /// 扫描银行卡
  Future<Map<dynamic, dynamic>> scanBankcard({required String url}) async {
    try {
      final result = await ApiClient().postResult<Map>(
        path: ApiProfit.scanBankcard,
        showErrorToast: true,
        query: <String, String>{"imageUrl": url},
        showLoading: true,
      );

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug('scanBankcard', error: e);
    }
    return <dynamic, dynamic>{};
  }

  /// 打赏收益详情
  Future<GiftHistoryEntity> getGiftHistoryService(
      {required String code}) async {
    try {
      final result = await ApiClient().getResult<GiftHistoryEntity>(
          path: ApiProfit.giftHistory, query: <String, String>{"code": code});

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug('scanBankcard', error: e);
    }
    return GiftHistoryEntity();
  }
}
