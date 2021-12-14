import 'package:com_weclubbing_vicpalm/routes/user/models/settlement_entity.dart';

settlementEntityFromJson(SettlementEntity data, Map<String, dynamic> json) {
  if (json['bankCards'] != null) {
    data.bankCards = json['bankCards'] is String
        ? int.tryParse(json['bankCards'])
        : json['bankCards'].toInt();
  }
  if (json['waiting'] != null) {
    data.waiting = json['waiting'] is String
        ? int.tryParse(json['waiting'])
        : json['waiting'].toInt();
  }
  if (json['settled'] != null) {
    data.settled = json['settled'] is String
        ? int.tryParse(json['settled'])
        : json['settled'].toInt();
  }
  if (json['pending'] != null) {
    data.pending = json['pending'] is String
        ? int.tryParse(json['pending'])
        : json['pending'].toInt();
  }
  if (json['faild'] != null) {
    data.faild = json['faild'] is String
        ? int.tryParse(json['faild'])
        : json['faild'].toInt();
  }
  if (json['merchant_waiting'] != null) {
    data.merchantWaiting = json['merchant_waiting'] is String
        ? int.tryParse(json['merchant_waiting'])
        : json['merchant_waiting'].toInt();
  }
  if (json['order_waiting'] != null) {
    data.orderWaiting = json['order_waiting'] is String
        ? int.tryParse(json['order_waiting'])
        : json['order_waiting'].toInt();
  }
  if (json['order_pending'] != null) {
    data.orderPending = json['order_pending'] is String
        ? int.tryParse(json['order_pending'])
        : json['order_pending'].toInt();
  }
  if (json['paying'] != null) {
    data.paying = json['paying'] is String
        ? int.tryParse(json['paying'])
        : json['paying'].toInt();
  }
  if (json['merchantBankCard'] != null) {
    data.merchantBankCard = json['merchantBankCard'] is String
        ? int.tryParse(json['merchantBankCard'])
        : json['merchantBankCard'].toInt();
  }
  if (json['OutstandingOrdersIncome'] != null) {
    data.outstandingOrdersIncome = json['OutstandingOrdersIncome'] is String
        ? int.tryParse(json['OutstandingOrdersIncome'])
        : json['OutstandingOrdersIncome'].toInt();
  }
  if (json['incomeWait'] != null) {
    data.incomeWait = json['incomeWait'] is String
        ? int.tryParse(json['incomeWait'])
        : json['incomeWait'].toInt();
  }
  if (json['merchant_pending'] != null) {
    data.merchantPending = json['merchant_pending'] is String
        ? int.tryParse(json['merchant_pending'])
        : json['merchant_pending'].toInt();
  }
  if (json['merchant_withdraw'] != null) {
    data.merchantWithdraw = json['merchant_withdraw'] is String
        ? int.tryParse(json['merchant_withdraw'])
        : json['merchant_withdraw'].toInt();
  }
  if (json['merchant_incomeWait'] != null) {
    data.merchantIncomeWait = json['merchant_incomeWait'] is String
        ? int.tryParse(json['merchant_incomeWait'])
        : json['merchant_incomeWait'].toInt();
  }
  return data;
}

Map<String, dynamic> settlementEntityToJson(SettlementEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['bankCards'] = entity.bankCards;
  data['waiting'] = entity.waiting;
  data['settled'] = entity.settled;
  data['pending'] = entity.pending;
  data['faild'] = entity.faild;
  data['merchant_waiting'] = entity.merchantWaiting;
  data['order_waiting'] = entity.orderWaiting;
  data['order_pending'] = entity.orderPending;
  data['paying'] = entity.paying;
  data['merchantBankCard'] = entity.merchantBankCard;
  data['OutstandingOrdersIncome'] = entity.outstandingOrdersIncome;
  data['incomeWait'] = entity.incomeWait;
  data['merchant_pending'] = entity.merchantPending;
  data['merchant_withdraw'] = entity.merchantWithdraw;
  data['merchant_incomeWait'] = entity.merchantIncomeWait;
  return data;
}
