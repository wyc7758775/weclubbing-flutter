import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_square_repository_entity.dart';

goodsSourceSquareDataFromJson(
    GoodsSourceSquareData data, Map<String, dynamic> json) {
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => GoodsSourceSquareRepositoryDataList().fromJson(v))
        .toList();
  }
  if (json['index'] != null) {
    data.index = json['index'] is String
        ? int.tryParse(json['index'])
        : json['index'].toInt();
  }
  if (json['limit'] != null) {
    data.limit = json['limit'] is String
        ? int.tryParse(json['limit'])
        : json['limit'].toInt();
  }
  if (json['page'] != null) {
    data.page = json['page'] is String
        ? int.tryParse(json['page'])
        : json['page'].toInt();
  }
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  if (json['firstDisable'] != null) {
    data.firstDisable = json['firstDisable'];
  }
  if (json['prevDisable'] != null) {
    data.prevDisable = json['prevDisable'];
  }
  if (json['nextDisable'] != null) {
    data.nextDisable = json['nextDisable'];
  }
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
  }
  return data;
}

Map<String, dynamic> goodsSourceSquareDataToJson(GoodsSourceSquareData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['condition'] = entity.condition;
  data['count'] = entity.count;
  data['list'] = entity.xList.map((v) => v.toJson()).toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['jumpEnable'] = entity.jumpEnable;
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  return data;
}

goodsSourceSquareRepositoryDataListFromJson(
    GoodsSourceSquareRepositoryDataList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['store'] != null) {
    data.store =
        GoodsSourceSquareRepositoryDataListStore().fromJson(json['store']);
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['fileJson'] != null) {
    data.fileJson = json['fileJson'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['unit'] != null) {
    data.unit = json['unit'].toString();
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['numPerUser'] != null) {
    data.numPerUser = json['numPerUser'] is String
        ? int.tryParse(json['numPerUser'])
        : json['numPerUser'].toInt();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['autoFinishTime'] != null) {
    data.autoFinishTime = json['autoFinishTime'] is String
        ? int.tryParse(json['autoFinishTime'])
        : json['autoFinishTime'].toInt();
  }
  if (json['returnAble'] != null) {
    data.returnAble = json['returnAble'] is String
        ? int.tryParse(json['returnAble'])
        : json['returnAble'].toInt();
  }
  if (json['autoDrawback'] != null) {
    data.autoDrawback = json['autoDrawback'] is String
        ? int.tryParse(json['autoDrawback'])
        : json['autoDrawback'].toInt();
  }
  if (json['delayHours'] != null) {
    data.delayHours = json['delayHours'] is String
        ? int.tryParse(json['delayHours'])
        : json['delayHours'].toInt();
  }
  if (json['skus'] != null) {
    data.skus = (json['skus'] as List)
        .map((v) => GoodsSourceSquareRepositoryDataListSkus().fromJson(v))
        .toList();
  }
  if (json['startTime'] != null) {
    data.startTime = json['startTime'] is String
        ? int.tryParse(json['startTime'])
        : json['startTime'].toInt();
  }
  if (json['endTime'] != null) {
    data.endTime = json['endTime'] is String
        ? int.tryParse(json['endTime'])
        : json['endTime'].toInt();
  }
  if (json['sourceType'] != null) {
    data.sourceType = json['sourceType'].toString();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['draft'] != null) {
    data.draft = json['draft'] is String
        ? int.tryParse(json['draft'])
        : json['draft'].toInt();
  }
  if (json['isDraftReaded'] != null) {
    data.isDraftReaded = json['isDraftReaded'] is String
        ? int.tryParse(json['isDraftReaded'])
        : json['isDraftReaded'].toInt();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['autoAgent'] != null) {
    data.autoAgent = json['autoAgent'] is String
        ? int.tryParse(json['autoAgent'])
        : json['autoAgent'].toInt();
  }
  if (json['agentNum'] != null) {
    data.agentNum = json['agentNum'] is String
        ? int.tryParse(json['agentNum'])
        : json['agentNum'].toInt();
  }
  if (json['onshelfNum'] != null) {
    data.onshelfNum = json['onshelfNum'] is String
        ? int.tryParse(json['onshelfNum'])
        : json['onshelfNum'].toInt();
  }
  if (json['agented'] != null) {
    data.agented = json['agented'];
  }
  if (json['logistictempCode'] != null) {
    data.logistictempCode = json['logistictempCode'].toString();
  }
  if (json['orderLogisticsTemple'] != null) {
    data.orderLogisticsTemple =
        GoodsSourceSquareRepositoryDataListOrderLogisticsTemple()
            .fromJson(json['orderLogisticsTemple']);
  }
  if (json['agentUnreaded'] != null) {
    data.agentUnreaded = json['agentUnreaded'] is String
        ? int.tryParse(json['agentUnreaded'])
        : json['agentUnreaded'].toInt();
  }
  if (json['categoryCodes'] != null) {
    data.categoryCodes = (json['categoryCodes'] as List)
        .map((v) =>
            GoodsSourceSquareRepositoryDataListCategoryCodes().fromJson(v))
        .toList();
  }
  if (json['introduce'] != null) {
    data.introduce = json['introduce'].toString();
  }
  if (json['isLockSku'] != null) {
    data.isLockSku = json['isLockSku'] is String
        ? int.tryParse(json['isLockSku'])
        : json['isLockSku'].toInt();
  }
  if (json['isLockInrewardBonus'] != null) {
    data.isLockInrewardBonus = json['isLockInrewardBonus'] is String
        ? int.tryParse(json['isLockInrewardBonus'])
        : json['isLockInrewardBonus'].toInt();
  }
  if (json['createdUserId'] != null) {
    data.createdUserId = json['createdUserId'] is String
        ? int.tryParse(json['createdUserId'])
        : json['createdUserId'].toInt();
  }
  if (json['createdUserName'] != null) {
    data.createdUserName = json['createdUserName'].toString();
  }
  if (json['sellOut'] != null) {
    data.sellOut = json['sellOut'] is String
        ? int.tryParse(json['sellOut'])
        : json['sellOut'].toInt();
  }
  if (json['travelEventType'] != null) {
    data.travelEventType = json['travelEventType'];
  }
  if (json['houseEventCount'] != null) {
    data.houseEventCount = json['houseEventCount'] is String
        ? int.tryParse(json['houseEventCount'])
        : json['houseEventCount'].toInt();
  }
  if (json['estateProductInfo'] != null) {
    data.estateProductInfo = json['estateProductInfo'];
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'];
  }
  if (json['retailPrice'] != null) {
    data.retailPrice = json['retailPrice'] is String
        ? int.tryParse(json['retailPrice'])
        : json['retailPrice'].toInt();
  }
  if (json['sharePartnerBonus'] != null) {
    data.sharePartnerBonus = json['sharePartnerBonus'] is String
        ? int.tryParse(json['sharePartnerBonus'])
        : json['sharePartnerBonus'].toInt();
  }
  if (json['causePartnerBonus'] != null) {
    data.causePartnerBonus = json['causePartnerBonus'] is String
        ? int.tryParse(json['causePartnerBonus'])
        : json['causePartnerBonus'].toInt();
  }
  if (json['formsJson'] != null) {
    data.formsJson = json['formsJson'].toString();
  }
  if (json['homeFurnishingSkus'] != null) {
    data.homeFurnishingSkus = (json['homeFurnishingSkus'] as List)
        .map((v) =>
            GoodsSourceSquareRepositoryDataListHomeFurnishingSkus().fromJson(v))
        .toList();
  }
  if (json['isCOD'] != null) {
    data.isCOD = json['isCOD'] is String
        ? int.tryParse(json['isCOD'])
        : json['isCOD'].toInt();
  }
  if (json['returnAbleEnum'] != null) {
    data.returnAbleEnum = json['returnAbleEnum'].toString();
  }
  if (json['autoDrawbackEnum'] != null) {
    data.autoDrawbackEnum = json['autoDrawbackEnum'].toString();
  }
  if (json['autoAgentEnum'] != null) {
    data.autoAgentEnum = json['autoAgentEnum'].toString();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['typeCodeEnum'] != null) {
    data.typeCodeEnum = json['typeCodeEnum'].toString();
  }
  if (json['sourceTypeEnum'] != null) {
    data.sourceTypeEnum = json['sourceTypeEnum'].toString();
  }
  if (json['sourceTypeName'] != null) {
    data.sourceTypeName = json['sourceTypeName'].toString();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'] is String
        ? int.tryParse(json['priceYuan'])
        : json['priceYuan'].toInt();
  }
  if (json['fileJsonObj'] != null) {
    data.fileJsonObj = GoodsSourceSquareRepositoryDataListFileJsonObj()
        .fromJson(json['fileJsonObj']);
  }
  if (json['orderRealEstateAttach'] != null) {
    data.orderRealEstateAttach =
        GoodsSourceSquareRepositoryDataListOrderRealEstateAttach()
            .fromJson(json['orderRealEstateAttach']);
  }
  if (json['estateStatus'] != null) {
    data.estateStatus = json['estateStatus'] is String
        ? int.tryParse(json['estateStatus'])
        : json['estateStatus'].toInt();
  }
  if (json['estateSellingPriceType'] != null) {
    data.estateSellingPriceType = json['estateSellingPriceType'] is String
        ? int.tryParse(json['estateSellingPriceType'])
        : json['estateSellingPriceType'].toInt();
  }
  if (json['estateIsNegotiable'] != null) {
    data.estateIsNegotiable = json['estateIsNegotiable'] is String
        ? int.tryParse(json['estateIsNegotiable'])
        : json['estateIsNegotiable'].toInt();
  }
  if (json['attachSpecList'] != null) {
    data.attachSpecList = (json['attachSpecList'] as List)
        .map((v) =>
            GoodsSourceSquareRepositoryDataListAttachSpecList().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> goodsSourceSquareRepositoryDataListToJson(
    GoodsSourceSquareRepositoryDataList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['storeCode'] = entity.storeCode;
  data['store'] = entity.store?.toJson();
  data['name'] = entity.name;
  data['description'] = entity.description;
  data['url'] = entity.url;
  data['fileJson'] = entity.fileJson;
  data['price'] = entity.price;
  data['unit'] = entity.unit;
  data['stock'] = entity.stock;
  data['numPerUser'] = entity.numPerUser;
  data['typeCode'] = entity.typeCode;
  data['autoFinishTime'] = entity.autoFinishTime;
  data['returnAble'] = entity.returnAble;
  data['autoDrawback'] = entity.autoDrawback;
  data['delayHours'] = entity.delayHours;
  data['skus'] = entity.skus.map((v) => v.toJson()).toList();
  data['startTime'] = entity.startTime;
  data['endTime'] = entity.endTime;
  data['sourceType'] = entity.sourceType;
  data['hidden'] = entity.hidden;
  data['draft'] = entity.draft;
  data['isDraftReaded'] = entity.isDraftReaded;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['autoAgent'] = entity.autoAgent;
  data['agentNum'] = entity.agentNum;
  data['onshelfNum'] = entity.onshelfNum;
  data['agented'] = entity.agented;
  data['logistictempCode'] = entity.logistictempCode;
  data['orderLogisticsTemple'] = entity.orderLogisticsTemple.toJson();
  data['agentUnreaded'] = entity.agentUnreaded;
  data['categoryCodes'] = entity.categoryCodes.map((v) => v.toJson()).toList();
  data['introduce'] = entity.introduce;
  data['isLockSku'] = entity.isLockSku;
  data['isLockInrewardBonus'] = entity.isLockInrewardBonus;
  data['createdUserId'] = entity.createdUserId;
  data['createdUserName'] = entity.createdUserName;
  data['sellOut'] = entity.sellOut;
  data['travelEventType'] = entity.travelEventType;
  data['houseEventCount'] = entity.houseEventCount;
  data['estateProductInfo'] = entity.estateProductInfo;
  data['productCode'] = entity.productCode;
  data['retailPrice'] = entity.retailPrice;
  data['sharePartnerBonus'] = entity.sharePartnerBonus;
  data['causePartnerBonus'] = entity.causePartnerBonus;
  data['formsJson'] = entity.formsJson;
  data['homeFurnishingSkus'] =
      entity.homeFurnishingSkus.map((v) => v.toJson()).toList();
  data['isCOD'] = entity.isCOD;
  data['returnAbleEnum'] = entity.returnAbleEnum;
  data['autoDrawbackEnum'] = entity.autoDrawbackEnum;
  data['autoAgentEnum'] = entity.autoAgentEnum;
  data['statusName'] = entity.statusName;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['sourceTypeEnum'] = entity.sourceTypeEnum;
  data['sourceTypeName'] = entity.sourceTypeName;
  data['priceYuan'] = entity.priceYuan;
  data['fileJsonObj'] = entity.fileJsonObj.toJson();
  data['orderRealEstateAttach'] = entity.orderRealEstateAttach.toJson();
  data['estateStatus'] = entity.estateStatus;
  data['estateSellingPriceType'] = entity.estateSellingPriceType;
  data['estateIsNegotiable'] = entity.estateIsNegotiable;
  data['attachSpecList'] =
      entity.attachSpecList.map((v) => v.toJson()).toList();
  return data;
}

goodsSourceSquareRepositoryDataListStoreFromJson(
    GoodsSourceSquareRepositoryDataListStore data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['checkInType'] != null) {
    data.checkInType = json['checkInType'].toString();
  }
  if (json['checkInFee'] != null) {
    data.checkInFee = json['checkInFee'] is String
        ? int.tryParse(json['checkInFee'])
        : json['checkInFee'].toInt();
  }
  if (json['checkInST'] != null) {
    data.checkInST = json['checkInST'] is String
        ? int.tryParse(json['checkInST'])
        : json['checkInST'].toInt();
  }
  if (json['checkInET'] != null) {
    data.checkInET = json['checkInET'] is String
        ? int.tryParse(json['checkInET'])
        : json['checkInET'].toInt();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['promoterId'] != null) {
    data.promoterId = json['promoterId'].toString();
  }
  if (json['merchantCity'] != null) {
    data.merchantCity = GoodsSourceSquareRepositoryDataListStoreMerchantCity()
        .fromJson(json['merchantCity']);
  }
  if (json['merchantCityId'] != null) {
    data.merchantCityId = json['merchantCityId'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['shortName'] != null) {
    data.shortName = json['shortName'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['hiddenPhone'] != null) {
    data.hiddenPhone = json['hiddenPhone'] is String
        ? int.tryParse(json['hiddenPhone'])
        : json['hiddenPhone'].toInt();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['bg'] != null) {
    data.bg = json['bg'].toString();
  }
  if (json['bgUrls'] != null) {
    data.bgUrls = (json['bgUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  if (json['userName'] != null) {
    data.userName = json['userName'].toString();
  }
  if (json['userNickname'] != null) {
    data.userNickname = json['userNickname'].toString();
  }
  if (json['userPhone'] != null) {
    data.userPhone = json['userPhone'].toString();
  }
  if (json['hot'] != null) {
    data.hot =
        json['hot'] is String ? int.tryParse(json['hot']) : json['hot'].toInt();
  }
  if (json['userHeadimg'] != null) {
    data.userHeadimg = json['userHeadimg'].toString();
  }
  if (json['hotRankLocal'] != null) {
    data.hotRankLocal = json['hotRankLocal'] is String
        ? int.tryParse(json['hotRankLocal'])
        : json['hotRankLocal'].toInt();
  }
  if (json['hotRankProvince'] != null) {
    data.hotRankProvince = json['hotRankProvince'] is String
        ? int.tryParse(json['hotRankProvince'])
        : json['hotRankProvince'].toInt();
  }
  if (json['hotRankCountry'] != null) {
    data.hotRankCountry = json['hotRankCountry'] is String
        ? int.tryParse(json['hotRankCountry'])
        : json['hotRankCountry'].toInt();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['tagNameBig'] != null) {
    data.tagNameBig = json['tagNameBig'].toString();
  }
  if (json['tagRankLocal'] != null) {
    data.tagRankLocal = json['tagRankLocal'] is String
        ? int.tryParse(json['tagRankLocal'])
        : json['tagRankLocal'].toInt();
  }
  if (json['tagRankProvince'] != null) {
    data.tagRankProvince = json['tagRankProvince'] is String
        ? int.tryParse(json['tagRankProvince'])
        : json['tagRankProvince'].toInt();
  }
  if (json['tagRankCountry'] != null) {
    data.tagRankCountry = json['tagRankCountry'] is String
        ? int.tryParse(json['tagRankCountry'])
        : json['tagRankCountry'].toInt();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['distance'] != null) {
    data.distance = json['distance'] is String
        ? int.tryParse(json['distance'])
        : json['distance'].toInt();
  }
  if (json['tagCodeBig'] != null) {
    data.tagCodeBig = json['tagCodeBig'].toString();
  }
  if (json['lookEachOther'] != null) {
    data.lookEachOther = json['lookEachOther'] is String
        ? int.tryParse(json['lookEachOther'])
        : json['lookEachOther'].toInt();
  }
  if (json['isFavorites'] != null) {
    data.isFavorites = json['isFavorites'] is String
        ? int.tryParse(json['isFavorites'])
        : json['isFavorites'].toInt();
  }
  if (json['nature'] != null) {
    data.nature = json['nature'] is String
        ? int.tryParse(json['nature'])
        : json['nature'].toInt();
  }
  if (json['incharge'] != null) {
    data.incharge = json['incharge'].toString();
  }
  if (json['inchargePhone'] != null) {
    data.inchargePhone = json['inchargePhone'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['certified'] != null) {
    data.certified = json['certified'] is String
        ? int.tryParse(json['certified'])
        : json['certified'].toInt();
  }
  if (json['offlinePayment'] != null) {
    data.offlinePayment = json['offlinePayment'] is String
        ? int.tryParse(json['offlinePayment'])
        : json['offlinePayment'].toInt();
  }
  if (json['trial'] != null) {
    data.trial = json['trial'] is String
        ? int.tryParse(json['trial'])
        : json['trial'].toInt();
  }
  if (json['trialMerchant'] != null) {
    data.trialMerchant = json['trialMerchant'] is String
        ? int.tryParse(json['trialMerchant'])
        : json['trialMerchant'].toInt();
  }
  if (json['trialChannel'] != null) {
    data.trialChannel = json['trialChannel'] is String
        ? int.tryParse(json['trialChannel'])
        : json['trialChannel'].toInt();
  }
  if (json['trialUltimate'] != null) {
    data.trialUltimate = json['trialUltimate'] is String
        ? int.tryParse(json['trialUltimate'])
        : json['trialUltimate'].toInt();
  }
  if (json['trialDemotionMerchant'] != null) {
    data.trialDemotionMerchant = json['trialDemotionMerchant'] is String
        ? int.tryParse(json['trialDemotionMerchant'])
        : json['trialDemotionMerchant'].toInt();
  }
  if (json['trialDemotionChannel'] != null) {
    data.trialDemotionChannel = json['trialDemotionChannel'] is String
        ? int.tryParse(json['trialDemotionChannel'])
        : json['trialDemotionChannel'].toInt();
  }
  if (json['cardNum'] != null) {
    data.cardNum = json['cardNum'] is String
        ? int.tryParse(json['cardNum'])
        : json['cardNum'].toInt();
  }
  if (json['eventNews'] != null) {
    data.eventNews = json['eventNews'];
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['natureName'] != null) {
    data.natureName = json['natureName'].toString();
  }
  if (json['hiddenPhoneSrc'] != null) {
    data.hiddenPhoneSrc = json['hiddenPhoneSrc'].toString();
  }
  if (json['official'] != null) {
    data.official = json['official'] is String
        ? int.tryParse(json['official'])
        : json['official'].toInt();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? int.tryParse(json['ultimate'])
        : json['ultimate'].toInt();
  }
  if (json['merchantTypeStatus'] != null) {
    data.merchantTypeStatus = json['merchantTypeStatus'] is String
        ? int.tryParse(json['merchantTypeStatus'])
        : json['merchantTypeStatus'].toInt();
  }
  if (json['channelET'] != null) {
    data.channelET = json['channelET'] is String
        ? int.tryParse(json['channelET'])
        : json['channelET'].toInt();
  }
  if (json['ultimateET'] != null) {
    data.ultimateET = json['ultimateET'] is String
        ? int.tryParse(json['ultimateET'])
        : json['ultimateET'].toInt();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? int.tryParse(json['channel'])
        : json['channel'].toInt();
  }
  return data;
}

Map<String, dynamic> goodsSourceSquareRepositoryDataListStoreToJson(
    GoodsSourceSquareRepositoryDataListStore entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['userId'] = entity.userId;
  data['checkInType'] = entity.checkInType;
  data['checkInFee'] = entity.checkInFee;
  data['checkInST'] = entity.checkInST;
  data['checkInET'] = entity.checkInET;
  data['merchantType'] = entity.merchantType;
  data['promoterId'] = entity.promoterId;
  data['merchantCity'] = entity.merchantCity.toJson();
  data['merchantCityId'] = entity.merchantCityId;
  data['name'] = entity.name;
  data['shortName'] = entity.shortName;
  data['phone'] = entity.phone;
  data['hiddenPhone'] = entity.hiddenPhone;
  data['addr'] = entity.addr;
  data['bg'] = entity.bg;
  data['bgUrls'] = entity.bgUrls;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['userName'] = entity.userName;
  data['userNickname'] = entity.userNickname;
  data['userPhone'] = entity.userPhone;
  data['hot'] = entity.hot;
  data['userHeadimg'] = entity.userHeadimg;
  data['hotRankLocal'] = entity.hotRankLocal;
  data['hotRankProvince'] = entity.hotRankProvince;
  data['hotRankCountry'] = entity.hotRankCountry;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['tagNameBig'] = entity.tagNameBig;
  data['tagRankLocal'] = entity.tagRankLocal;
  data['tagRankProvince'] = entity.tagRankProvince;
  data['tagRankCountry'] = entity.tagRankCountry;
  data['hidden'] = entity.hidden;
  data['distance'] = entity.distance;
  data['tagCodeBig'] = entity.tagCodeBig;
  data['lookEachOther'] = entity.lookEachOther;
  data['isFavorites'] = entity.isFavorites;
  data['nature'] = entity.nature;
  data['incharge'] = entity.incharge;
  data['inchargePhone'] = entity.inchargePhone;
  data['headimg'] = entity.headimg;
  data['certified'] = entity.certified;
  data['offlinePayment'] = entity.offlinePayment;
  data['trial'] = entity.trial;
  data['trialMerchant'] = entity.trialMerchant;
  data['trialChannel'] = entity.trialChannel;
  data['trialUltimate'] = entity.trialUltimate;
  data['trialDemotionMerchant'] = entity.trialDemotionMerchant;
  data['trialDemotionChannel'] = entity.trialDemotionChannel;
  data['cardNum'] = entity.cardNum;
  data['eventNews'] = entity.eventNews;
  data['statusName'] = entity.statusName;
  data['natureName'] = entity.natureName;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['official'] = entity.official;
  data['ultimate'] = entity.ultimate;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['channelET'] = entity.channelET;
  data['ultimateET'] = entity.ultimateET;
  data['channel'] = entity.channel;
  return data;
}

goodsSourceSquareRepositoryDataListStoreMerchantCityFromJson(
    GoodsSourceSquareRepositoryDataListStoreMerchantCity data,
    Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['cityCode'] != null) {
    data.cityCode = json['cityCode'].toString();
  }
  if (json['agentUserId'] != null) {
    data.agentUserId = json['agentUserId'] is String
        ? int.tryParse(json['agentUserId'])
        : json['agentUserId'].toInt();
  }
  if (json['agentUserName'] != null) {
    data.agentUserName = json['agentUserName'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  if (json['tid'] != null) {
    data.tid =
        json['tid'] is String ? int.tryParse(json['tid']) : json['tid'].toInt();
  }
  if (json['orderCode'] != null) {
    data.orderCode = json['orderCode'].toString();
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  return data;
}

Map<String, dynamic> goodsSourceSquareRepositoryDataListStoreMerchantCityToJson(
    GoodsSourceSquareRepositoryDataListStoreMerchantCity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['cityCode'] = entity.cityCode;
  data['agentUserId'] = entity.agentUserId;
  data['agentUserName'] = entity.agentUserName;
  data['sort'] = entity.sort;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['tid'] = entity.tid;
  data['orderCode'] = entity.orderCode;
  data['pcodeStr'] = entity.pcodeStr;
  return data;
}

goodsSourceSquareRepositoryDataListSkusFromJson(
    GoodsSourceSquareRepositoryDataListSkus data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['suggestedPrice'] != null) {
    data.suggestedPrice = json['suggestedPrice'] is String
        ? int.tryParse(json['suggestedPrice'])
        : json['suggestedPrice'].toInt();
  }
  if (json['damagePrice'] != null) {
    data.damagePrice = json['damagePrice'] is String
        ? int.tryParse(json['damagePrice'])
        : json['damagePrice'].toInt();
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['properties'] != null) {
    data.properties = json['properties'].toString();
  }
  if (json['weight'] != null) {
    data.weight = json['weight'] is String
        ? int.tryParse(json['weight'])
        : json['weight'].toInt();
  }
  if (json['sharePartnerBonus'] != null) {
    data.sharePartnerBonus = json['sharePartnerBonus'] is String
        ? int.tryParse(json['sharePartnerBonus'])
        : json['sharePartnerBonus'].toInt();
  }
  if (json['causePartnerBonus'] != null) {
    data.causePartnerBonus = json['causePartnerBonus'] is String
        ? int.tryParse(json['causePartnerBonus'])
        : json['causePartnerBonus'].toInt();
  }
  if (json['suggestedPriceYuan'] != null) {
    data.suggestedPriceYuan = json['suggestedPriceYuan'].toString();
  }
  if (json['damagePriceYuan'] != null) {
    data.damagePriceYuan = json['damagePriceYuan'].toString();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'].toString();
  }
  return data;
}

Map<String, dynamic> goodsSourceSquareRepositoryDataListSkusToJson(
    GoodsSourceSquareRepositoryDataListSkus entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['productCode'] = entity.productCode;
  data['name'] = entity.name;
  data['price'] = entity.price;
  data['suggestedPrice'] = entity.suggestedPrice;
  data['damagePrice'] = entity.damagePrice;
  data['stock'] = entity.stock;
  data['url'] = entity.url;
  data['properties'] = entity.properties;
  data['weight'] = entity.weight;
  data['sharePartnerBonus'] = entity.sharePartnerBonus;
  data['causePartnerBonus'] = entity.causePartnerBonus;
  data['suggestedPriceYuan'] = entity.suggestedPriceYuan;
  data['damagePriceYuan'] = entity.damagePriceYuan;
  data['priceYuan'] = entity.priceYuan;
  return data;
}

goodsSourceSquareRepositoryDataListOrderLogisticsTempleFromJson(
    GoodsSourceSquareRepositoryDataListOrderLogisticsTemple data,
    Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['sourceAddress'] != null) {
    data.sourceAddress = json['sourceAddress'].toString();
  }
  if (json['sourceProvinceCode'] != null) {
    data.sourceProvinceCode = json['sourceProvinceCode'].toString();
  }
  if (json['sourceCityCode'] != null) {
    data.sourceCityCode = json['sourceCityCode'].toString();
  }
  if (json['sourceAreaCode'] != null) {
    data.sourceAreaCode = json['sourceAreaCode'].toString();
  }
  if (json['sourceProvinceName'] != null) {
    data.sourceProvinceName = json['sourceProvinceName'].toString();
  }
  if (json['sourceCityName'] != null) {
    data.sourceCityName = json['sourceCityName'].toString();
  }
  if (json['sourceAreaName'] != null) {
    data.sourceAreaName = json['sourceAreaName'].toString();
  }
  if (json['sourceAllAddress'] != null) {
    data.sourceAllAddress = json['sourceAllAddress'].toString();
  }
  if (json['createdUserId'] != null) {
    data.createdUserId = json['createdUserId'].toString();
  }
  if (json['createdUserName'] != null) {
    data.createdUserName = json['createdUserName'].toString();
  }
  if (json['chargeType'] != null) {
    data.chargeType = json['chargeType'] is String
        ? int.tryParse(json['chargeType'])
        : json['chargeType'].toInt();
  }
  if (json['isAllFreeShipp'] != null) {
    data.isAllFreeShipp = json['isAllFreeShipp'] is String
        ? int.tryParse(json['isAllFreeShipp'])
        : json['isAllFreeShipp'].toInt();
  }
  return data;
}

Map<String, dynamic>
    goodsSourceSquareRepositoryDataListOrderLogisticsTempleToJson(
        GoodsSourceSquareRepositoryDataListOrderLogisticsTemple entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['storeCode'] = entity.storeCode;
  data['sourceAddress'] = entity.sourceAddress;
  data['sourceProvinceCode'] = entity.sourceProvinceCode;
  data['sourceCityCode'] = entity.sourceCityCode;
  data['sourceAreaCode'] = entity.sourceAreaCode;
  data['sourceProvinceName'] = entity.sourceProvinceName;
  data['sourceCityName'] = entity.sourceCityName;
  data['sourceAreaName'] = entity.sourceAreaName;
  data['sourceAllAddress'] = entity.sourceAllAddress;
  data['createdUserId'] = entity.createdUserId;
  data['createdUserName'] = entity.createdUserName;
  data['chargeType'] = entity.chargeType;
  data['isAllFreeShipp'] = entity.isAllFreeShipp;
  return data;
}

goodsSourceSquareRepositoryDataListCategoryCodesFromJson(
    GoodsSourceSquareRepositoryDataListCategoryCodes data,
    Map<String, dynamic> json) {
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  return data;
}

Map<String, dynamic> goodsSourceSquareRepositoryDataListCategoryCodesToJson(
    GoodsSourceSquareRepositoryDataListCategoryCodes entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['name'] = entity.name;
  data['typeCode'] = entity.typeCode;
  return data;
}

goodsSourceSquareRepositoryDataListHomeFurnishingSkusFromJson(
    GoodsSourceSquareRepositoryDataListHomeFurnishingSkus data,
    Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['suggestedPrice'] != null) {
    data.suggestedPrice = json['suggestedPrice'] is String
        ? int.tryParse(json['suggestedPrice'])
        : json['suggestedPrice'].toInt();
  }
  if (json['damagePrice'] != null) {
    data.damagePrice = json['damagePrice'] is String
        ? int.tryParse(json['damagePrice'])
        : json['damagePrice'].toInt();
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['properties'] != null) {
    data.properties = json['properties'].toString();
  }
  if (json['weight'] != null) {
    data.weight = json['weight'] is String
        ? int.tryParse(json['weight'])
        : json['weight'].toInt();
  }
  if (json['sharePartnerBonus'] != null) {
    data.sharePartnerBonus = json['sharePartnerBonus'] is String
        ? int.tryParse(json['sharePartnerBonus'])
        : json['sharePartnerBonus'].toInt();
  }
  if (json['causePartnerBonus'] != null) {
    data.causePartnerBonus = json['causePartnerBonus'] is String
        ? int.tryParse(json['causePartnerBonus'])
        : json['causePartnerBonus'].toInt();
  }
  if (json['retailPrice'] != null) {
    data.retailPrice = json['retailPrice'] is String
        ? int.tryParse(json['retailPrice'])
        : json['retailPrice'].toInt();
  }
  if (json['suggestedPriceYuan'] != null) {
    data.suggestedPriceYuan = json['suggestedPriceYuan'].toString();
  }
  if (json['damagePriceYuan'] != null) {
    data.damagePriceYuan = json['damagePriceYuan'].toString();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'].toString();
  }
  return data;
}

Map<String, dynamic>
    goodsSourceSquareRepositoryDataListHomeFurnishingSkusToJson(
        GoodsSourceSquareRepositoryDataListHomeFurnishingSkus entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['productCode'] = entity.productCode;
  data['name'] = entity.name;
  data['price'] = entity.price;
  data['suggestedPrice'] = entity.suggestedPrice;
  data['damagePrice'] = entity.damagePrice;
  data['stock'] = entity.stock;
  data['url'] = entity.url;
  data['properties'] = entity.properties;
  data['weight'] = entity.weight;
  data['sharePartnerBonus'] = entity.sharePartnerBonus;
  data['causePartnerBonus'] = entity.causePartnerBonus;
  data['retailPrice'] = entity.retailPrice;
  data['suggestedPriceYuan'] = entity.suggestedPriceYuan;
  data['damagePriceYuan'] = entity.damagePriceYuan;
  data['priceYuan'] = entity.priceYuan;
  return data;
}

goodsSourceSquareRepositoryDataListFileJsonObjFromJson(
    GoodsSourceSquareRepositoryDataListFileJsonObj data,
    Map<String, dynamic> json) {
  if (json['illustration'] != null) {
    data.illustration = (json['illustration'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['longPicture'] != null) {
    data.longPicture = (json['longPicture'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  return data;
}

Map<String, dynamic> goodsSourceSquareRepositoryDataListFileJsonObjToJson(
    GoodsSourceSquareRepositoryDataListFileJsonObj entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['illustration'] = entity.illustration;
  data['longPicture'] = entity.longPicture;
  return data;
}

goodsSourceSquareRepositoryDataListOrderRealEstateAttachFromJson(
    GoodsSourceSquareRepositoryDataListOrderRealEstateAttach data,
    Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['estateStatus'] != null) {
    data.estateStatus = json['estateStatus'] is String
        ? int.tryParse(json['estateStatus'])
        : json['estateStatus'].toInt();
  }
  if (json['sellingPriceType'] != null) {
    data.sellingPriceType = json['sellingPriceType'] is String
        ? int.tryParse(json['sellingPriceType'])
        : json['sellingPriceType'].toInt();
  }
  if (json['price'] != null) {
    data.price = json['price'].toString();
  }
  if (json['isNegotiable'] != null) {
    data.isNegotiable = json['isNegotiable'] is String
        ? int.tryParse(json['isNegotiable'])
        : json['isNegotiable'].toInt();
  }
  if (json['buildingArea'] != null) {
    data.buildingArea = json['buildingArea'].toString();
  }
  if (json['editAddr'] != null) {
    data.editAddr = json['editAddr'].toString();
  }
  if (json['city'] != null) {
    data.city = json['city'].toString();
  }
  if (json['address'] != null) {
    data.address = json['address'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'].toString();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['unitDesc'] != null) {
    data.unitDesc = json['unitDesc'].toString();
  }
  if (json['estateExpandModules'] != null) {
    data.estateExpandModules = (json['estateExpandModules'] as List)
        .map((v) =>
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModules()
                .fromJson(v))
        .toList();
  }
  if (json['estateSurroundingInfos'] != null) {
    data.estateSurroundingInfos = (json['estateSurroundingInfos'] as List)
        .map((v) =>
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateSurroundingInfos()
                .fromJson(v))
        .toList();
  }
  if (json['estateUnitInfos'] != null) {
    data.estateUnitInfos = (json['estateUnitInfos'] as List)
        .map((v) =>
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfos()
                .fromJson(v))
        .toList();
  }
  if (json['estateTags'] != null) {
    data.estateTags = (json['estateTags'] as List)
        .map((v) =>
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateTags()
                .fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic>
    goodsSourceSquareRepositoryDataListOrderRealEstateAttachToJson(
        GoodsSourceSquareRepositoryDataListOrderRealEstateAttach entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['productCode'] = entity.productCode;
  data['merchantCode'] = entity.merchantCode;
  data['title'] = entity.title;
  data['estateStatus'] = entity.estateStatus;
  data['sellingPriceType'] = entity.sellingPriceType;
  data['price'] = entity.price;
  data['isNegotiable'] = entity.isNegotiable;
  data['buildingArea'] = entity.buildingArea;
  data['editAddr'] = entity.editAddr;
  data['city'] = entity.city;
  data['address'] = entity.address;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['type'] = entity.type;
  data['unitDesc'] = entity.unitDesc;
  data['estateExpandModules'] =
      entity.estateExpandModules.map((v) => v.toJson()).toList();
  data['estateSurroundingInfos'] =
      entity.estateSurroundingInfos.map((v) => v.toJson()).toList();
  data['estateUnitInfos'] =
      entity.estateUnitInfos.map((v) => v.toJson()).toList();
  data['estateTags'] = entity.estateTags.map((v) => v.toJson()).toList();
  return data;
}

goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModulesFromJson(
    GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModules
        data,
    Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['relatedCode'] != null) {
    data.relatedCode = json['relatedCode'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['entry'] != null) {
    data.entry = (json['entry'] as List)
        .map((v) =>
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModulesEntry()
                .fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic>
    goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModulesToJson(
        GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModules
            entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['relatedCode'] = entity.relatedCode;
  data['title'] = entity.title;
  data['type'] = entity.type;
  data['entry'] = entity.entry.map((v) => v.toJson()).toList();
  return data;
}

goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModulesEntryFromJson(
    GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModulesEntry
        data,
    Map<String, dynamic> json) {
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['details'] != null) {
    data.details = json['details'].toString();
  }
  return data;
}

Map<String, dynamic>
    goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModulesEntryToJson(
        GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModulesEntry
            entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['title'] = entity.title;
  data['details'] = entity.details;
  return data;
}

goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateSurroundingInfosFromJson(
    GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateSurroundingInfos
        data,
    Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['estateCode'] != null) {
    data.estateCode = json['estateCode'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'];
  }
  if (json['type'] != null) {
    data.type = json['type'];
  }
  if (json['description'] != null) {
    data.description = json['description'];
  }
  if (json['lng'] != null) {
    data.lng = json['lng'];
  }
  if (json['lat'] != null) {
    data.lat = json['lat'];
  }
  return data;
}

Map<String, dynamic>
    goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateSurroundingInfosToJson(
        GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateSurroundingInfos
            entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['estateCode'] = entity.estateCode;
  data['title'] = entity.title;
  data['tag'] = entity.tag;
  data['type'] = entity.type;
  data['description'] = entity.description;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  return data;
}

goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosFromJson(
    GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfos
        data,
    Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['estateCode'] != null) {
    data.estateCode = json['estateCode'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['sellingPriceType'] != null) {
    data.sellingPriceType = json['sellingPriceType'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'].toString();
  }
  if (json['isNegotiable'] != null) {
    data.isNegotiable = json['isNegotiable'] is String
        ? int.tryParse(json['isNegotiable'])
        : json['isNegotiable'].toInt();
  }
  if (json['unitStructure'] != null) {
    data.unitStructure = json['unitStructure'].toString();
  }
  if (json['usageArea'] != null) {
    data.usageArea = json['usageArea'].toString();
  }
  if (json['panoramicUrl'] != null) {
    data.panoramicUrl = json['panoramicUrl'].toString();
  }
  if (json['mediaJson'] != null) {
    data.mediaJson = json['mediaJson'];
  }
  if (json['medias'] != null) {
    data.medias = (json['medias'] as List)
        .map((v) =>
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosMedias()
                .fromJson(v))
        .toList();
  }
  if (json['buildingArea'] != null) {
    data.buildingArea = json['buildingArea'].toString();
  }
  if (json['availableArea'] != null) {
    data.availableArea = json['availableArea'].toString();
  }
  if (json['unitType'] != null) {
    data.unitType = json['unitType'].toString();
  }
  if (json['floorHeight'] != null) {
    data.floorHeight = json['floorHeight'].toString();
  }
  if (json['unitDistribution'] != null) {
    data.unitDistribution = json['unitDistribution'].toString();
  }
  if (json['downPaymentRatio'] != null) {
    data.downPaymentRatio = json['downPaymentRatio'].toString();
  }
  if (json['property'] != null) {
    data.property = json['property'].toString();
  }
  if (json['coverImg'] != null) {
    data.coverImg = json['coverImg'].toString();
  }
  if (json['unitTagsList'] != null) {
    data.unitTagsList = (json['unitTagsList'] as List)
        .map((v) =>
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosUnitTagsList()
                .fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic>
    goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosToJson(
        GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfos
            entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['estateCode'] = entity.estateCode;
  data['title'] = entity.title;
  data['sellingPriceType'] = entity.sellingPriceType;
  data['price'] = entity.price;
  data['isNegotiable'] = entity.isNegotiable;
  data['unitStructure'] = entity.unitStructure;
  data['usageArea'] = entity.usageArea;
  data['panoramicUrl'] = entity.panoramicUrl;
  data['mediaJson'] = entity.mediaJson;
  data['medias'] = entity.medias.map((v) => v.toJson()).toList();
  data['buildingArea'] = entity.buildingArea;
  data['availableArea'] = entity.availableArea;
  data['unitType'] = entity.unitType;
  data['floorHeight'] = entity.floorHeight;
  data['unitDistribution'] = entity.unitDistribution;
  data['downPaymentRatio'] = entity.downPaymentRatio;
  data['property'] = entity.property;
  data['coverImg'] = entity.coverImg;
  data['unitTagsList'] = entity.unitTagsList.map((v) => v.toJson()).toList();
  return data;
}

goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosMediasFromJson(
    GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosMedias
        data,
    Map<String, dynamic> json) {
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic>
    goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosMediasToJson(
        GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosMedias
            entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['type'] = entity.type;
  data['url'] = entity.url;
  return data;
}

goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosUnitTagsListFromJson(
    GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosUnitTagsList
        data,
    Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['relatedCode'] != null) {
    data.relatedCode = json['relatedCode'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  return data;
}

Map<String, dynamic>
    goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosUnitTagsListToJson(
        GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosUnitTagsList
            entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['relatedCode'] = entity.relatedCode;
  data['type'] = entity.type;
  data['tag'] = entity.tag;
  return data;
}

goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateTagsFromJson(
    GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateTags data,
    Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['relatedCode'] != null) {
    data.relatedCode = json['relatedCode'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  return data;
}

Map<String, dynamic>
    goodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateTagsToJson(
        GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateTags
            entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['relatedCode'] = entity.relatedCode;
  data['type'] = entity.type;
  data['tag'] = entity.tag;
  return data;
}

goodsSourceSquareRepositoryDataListAttachSpecListFromJson(
    GoodsSourceSquareRepositoryDataListAttachSpecList data,
    Map<String, dynamic> json) {
  if (json['text'] != null) {
    data.text = json['text'].toString();
  }
  if (json['values'] != null) {
    data.values = (json['values'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  return data;
}

Map<String, dynamic> goodsSourceSquareRepositoryDataListAttachSpecListToJson(
    GoodsSourceSquareRepositoryDataListAttachSpecList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['text'] = entity.text;
  data['values'] = entity.values;
  return data;
}
