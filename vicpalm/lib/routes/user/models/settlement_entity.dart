import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///  结算金额实体
class SettlementEntity with JsonConvert<SettlementEntity> {
  int? bankCards = 0;
  int? waiting = 0;
  int? settled = 0;
  int? pending = 0;
  int? faild = 0;
  @JSONField(name: "merchant_waiting")
  int? merchantWaiting = 0;
  @JSONField(name: "order_waiting")
  int? orderWaiting = 0;
  @JSONField(name: "order_pending")
  int? orderPending = 0;
  int? paying = 0;
  int? merchantBankCard = 0;
  @JSONField(name: "OutstandingOrdersIncome")
  int? outstandingOrdersIncome = 0;
  int? incomeWait = 0;
  @JSONField(name: "merchant_pending")
  int? merchantPending = 0;
  @JSONField(name: "merchant_withdraw")
  int? merchantWithdraw = 0;
  @JSONField(name: "merchant_incomeWait")
  int? merchantIncomeWait = 0;
}
