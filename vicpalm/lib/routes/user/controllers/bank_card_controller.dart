import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bankcard_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/profit_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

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

  /// 刷新控制器
  final listController = DSListController<BankcardEntity>();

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
  }

  /// 获取卡列表
  Future<DSListRequestNetworkResult<BankcardEntity>> getBankCardData(
      int page) async {
    final result = await getBankcardList();

    dataList.clear();
    dataList.addAll(result);
    for (final temp in dataList) {
      if (temp.isDefault == 1) {
        defaultCard = temp;
      }
    }

    return DSListRequestNetworkResult<BankcardEntity>(
      noMore: true,
      data: result,
    );
  }

  /// 获取卡列表
  Future<void> getBankCard() async {
    dataList.clear();
    await getBankcardList().then((value) {
      dataList.clear();
      dataList.addAll(value);
      for (final temp in dataList) {
        if (temp.isDefault == 1) {
          defaultCard = temp;
        }
      }
    });
  }

  /// 获取卡详情
  void getBankCardDetails(String cardId) {}

  /// 解绑银行卡
  Future<bool> unBindBankCard() async {
    // final ApiClientResult<bool> result = await delBandCard(bankCard.id ?? "");
    // if (result.result) {
    //   DSToast.show(text: "操作成功");
    //   Get.back<dynamic>();
    // } else {
    //   DSToast.show(text: result.message);
    // }

    final result = await delBandCard(bankCard.id ?? "");
    return result;
  }

  /// 编辑银行卡
  Future<bool> editBankCard(
      {String? cardId,
      required String cardNo,
      required String idNo,
      required String phone,
      required String name,
      bool isDefault = false}) async {
    /*
    late ApiClientResult<bool> result;
    if (cardId == null) {
      /// 添加
      result = await addBankCard(
          name: name,
          idCard: idNo,
          bankCard: cardNo,
          phone: phone,
          isDefault: isDefault ? 1 : 0);
    } else {
      /// 编辑
      result = await addBankCard(
          id: cardId,
          name: name,
          idCard: idNo,
          bankCard: cardNo,
          phone: phone,
          isDefault: isDefault ? 1 : 0);
    }

    if (result.result) {
      DSToast.show(text: "操作成功");
      return true;
    } else {
      DSToast.show(text: result.message);
      return false;
    }

     */

    ApiClientResult? result;
    if (cardId == null) {
      /// 添加
      result = await addBankCard(
          name: name,
          idCard: idNo,
          bankCard: cardNo,
          phone: phone,
          isDefault: isDefault ? 1 : 0);
    } else {
      /// 编辑
      result = await addBankCard(
          id: cardId,
          name: name,
          idCard: idNo,
          bankCard: cardNo,
          phone: phone,
          isDefault: isDefault ? 1 : 0);
    }

    if (result == null) {
      DSToast.show(text: "数据返回错误，请联系管理员");
      return false;
    }
    if (result.result) {
      DSToast.show(text: "操作成功");
    } else {
      DSToast.show(text: result.message ?? "操作失败");
    }
    return result.result;
  }

  /// 编辑对公银行卡
  Future<bool> editMerchantBankCard({
    required String merchantName,
    required String bankCard,
    required String phone,
    required String bankCode,
    String? id,
  }) async {
    late bool result;
    if (id == null) {
      /// 添加
      result = await addMerchantBankCardService(
          merchantName: merchantName,
          bankCard: bankCard,
          phone: phone,
          bankCode: bankCode);
    } else {
      /// 编辑
      result = await addMerchantBankCardService(
          merchantName: merchantName,
          bankCard: bankCard,
          phone: phone,
          bankCode: bankCode,
          id: id);
    }

    if (result) {
      DSToast.show(text: "操作成功");
    }
    return result;
  }

  /// 判断是否有密码
  Future<bool> hadPassword() async {
    final bool result = await personalHavePin();
    return result;
  }

  /// 验证支付密码
  Future<bool> checkPassword(String password) async {
    /*
    final ApiClientResult<bool> result =
        await personalCheckPin(Util.md5(password) ?? "");

    if (result.data ?? false) {
      return true;
    } else {
      DSToast.show(text: result.message);
      return false;
    }

     */
    final bool result = await personalCheckPin(Util.md5(password) ?? "");
    return result;
  }

  /// 扫描银行卡
  Future<Map<dynamic, dynamic>> getScanBankcard({required String url}) async {
    return await scanBankcard(url: url);
  }
}
