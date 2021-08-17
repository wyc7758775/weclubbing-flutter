import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///  结算金额实体
class SettlementEntity with JsonConvert<SettlementEntity> {
  late int bankCards;
  late int waiting;
  late int settled;
  late int pending;
  late int faild;
  @JSONField(name: "merchant_waiting")
  late int merchantWaiting;
  @JSONField(name: "order_waiting")
  late int orderWaiting;
  @JSONField(name: "order_pending")
  late int orderPending;
  late int paying;
  late int merchantBankCard;
  @JSONField(name: "OutstandingOrdersIncome")
  late int outstandingOrdersIncome;
  late int incomeWait;
  @JSONField(name: "merchant_pending")
  late int merchantPending;
}
