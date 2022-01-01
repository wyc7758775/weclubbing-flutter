import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

///  预充值控制器
class RechargeController extends GetxController {
  ///  构造
  RechargeController();

  ///  累计充值金额
  final _countMoney = 0.obs;

  ///  累计充值金额
  int get countMoney => _countMoney.value;
  set countMoney(int value) {
    _countMoney(value);
  }

  ///  可用金额
  final _balance = 0.obs;

  ///  可用金额
  int get balance => _balance.value;
  set balance(int value) {
    _balance(value);
  }
}
