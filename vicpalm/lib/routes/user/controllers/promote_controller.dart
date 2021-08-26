import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_merchant_bank_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_qualification_and_identity_certification_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_settlement_sum_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promote_service.dart';

/// create by 韦斌 on 2021/8/16 17:23
/// 说明: 我的推广-控制器
class PromoteController extends GetxController with PromoteService {
  /// 初始化
  PromoteController();

  ///
  final info = (Get.arguments as Map<String, String>).obs;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();

    if (info["currentIndex"] != null) {
      _currentIndex(int.parse(info["currentIndex"]!));
    }
  }

  /// 初始化控制器
  Future<void> init() async {
    getSettlementSums();
    getCertification();
  }

  /// 下标
  final _currentIndex = 0.obs;

  /// 外界获取下标
  int get currentIndex => _currentIndex.value;

  /// 外界设置下标
  set currentIndex(int value) {
    _currentIndex(value);
  }

  /// 推广管理-收入和企业数下标
  final _manageCurrentIndex = 0.obs;

  ///
  int get manageCurrentIndex => _manageCurrentIndex.value;

  ///
  set manageCurrentIndex(int value) {
    _manageCurrentIndex(value);
  }

  /// 认证数据
  final _certification =
      GetQualificationAndIdentityCertificationResponseEntity().obs;

  /// 获取认证数据
  GetQualificationAndIdentityCertificationResponseEntity get certification =>
      _certification.value;

  /// 设置认证数据
  set certification(
      GetQualificationAndIdentityCertificationResponseEntity value) {
    _certification(value);
  }

  /// 结算金额
  final _settlementSum = GetSettlementSumResponseData().obs;

  /// 获取结算金额
  GetSettlementSumResponseData get settlementSum => _settlementSum.value;

  /// 设置结算金额
  set settlementSum(GetSettlementSumResponseData value) {
    _settlementSum(value);
  }

  /// 对公银行卡数据
  final _merchantBankCard = GetMerchantBankCardResponseData().obs;

  /// 获取对公银行卡数据
  GetMerchantBankCardResponseData get merchantBankCard =>
      _merchantBankCard.value;

  /// 设置对公银行卡数据
  set merchantBankCard(GetMerchantBankCardResponseData value) {
    _merchantBankCard(value);
  }

  /// 获取认证数据
  Future<void> getCertification() async {
    try {
      final result = await getQualificationAndIdentityCertification();

      if (result != null) {
        _certification(result);
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCertification',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取用户金额
  Future<void> getSettlementSums() async {
    try {
      final result = await getSettlementSum();

      if (result != null) {
        _settlementSum(result);
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getSettlementSums',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取对公银行卡
  Future<void> getMerchantBankCards() async {
    try {
      final result = await getMerchantBankCard();

      if (result != null) {
        _merchantBankCard(result);
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantBankCards',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
