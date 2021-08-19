import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bankcard_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/profit_service.dart';

/// 控制器
class BankCardController extends GetxController with ProfitService {
  /// 构造
  BankCardController();

  /// 银行卡列表
  final dataList = <BankcardEntity>[].obs;

  /// 银行卡
  final _bankCard = BankcardEntity().obs;

  /// 银行卡
  set bankCard(BankcardEntity value) {
    _bankCard(value);
  }

  /// 银行卡
  BankcardEntity get bankCard => _bankCard.value;

  /// 默认银行卡
  final _defaultCard = BankcardEntity().obs;

  /// 默认银行卡
  BankcardEntity get defaultCard => _defaultCard.value;

  /// 默认银行卡
  set defaultCard(BankcardEntity value) {
    _defaultCard(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    // /// 有密码？
    // personalHavePin();
    // /// 验证密码
    // personalCheckPin('pin');
    // /// 获取银行卡列表
    // getBankcardList();
    // /// 添加银行卡/修改银行卡    添加时不需要传id,修改时需要
    // addBankCard(
    //   id: "430",
    //   name: "韦增杰",
    //   idCard: "452123199711113412",
    //   bankCard: "6216602600003531212",
    //   phone: "13687877147",
    //   isDefault: 0,
    // );
    // /// 解除绑定 参数 BankcardEntity.id
    // delBandCard("421");
    getBankCard();
  }

  /// 获取卡列表
  Future<void> getBankCard() async {
    getBankcardList().then((value) {
      dataList.addAll(value);
    });
  }

  /// 获取卡详情
  void getBankCardDetails(String cardId) {}

  /// 解绑银行卡
  void unBindBankCard() {
    delBandCard(bankCard.code);
  }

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
