import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_count_credit_code_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promote_service.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// create by 韦斌 on 2021/8/16 17:20
/// 说明: 资质认证控制器
class CertificationController extends GetxController with PromoteService {
  /// 初始化
  CertificationController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    getCertLists();
  }

  /// ----------
  /// 营业执照
  /// ----------

  /// 营业执照统一信用码
  final _licenseNum = "".obs;

  /// 获取营业执照统一信用码
  String get licenseNum => _licenseNum.value;

  /// 设置营业执照统一信用码
  set licenseNum(String value) {
    _licenseNum(value);
  }

  /// 营业执照
  final _license = "".obs;

  /// 获取营业执照
  String get license => _license.value;

  /// 设置营业执照
  set license(String value) {
    _license(value);
  }

  /// ----------
  /// 法人/经营者信息
  /// ----------

  /// 有效期
  final _validST = "".obs;

  /// 获取有效期
  String get validST => _validST.value;

  /// 设置有效期
  set validST(String value) {
    _validST(value);
  }

  /// 有效期
  final _validET = "".obs;

  /// 获取有效期
  String get validET => _validET.value;

  /// 设置有效期
  set validET(String value) {
    _validET(value);
  }

  /// 身份证正面
  final _idCardFront = "".obs;

  /// 获取身份证正面
  String get idCardFront => _idCardFront.value;

  /// 设置身份证正面
  set idCardFront(String value) {
    _idCardFront(value);
  }

  /// 身份证反面
  final _idCardBack = "".obs;

  /// 获取身份证反面
  String get idCardBack => _idCardBack.value;

  /// 设置身份证反面
  set idCardBack(String value) {
    _idCardBack(value);
  }

  /// 身份证名字
  final _idCardName = "".obs;

  /// 获取身份证名字
  String get idCardName => _idCardName.value;

  /// 设置身份证名字
  set idCardName(String value) {
    _idCardName(value);
  }

  /// 身份证号码
  final _idCardNumber = "".obs;

  /// 获取身份证号码
  String get idCardNumber => _idCardNumber.value;

  /// 设置身份证号码
  set idCardNumber(String value) {
    _idCardNumber(value);
  }

  /// ----------
  /// 绑定法人/委托代理人银行卡
  /// ----------

  /// 持卡人姓名
  final _bankCardName = "".obs;

  /// 获取持卡人姓名
  String get bankCardName => _bankCardName.value;

  /// 设置持卡人姓名
  set bankCardName(String value) {
    _bankCardName(value);
  }

  /// 身份证号码
  final _bankCardIdCardNum = "".obs;

  /// 获取身份证号码
  String get bankCardIdCardNum => _bankCardIdCardNum.value;

  /// 设置身份证号码
  set bankCardIdCardNum(String value) {
    _bankCardIdCardNum(value);
  }

  /// 银行卡卡号
  final _bankCardNum = "".obs;

  /// 获取银行卡卡号
  String get bankCardNum => _bankCardNum.value;

  /// 设置银行卡卡号
  set bankCardNum(String value) {
    _bankCardNum(value);
  }

  /// 银行预留手机号
  final _bankCardPhone = "".obs;

  /// 获取银行预留手机号
  String get bankCardPhone => _bankCardPhone.value;

  /// 设置银行预留手机号
  set bankCardPhone(String value) {
    _bankCardPhone(value);
  }

  /// ----------
  /// 授权委托书
  /// ----------

  /// 授权书
  final _authorization = "".obs;

  /// 获取授权书
  String get authorization => _authorization.value;

  /// 设置授权书
  set authorization(String value) {
    _authorization(value);
  }

  /// 授权日期
  final _authorizationDate = DateTime.now().obs;

  /// 获取授权日期
  DateTime get authorizationDate => _authorizationDate.value;

  /// 设置授权日期
  set authorizationDate(DateTime value) {
    _authorizationDate(value);
  }

  /// 统一信用码关联账号
  final _creditCodeRelated = GetCountCreditCodeResponseData().obs;

  /// 获取统一信用码关联账号
  GetCountCreditCodeResponseData get creditCodeRelated =>
      _creditCodeRelated.value;

  /// 设置统一信用码关联账号
  set creditCodeRelated(GetCountCreditCodeResponseData value) {
    _creditCodeRelated(value);
  }

  /// 获取用户验证清单
  Future<void> getCertLists() async {
    try {
      final result = await getCertList();

      if (result != null) {
        final int index = result.indexWhere((e) => e.type == "license");

        if (index != -1) {
          _idCardName(result[index].corpName ?? "");

          /// 有效期
          _validST(DateTime.fromMillisecondsSinceEpoch(
                  result[index].corpValidST ?? 0)
              .format(format: "yyyy-MM-dd"));

          _validET(DateTime.fromMillisecondsSinceEpoch(
                  result[index].corpValidET ?? 0)
              .format(format: "yyyy-MM-dd"));

          _authorizationDate(DateTime.fromMillisecondsSinceEpoch(
              result[index].authorizationDate ?? 0));

          _idCardNumber(result[index].corpIdCard ?? "");

          if (result[index].url != null) {
            _licenseNum(result[index].url);
            await getCountCreditCode(
              creditCode: result[index].url!,
            ).then((value) {
              if (value != null) {
                _creditCodeRelated(value);
              }
            });
          }

          if (result[index].bankCardData != null) {
            _bankCardName(result[index].bankCardData?.name ?? "");
            _bankCardIdCardNum(result[index].bankCardData?.idCard ?? "");
            _bankCardNum(result[index].bankCardData?.bankCard ?? "");
            _bankCardPhone(result[index].bankCardData?.phone ?? "");
          }

          /// 身份证正反面
          if (result[index].corpIdCardPic != null) {
            final List temp = json.decode(result[index].corpIdCardPic!) as List;
            if (temp.isNotEmpty && temp[0] != null) {
              _idCardFront(temp[0].toString());
            }
            if (temp.isNotEmpty && temp[1] != null) {
              _idCardBack(temp[1].toString());
            }
          }

          /// 营业执照和授权委托书
          if (result[index].urls != null) {
            final List temp = json.decode(result[index].urls!) as List;
            if (temp.isNotEmpty && temp[0] != null) {
              _license(temp[0].toString());
            }
            if (temp.isNotEmpty && temp[1] != null) {
              _authorization(temp[1].toString());
            }
          }
        }
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantBankCards',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取统计信用号绑定次数
  Future<void> getCountCreditCodes({
    required String creditCode,
  }) async {
    try {
      final _result = await getCountCreditCode(
        creditCode: creditCode,
      );

      if (_result != null) {
        _creditCodeRelated(_result);
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCountCreditCodes',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
