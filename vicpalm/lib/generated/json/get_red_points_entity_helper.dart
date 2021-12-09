import 'package:com_weclubbing_vicpalm/routes/red_point/models/get_red_points_entity.dart';

getRedPointsEntityFromJson(GetRedPointsEntity data, Map<String, dynamic> json) {
  if (json['waitingEventCount'] != null) {
    data.waitingEventCount = json['waitingEventCount'] is String
        ? int.tryParse(json['waitingEventCount'])
        : json['waitingEventCount'].toInt();
  }
  if (json['agentProductCount'] != null) {
    data.agentProductCount = json['agentProductCount'] is String
        ? int.tryParse(json['agentProductCount'])
        : json['agentProductCount'].toInt();
  }
  if (json['minePromoterTeamCount'] != null) {
    data.minePromoterTeamCount = json['minePromoterTeamCount'] is String
        ? int.tryParse(json['minePromoterTeamCount'])
        : json['minePromoterTeamCount'].toInt();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? int.tryParse(json['channel'])
        : json['channel'].toInt();
  }
  if (json['publishedProductCount'] != null) {
    data.publishedProductCount = json['publishedProductCount'] is String
        ? int.tryParse(json['publishedProductCount'])
        : json['publishedProductCount'].toInt();
  }
  if (json['offShelfEventCount'] != null) {
    data.offShelfEventCount = json['offShelfEventCount'] is String
        ? int.tryParse(json['offShelfEventCount'])
        : json['offShelfEventCount'].toInt();
  }
  if (json['orderBusinessReceiveCount'] != null) {
    data.orderBusinessReceiveCount = json['orderBusinessReceiveCount'] is String
        ? int.tryParse(json['orderBusinessReceiveCount'])
        : json['orderBusinessReceiveCount'].toInt();
  }
  if (json['groupApplyCount'] != null) {
    data.groupApplyCount = json['groupApplyCount'] is String
        ? int.tryParse(json['groupApplyCount'])
        : json['groupApplyCount'].toInt();
  }
  if (json['exchangeClerkApplyCount'] != null) {
    data.exchangeClerkApplyCount = json['exchangeClerkApplyCount'] is String
        ? int.tryParse(json['exchangeClerkApplyCount'])
        : json['exchangeClerkApplyCount'].toInt();
  }
  if (json['merchantTypeStatus'] != null) {
    data.merchantTypeStatus = json['merchantTypeStatus'] is String
        ? int.tryParse(json['merchantTypeStatus'])
        : json['merchantTypeStatus'].toInt();
  }
  if (json['unpublishedEventCount'] != null) {
    data.unpublishedEventCount = json['unpublishedEventCount'] is String
        ? int.tryParse(json['unpublishedEventCount'])
        : json['unpublishedEventCount'].toInt();
  }
  if (json['offShelfByAgentEventCount'] != null) {
    data.offShelfByAgentEventCount = json['offShelfByAgentEventCount'] is String
        ? int.tryParse(json['offShelfByAgentEventCount'])
        : json['offShelfByAgentEventCount'].toInt();
  }
  if (json['selfSellingWaitingEventCount'] != null) {
    data.selfSellingWaitingEventCount =
        json['selfSellingWaitingEventCount'] is String
            ? int.tryParse(json['selfSellingWaitingEventCount'])
            : json['selfSellingWaitingEventCount'].toInt();
  }
  if (json['docsStatus'] != null) {
    data.docsStatus = json['docsStatus'] is String
        ? int.tryParse(json['docsStatus'])
        : json['docsStatus'].toInt();
  }
  if (json['clerkApplyCount'] != null) {
    data.clerkApplyCount = json['clerkApplyCount'] is String
        ? int.tryParse(json['clerkApplyCount'])
        : json['clerkApplyCount'].toInt();
  }
  if (json['agentSellPriceChangeCount'] != null) {
    data.agentSellPriceChangeCount = json['agentSellPriceChangeCount'] is String
        ? int.tryParse(json['agentSellPriceChangeCount'])
        : json['agentSellPriceChangeCount'].toInt();
  }
  if (json['promotionRevenueBillCount'] != null) {
    data.promotionRevenueBillCount = json['promotionRevenueBillCount'] is String
        ? int.tryParse(json['promotionRevenueBillCount'])
        : json['promotionRevenueBillCount'].toInt();
  }
  if (json['clerkCount'] != null) {
    data.clerkCount = json['clerkCount'] is String
        ? int.tryParse(json['clerkCount'])
        : json['clerkCount'].toInt();
  }
  if (json['merchant'] != null) {
    data.merchant = json['merchant'] is String
        ? int.tryParse(json['merchant'])
        : json['merchant'].toInt();
  }
  if (json['dataStatus'] != null) {
    data.dataStatus = json['dataStatus'] is String
        ? int.tryParse(json['dataStatus'])
        : json['dataStatus'].toInt();
  }
  if (json['msgUnread'] != null) {
    data.msgUnread = json['msgUnread'] is String
        ? int.tryParse(json['msgUnread'])
        : json['msgUnread'].toInt();
  }
  if (json['orderUserUnTakeCount'] != null) {
    data.orderUserUnTakeCount = json['orderUserUnTakeCount'] is String
        ? int.tryParse(json['orderUserUnTakeCount'])
        : json['orderUserUnTakeCount'].toInt();
  }
  if (json['waitingReleaseEventCount'] != null) {
    data.waitingReleaseEventCount = json['waitingReleaseEventCount'] is String
        ? int.tryParse(json['waitingReleaseEventCount'])
        : json['waitingReleaseEventCount'].toInt();
  }
  if (json['orderUserUnPayCount'] != null) {
    data.orderUserUnPayCount = json['orderUserUnPayCount'] is String
        ? int.tryParse(json['orderUserUnPayCount'])
        : json['orderUserUnPayCount'].toInt();
  }
  if (json['orderBusinessPayCount'] != null) {
    data.orderBusinessPayCount = json['orderBusinessPayCount'] is String
        ? int.tryParse(json['orderBusinessPayCount'])
        : json['orderBusinessPayCount'].toInt();
  }
  if (json['onShelfEventCount'] != null) {
    data.onShelfEventCount = json['onShelfEventCount'] is String
        ? int.tryParse(json['onShelfEventCount'])
        : json['onShelfEventCount'].toInt();
  }
  if (json['orderUserUnUsedCount'] != null) {
    data.orderUserUnUsedCount = json['orderUserUnUsedCount'] is String
        ? int.tryParse(json['orderUserUnUsedCount'])
        : json['orderUserUnUsedCount'].toInt();
  }
  if (json['draftProductCount'] != null) {
    data.draftProductCount = json['draftProductCount'] is String
        ? int.tryParse(json['draftProductCount'])
        : json['draftProductCount'].toInt();
  }
  if (json['orderMerchantUnExpressCount'] != null) {
    data.orderMerchantUnExpressCount =
        json['orderMerchantUnExpressCount'] is String
            ? int.tryParse(json['orderMerchantUnExpressCount'])
            : json['orderMerchantUnExpressCount'].toInt();
  }
  if (json['orderUserExpressCount'] != null) {
    data.orderUserExpressCount = json['orderUserExpressCount'] is String
        ? int.tryParse(json['orderUserExpressCount'])
        : json['orderUserExpressCount'].toInt();
  }
  if (json['orderBusinessAfterSaleCount'] != null) {
    data.orderBusinessAfterSaleCount =
        json['orderBusinessAfterSaleCount'] is String
            ? int.tryParse(json['orderBusinessAfterSaleCount'])
            : json['orderBusinessAfterSaleCount'].toInt();
  }
  if (json['msgPermissonUnread'] != null) {
    data.msgPermissonUnread = json['msgPermissonUnread'] is String
        ? int.tryParse(json['msgPermissonUnread'])
        : json['msgPermissonUnread'].toInt();
  }
  if (json['orderBusinessDeliverCount'] != null) {
    data.orderBusinessDeliverCount = json['orderBusinessDeliverCount'] is String
        ? int.tryParse(json['orderBusinessDeliverCount'])
        : json['orderBusinessDeliverCount'].toInt();
  }
  if (json['orderMerchantUnUsedCount'] != null) {
    data.orderMerchantUnUsedCount = json['orderMerchantUnUsedCount'] is String
        ? int.tryParse(json['orderMerchantUnUsedCount'])
        : json['orderMerchantUnUsedCount'].toInt();
  }
  if (json['publishedEventCount'] != null) {
    data.publishedEventCount = json['publishedEventCount'] is String
        ? int.tryParse(json['publishedEventCount'])
        : json['publishedEventCount'].toInt();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['timestamp'] != null) {
    data.timestamp = json['timestamp'] is String
        ? int.tryParse(json['timestamp'])
        : json['timestamp'].toInt();
  }
  if (json['orderUserUnExpressCount'] != null) {
    data.orderUserUnExpressCount = json['orderUserUnExpressCount'] is String
        ? int.tryParse(json['orderUserUnExpressCount'])
        : json['orderUserUnExpressCount'].toInt();
  }
  if (json['orderBusinessCancelCount'] != null) {
    data.orderBusinessCancelCount = json['orderBusinessCancelCount'] is String
        ? int.tryParse(json['orderBusinessCancelCount'])
        : json['orderBusinessCancelCount'].toInt();
  }
  if (json['productSourceEndCount'] != null) {
    data.productSourceEndCount = json['productSourceEndCount'] is String
        ? int.tryParse(json['productSourceEndCount'])
        : json['productSourceEndCount'].toInt();
  }
  if (json['teamNewSalesmanCount'] != null) {
    data.teamNewSalesmanCount = json['teamNewSalesmanCount'] is String
        ? int.tryParse(json['teamNewSalesmanCount'])
        : json['teamNewSalesmanCount'].toInt();
  }
  if (json['offShelfProductCount'] != null) {
    data.offShelfProductCount = json['offShelfProductCount'] is String
        ? int.tryParse(json['offShelfProductCount'])
        : json['offShelfProductCount'].toInt();
  }
  if (json['jobAdCount'] != null) {
    data.jobAdCount = json['jobAdCount'] is String
        ? int.tryParse(json['jobAdCount'])
        : json['jobAdCount'].toInt();
  }
  if (json['orderAllCount'] != null) {
    data.orderAllCount = json['orderAllCount'] is String
        ? int.tryParse(json['orderAllCount'])
        : json['orderAllCount'].toInt();
  }
  if (json['draftEventCount'] != null) {
    data.draftEventCount = json['draftEventCount'] is String
        ? int.tryParse(json['draftEventCount'])
        : json['draftEventCount'].toInt();
  }
  if (json['sellEndCount'] != null) {
    data.sellEndCount = json['sellEndCount'] is String
        ? int.tryParse(json['sellEndCount'])
        : json['sellEndCount'].toInt();
  }
  if (json['unpublishedProductCount'] != null) {
    data.unpublishedProductCount = json['unpublishedProductCount'] is String
        ? int.tryParse(json['unpublishedProductCount'])
        : json['unpublishedProductCount'].toInt();
  }
  if (json['minePromoterTeamSumIncome'] != null) {
    data.minePromoterTeamSumIncome = json['minePromoterTeamSumIncome'] is String
        ? int.tryParse(json['minePromoterTeamSumIncome'])
        : json['minePromoterTeamSumIncome'].toInt();
  }
  if (json['orderMerchantAfterSaleCount'] != null) {
    data.orderMerchantAfterSaleCount =
        json['orderMerchantAfterSaleCount'] is String
            ? int.tryParse(json['orderMerchantAfterSaleCount'])
            : json['orderMerchantAfterSaleCount'].toInt();
  }
  if (json['collectMsgCount'] != null) {
    data.collectMsgCount = json['collectMsgCount'] is String
        ? int.tryParse(json['collectMsgCount'])
        : json['collectMsgCount'].toInt();
  }
  if (json['orderRevenueBillCount'] != null) {
    data.orderRevenueBillCount = json['orderRevenueBillCount'] is String
        ? int.tryParse(json['orderRevenueBillCount'])
        : json['orderRevenueBillCount'].toInt();
  }
  if (json['msgSystemUnread'] != null) {
    data.msgSystemUnread = json['msgSystemUnread'] is String
        ? int.tryParse(json['msgSystemUnread'])
        : json['msgSystemUnread'].toInt();
  }
  if (json['agentCount'] != null) {
    data.agentCount = json['agentCount'] is String
        ? int.tryParse(json['agentCount'])
        : json['agentCount'].toInt();
  }
  if (json['orderUserAfterSaleCount'] != null) {
    data.orderUserAfterSaleCount = json['orderUserAfterSaleCount'] is String
        ? int.tryParse(json['orderUserAfterSaleCount'])
        : json['orderUserAfterSaleCount'].toInt();
  }
  return data;
}

Map<String, dynamic> getRedPointsEntityToJson(GetRedPointsEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['waitingEventCount'] = entity.waitingEventCount;
  data['agentProductCount'] = entity.agentProductCount;
  data['minePromoterTeamCount'] = entity.minePromoterTeamCount;
  data['channel'] = entity.channel;
  data['publishedProductCount'] = entity.publishedProductCount;
  data['offShelfEventCount'] = entity.offShelfEventCount;
  data['orderBusinessReceiveCount'] = entity.orderBusinessReceiveCount;
  data['groupApplyCount'] = entity.groupApplyCount;
  data['exchangeClerkApplyCount'] = entity.exchangeClerkApplyCount;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['unpublishedEventCount'] = entity.unpublishedEventCount;
  data['offShelfByAgentEventCount'] = entity.offShelfByAgentEventCount;
  data['selfSellingWaitingEventCount'] = entity.selfSellingWaitingEventCount;
  data['docsStatus'] = entity.docsStatus;
  data['clerkApplyCount'] = entity.clerkApplyCount;
  data['agentSellPriceChangeCount'] = entity.agentSellPriceChangeCount;
  data['promotionRevenueBillCount'] = entity.promotionRevenueBillCount;
  data['clerkCount'] = entity.clerkCount;
  data['merchant'] = entity.merchant;
  data['dataStatus'] = entity.dataStatus;
  data['msgUnread'] = entity.msgUnread;
  data['orderUserUnTakeCount'] = entity.orderUserUnTakeCount;
  data['waitingReleaseEventCount'] = entity.waitingReleaseEventCount;
  data['orderUserUnPayCount'] = entity.orderUserUnPayCount;
  data['orderBusinessPayCount'] = entity.orderBusinessPayCount;
  data['onShelfEventCount'] = entity.onShelfEventCount;
  data['orderUserUnUsedCount'] = entity.orderUserUnUsedCount;
  data['draftProductCount'] = entity.draftProductCount;
  data['orderMerchantUnExpressCount'] = entity.orderMerchantUnExpressCount;
  data['orderUserExpressCount'] = entity.orderUserExpressCount;
  data['orderBusinessAfterSaleCount'] = entity.orderBusinessAfterSaleCount;
  data['msgPermissonUnread'] = entity.msgPermissonUnread;
  data['orderBusinessDeliverCount'] = entity.orderBusinessDeliverCount;
  data['orderMerchantUnUsedCount'] = entity.orderMerchantUnUsedCount;
  data['publishedEventCount'] = entity.publishedEventCount;
  data['merchantType'] = entity.merchantType;
  data['timestamp'] = entity.timestamp;
  data['orderUserUnExpressCount'] = entity.orderUserUnExpressCount;
  data['orderBusinessCancelCount'] = entity.orderBusinessCancelCount;
  data['productSourceEndCount'] = entity.productSourceEndCount;
  data['teamNewSalesmanCount'] = entity.teamNewSalesmanCount;
  data['offShelfProductCount'] = entity.offShelfProductCount;
  data['jobAdCount'] = entity.jobAdCount;
  data['orderAllCount'] = entity.orderAllCount;
  data['draftEventCount'] = entity.draftEventCount;
  data['sellEndCount'] = entity.sellEndCount;
  data['unpublishedProductCount'] = entity.unpublishedProductCount;
  data['minePromoterTeamSumIncome'] = entity.minePromoterTeamSumIncome;
  data['orderMerchantAfterSaleCount'] = entity.orderMerchantAfterSaleCount;
  data['collectMsgCount'] = entity.collectMsgCount;
  data['orderRevenueBillCount'] = entity.orderRevenueBillCount;
  data['msgSystemUnread'] = entity.msgSystemUnread;
  data['agentCount'] = entity.agentCount;
  data['orderUserAfterSaleCount'] = entity.orderUserAfterSaleCount;
  return data;
}
