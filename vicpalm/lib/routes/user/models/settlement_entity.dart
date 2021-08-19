import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///  结算金额实体
class SettlementEntity with JsonConvert<SettlementEntity> {
  late int bankCards = 0;
  late int waiting = 0;
  late int settled = 0;
  late int pending = 0;
  late int faild = 0;
  @JSONField(name: "merchant_waiting")
  late int merchantWaiting = 0;
  @JSONField(name: "order_waiting")
  late int orderWaiting = 0;
  @JSONField(name: "order_pending")
  late int orderPending = 0;
  late int paying = 0;
  late int merchantBankCard = 0;
  @JSONField(name: "OutstandingOrdersIncome")
  late int outstandingOrdersIncome = 0;
  late int incomeWait = 0;
  @JSONField(name: "merchant_pending")
  late int merchantPending = 0;
}
