import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_entity.dart';

goodsSourceEntityFromJson(GoodsSourceEntity data, Map<String, dynamic> json) {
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
		data.store = GoodsSourceStore().fromJson(json['store']);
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
		data.skus = (json['skus'] as List).map((v) => GoodsSourceSkus().fromJson(v)).toList();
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
		data.orderLogisticsTemple = GoodsSourceOrderLogisticsTemple().fromJson(json['orderLogisticsTemple']);
	}
	if (json['agentUnreaded'] != null) {
		data.agentUnreaded = json['agentUnreaded'] is String
				? int.tryParse(json['agentUnreaded'])
				: json['agentUnreaded'].toInt();
	}
	if (json['categoryCodes'] != null) {
		data.categoryCodes = (json['categoryCodes'] as List).map((v) => GoodsSourceCategoryList().fromJson(v)).toList();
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
	if (json['sellOut'] != null) {
		data.sellOut = json['sellOut'] is String
				? int.tryParse(json['sellOut'])
				: json['sellOut'].toInt();
	}
	if (json['houseEventCount'] != null) {
		data.houseEventCount = json['houseEventCount'] is String
				? int.tryParse(json['houseEventCount'])
				: json['houseEventCount'].toInt();
	}
	if (json['fileJsonObj'] != null) {
		data.fileJsonObj = GoodsSourceFileJsonObj().fromJson(json['fileJsonObj']);
	}
	if (json['sourceTypeEnum'] != null) {
		data.sourceTypeEnum = json['sourceTypeEnum'].toString();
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
	if (json['sourceTypeName'] != null) {
		data.sourceTypeName = json['sourceTypeName'].toString();
	}
	if (json['priceYuan'] != null) {
		data.priceYuan = json['priceYuan'] is String
				? int.tryParse(json['priceYuan'])
				: json['priceYuan'].toInt();
	}
	return data;
}

Map<String, dynamic> goodsSourceEntityToJson(GoodsSourceEntity entity) {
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
	data['stock'] = entity.stock;
	data['numPerUser'] = entity.numPerUser;
	data['typeCode'] = entity.typeCode;
	data['autoFinishTime'] = entity.autoFinishTime;
	data['returnAble'] = entity.returnAble;
	data['autoDrawback'] = entity.autoDrawback;
	data['delayHours'] = entity.delayHours;
	data['skus'] =  entity.skus?.map((v) => v.toJson())?.toList();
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
	data['orderLogisticsTemple'] = entity.orderLogisticsTemple?.toJson();
	data['agentUnreaded'] = entity.agentUnreaded;
	data['categoryCodes'] =  entity.categoryCodes?.map((v) => v.toJson())?.toList();
	data['introduce'] = entity.introduce;
	data['isLockSku'] = entity.isLockSku;
	data['isLockInrewardBonus'] = entity.isLockInrewardBonus;
	data['createdUserId'] = entity.createdUserId;
	data['sellOut'] = entity.sellOut;
	data['houseEventCount'] = entity.houseEventCount;
	data['fileJsonObj'] = entity.fileJsonObj?.toJson();
	data['sourceTypeEnum'] = entity.sourceTypeEnum;
	data['returnAbleEnum'] = entity.returnAbleEnum;
	data['autoDrawbackEnum'] = entity.autoDrawbackEnum;
	data['autoAgentEnum'] = entity.autoAgentEnum;
	data['statusName'] = entity.statusName;
	data['typeCodeEnum'] = entity.typeCodeEnum;
	data['sourceTypeName'] = entity.sourceTypeName;
	data['priceYuan'] = entity.priceYuan;
	return data;
}

goodsSourceStoreFromJson(GoodsSourceStore data, Map<String, dynamic> json) {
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
	if (json['promoterCT'] != null) {
		data.promoterCT = json['promoterCT'] is String
				? int.tryParse(json['promoterCT'])
				: json['promoterCT'].toInt();
	}
	if (json['merchantCity'] != null) {
		data.merchantCity = GoodsSourceStoreMerchantCity().fromJson(json['merchantCity']);
	}
	if (json['merchantProvince'] != null) {
		data.merchantProvince = GoodsSourceStoreMerchantProvince().fromJson(json['merchantProvince']);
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
		data.bgUrls = (json['bgUrls'] as List).map((v) => v.toString()).toList().cast<String>();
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
	if (json['intro'] != null) {
		data.intro = json['intro'].toString();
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
		data.hot = json['hot'] is String
				? int.tryParse(json['hot'])
				: json['hot'].toInt();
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
	if (json['hiddenPhoneSrc'] != null) {
		data.hiddenPhoneSrc = json['hiddenPhoneSrc'].toString();
	}
	if (json['official'] != null) {
		data.official = json['official'] is String
				? int.tryParse(json['official'])
				: json['official'].toInt();
	}
	if (json['statusName'] != null) {
		data.statusName = json['statusName'].toString();
	}
	if (json['natureName'] != null) {
		data.natureName = json['natureName'].toString();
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
	if (json['channel'] != null) {
		data.channel = json['channel'] is String
				? int.tryParse(json['channel'])
				: json['channel'].toInt();
	}
	return data;
}

Map<String, dynamic> goodsSourceStoreToJson(GoodsSourceStore entity) {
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
	data['promoterCT'] = entity.promoterCT;
	data['merchantCity'] = entity.merchantCity?.toJson();
	data['merchantProvince'] = entity.merchantProvince?.toJson();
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
	data['intro'] = entity.intro;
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
	data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
	data['official'] = entity.official;
	data['statusName'] = entity.statusName;
	data['natureName'] = entity.natureName;
	data['channelET'] = entity.channelET;
	data['ultimateET'] = entity.ultimateET;
	data['ultimate'] = entity.ultimate;
	data['merchantTypeStatus'] = entity.merchantTypeStatus;
	data['channel'] = entity.channel;
	return data;
}

goodsSourceStoreMerchantCityFromJson(GoodsSourceStoreMerchantCity data, Map<String, dynamic> json) {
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
		data.tid = json['tid'] is String
				? int.tryParse(json['tid'])
				: json['tid'].toInt();
	}
	if (json['orderCode'] != null) {
		data.orderCode = json['orderCode'].toString();
	}
	if (json['pcodeStr'] != null) {
		data.pcodeStr = json['pcodeStr'].toString();
	}
	return data;
}

Map<String, dynamic> goodsSourceStoreMerchantCityToJson(GoodsSourceStoreMerchantCity entity) {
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

goodsSourceStoreMerchantProvinceFromJson(GoodsSourceStoreMerchantProvince data, Map<String, dynamic> json) {
	if (json['id'] != null) {
		data.id = json['id'].toString();
	}
	if (json['code'] != null) {
		data.code = json['code'].toString();
	}
	if (json['name'] != null) {
		data.name = json['name'].toString();
	}
	if (json['agentUserId'] != null) {
		data.agentUserId = json['agentUserId'] is String
				? int.tryParse(json['agentUserId'])
				: json['agentUserId'].toInt();
	}
	if (json['sort'] != null) {
		data.sort = json['sort'] is String
				? int.tryParse(json['sort'])
				: json['sort'].toInt();
	}
	if (json['lng'] != null) {
		data.lng = json['lng'] is String
				? int.tryParse(json['lng'])
				: json['lng'].toInt();
	}
	if (json['lat'] != null) {
		data.lat = json['lat'] is String
				? int.tryParse(json['lat'])
				: json['lat'].toInt();
	}
	if (json['tid'] != null) {
		data.tid = json['tid'] is String
				? int.tryParse(json['tid'])
				: json['tid'].toInt();
	}
	if (json['pcodeStr'] != null) {
		data.pcodeStr = json['pcodeStr'].toString();
	}
	return data;
}

Map<String, dynamic> goodsSourceStoreMerchantProvinceToJson(GoodsSourceStoreMerchantProvince entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['id'] = entity.id;
	data['code'] = entity.code;
	data['name'] = entity.name;
	data['agentUserId'] = entity.agentUserId;
	data['sort'] = entity.sort;
	data['lng'] = entity.lng;
	data['lat'] = entity.lat;
	data['tid'] = entity.tid;
	data['pcodeStr'] = entity.pcodeStr;
	return data;
}

goodsSourceSkusFromJson(GoodsSourceSkus data, Map<String, dynamic> json) {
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

Map<String, dynamic> goodsSourceSkusToJson(GoodsSourceSkus entity) {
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

goodsSourceOrderLogisticsTempleFromJson(GoodsSourceOrderLogisticsTemple data, Map<String, dynamic> json) {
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
	if (json['modifiedUserId'] != null) {
		data.modifiedUserId = json['modifiedUserId'].toString();
	}
	if (json['modifiedUserName'] != null) {
		data.modifiedUserName = json['modifiedUserName'].toString();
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

Map<String, dynamic> goodsSourceOrderLogisticsTempleToJson(GoodsSourceOrderLogisticsTemple entity) {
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
	data['modifiedUserId'] = entity.modifiedUserId;
	data['modifiedUserName'] = entity.modifiedUserName;
	data['chargeType'] = entity.chargeType;
	data['isAllFreeShipp'] = entity.isAllFreeShipp;
	return data;
}

goodsSourceFileJsonObjFromJson(GoodsSourceFileJsonObj data, Map<String, dynamic> json) {
	if (json['illustration'] != null) {
		data.illustration = (json['illustration'] as List).map((v) => v.toString()).toList().cast<String>();
	}
	if (json['longPicture'] != null) {
		data.longPicture = (json['longPicture'] as List).map((v) => v.toString()).toList().cast<String>();
	}
	return data;
}

Map<String, dynamic> goodsSourceFileJsonObjToJson(GoodsSourceFileJsonObj entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['illustration'] = entity.illustration;
	data['longPicture'] = entity.longPicture;
	return data;
}

goodsSourceCategoryListFromJson(GoodsSourceCategoryList data, Map<String, dynamic> json) {
	if (json['name'] != null) {
		data.name = json['name'].toString();
	}
	if (json['typeCode'] != null) {
		data.typeCode = json['typeCode'].toString();
	}
	return data;
}

Map<String, dynamic> goodsSourceCategoryListToJson(GoodsSourceCategoryList entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['name'] = entity.name;
	data['typeCode'] = entity.typeCode;
	return data;
}