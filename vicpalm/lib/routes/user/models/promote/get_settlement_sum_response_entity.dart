import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class GetSettlementSumResponseData
    with JsonConvert<GetSettlementSumResponseData> {
  int? bankCards;
  int? waiting;
  int? settled;
  int? pending;
  int? faild;
  @JSONField(name: "merchant_waiting")
  int? merchantWaiting;
  @JSONField(name: "order_waiting")
  int? orderWaiting;
  @JSONField(name: "order_pending")
  int? orderPending;
  int? paying;
  int? merchantBankCard;
  @JSONField(name: "OutstandingOrdersIncome")
  int? outstandingOrdersIncome;
  int? incomeWait;
  @JSONField(name: "merchant_pending")
  int? merchantPending;
}
