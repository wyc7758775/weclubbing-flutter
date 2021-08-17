import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bank_card_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';

/// 控制器
class BankCardController extends GetxController with UserService {
  /// 构造
  BankCardController();

  /// 银行卡列表
  final dataList = <BankCardInfo>[].obs;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    getBankCardList();
  }

  /// 获取卡列表
  Future<void> getBankCardList() async {}

  /// 获取卡详情
  void getBankCardDetails(String cardId) {}

  /// 解绑银行卡
  void unBindBankCard() {}

  /// 编辑银行卡
  void editBankCard(
      {String? cardId,
      required String cardNo,
      required String idNo,
      required String phone,
      required String name,
      bool isDefault = false}) {
    if (cardId == null) {
      /// 添加
    } else {
      /// 编辑
    }
  }
}
