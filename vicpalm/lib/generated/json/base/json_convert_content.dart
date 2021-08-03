// ignore_for_file: non_constant_identifier_names
// ignore_for_file: camel_case_types
// ignore_for_file: prefer_single_quotes

import 'package:com_weclubbing_vicpalm/generated/json/agent_list_model_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/city_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/company_goods_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/company_info_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/company_news_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/customer_clerk_list_model_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/customer_merchant_list_model_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_advert_list_request_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_advert_list_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_chatroom_list_request_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_chatroom_list_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_clerk_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_config_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_goods_info_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_goods_spec_list_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_im_auth_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_im_chat_list_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_my_card_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_product_list_request_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_product_list_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_recommend_merchant_list_request_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_recommend_merchant_list_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_rsa_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/get_self_im_info_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/goods_manage_reponse_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/logistics_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/member_list_model_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/merchant_info_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/my_collection_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/order_info_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/order_list_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/shopping_cart_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/sign_in_open_id_response_entity_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/sign_in_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/user_info_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/generated/json/wb_get_clerk_list_response_entity_helper.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/app/models/get_config_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/app/models/get_rsa_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_spec_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_advert_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_advert_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_recommend_merchant_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_recommend_merchant_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_auth_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_chat_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_self_im_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/agent_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_clerk_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/get_clerk_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_goods_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
// This file is automatically generated. DO NOT EDIT, all your changes would be lost.
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/logistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_open_id_response_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/my_collection_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_storage/models/wb_get_clerk_list_response_entity.dart';

class JsonConvert<T> {
  T fromJson(Map<String, dynamic> json) {
    return _getFromJson<T>(runtimeType, this, json);
  }

  Map<String, dynamic> toJson() {
    return _getToJson<T>(runtimeType, this);
  }

  static _getFromJson<T>(Type type, data, json) {
    switch (type) {
      case CompanyNews:
        return companyNewsFromJson(data as CompanyNews, json) as T;
      case CompanyNewsList:
        return companyNewsListFromJson(data as CompanyNewsList, json) as T;
      case CompanyNewsListEventList:
        return companyNewsListEventListFromJson(
            data as CompanyNewsListEventList, json) as T;
      case CompanyNewsListEventListProduct:
        return companyNewsListEventListProductFromJson(
            data as CompanyNewsListEventListProduct, json) as T;
      case CompanyNewsListEventListMerchant:
        return companyNewsListEventListMerchantFromJson(
            data as CompanyNewsListEventListMerchant, json) as T;
      case UserInfoResponseData:
        return userInfoResponseDataFromJson(data as UserInfoResponseData, json)
            as T;
      case UserInfoResponseDataCertList:
        return userInfoResponseDataCertListFromJson(
            data as UserInfoResponseDataCertList, json) as T;
      case UserInfoResponseDataMySolution:
        return userInfoResponseDataMySolutionFromJson(
            data as UserInfoResponseDataMySolution, json) as T;
      case UserInfoResponseDataMySquare:
        return userInfoResponseDataMySquareFromJson(
            data as UserInfoResponseDataMySquare, json) as T;
      case UserInfoResponseDataMyHelp:
        return userInfoResponseDataMyHelpFromJson(
            data as UserInfoResponseDataMyHelp, json) as T;
      case UserInfoResponseDataMyMerchant:
        return userInfoResponseDataMyMerchantFromJson(
            data as UserInfoResponseDataMyMerchant, json) as T;
      case UserInfoResponseDataMerchants:
        return userInfoResponseDataMerchantsFromJson(
            data as UserInfoResponseDataMerchants, json) as T;
      case GetChatroomListResponseData:
        return getChatroomListResponseDataFromJson(
            data as GetChatroomListResponseData, json) as T;
      case MemberListModelEntity:
        return memberListModelEntityFromJson(
            data as MemberListModelEntity, json) as T;
      case MemberListModelList:
        return memberListModelListFromJson(data as MemberListModelList, json)
            as T;
      case GetImChatListResponseData:
        return getImChatListResponseDataFromJson(
            data as GetImChatListResponseData, json) as T;
      case MerchantInfoResponseData:
        return merchantInfoResponseDataFromJson(
            data as MerchantInfoResponseData, json) as T;
      case MerchantInfoResponseDataMerchantCity:
        return merchantInfoResponseDataMerchantCityFromJson(
            data as MerchantInfoResponseDataMerchantCity, json) as T;
      case MerchantInfoResponseDataTemplates:
        return merchantInfoResponseDataTemplatesFromJson(
            data as MerchantInfoResponseDataTemplates, json) as T;
      case MerchantInfoResponseDataServices:
        return merchantInfoResponseDataServicesFromJson(
            data as MerchantInfoResponseDataServices, json) as T;
      case MerchantInfoResponseDataCheckProducts:
        return merchantInfoResponseDataCheckProductsFromJson(
            data as MerchantInfoResponseDataCheckProducts, json) as T;
      case MerchantInfoResponseDataProducts:
        return merchantInfoResponseDataProductsFromJson(
            data as MerchantInfoResponseDataProducts, json) as T;
      case GetAdvertListResponseData:
        return getAdvertListResponseDataFromJson(
            data as GetAdvertListResponseData, json) as T;
      case ShoppingCartEntity:
        return shoppingCartEntityFromJson(data as ShoppingCartEntity, json)
            as T;
      case ShoppingCartItems:
        return shoppingCartItemsFromJson(data as ShoppingCartItems, json) as T;
      case GetConfigResponseData:
        return getConfigResponseDataFromJson(
            data as GetConfigResponseData, json) as T;
      case SignInResponseData:
        return signInResponseDataFromJson(data as SignInResponseData, json)
            as T;
      case CustomerMerchantListModelEntity:
        return customerMerchantListModelEntityFromJson(
            data as CustomerMerchantListModelEntity, json) as T;
      case CustomerMerchantListModelList:
        return customerMerchantListModelListFromJson(
            data as CustomerMerchantListModelList, json) as T;
      case AgentListModelEntity:
        return agentListModelEntityFromJson(data as AgentListModelEntity, json)
            as T;
      case AgentListModelList:
        return agentListModelListFromJson(data as AgentListModelList, json)
            as T;
      case LogisticsEntity:
        return logisticsEntityFromJson(data as LogisticsEntity, json) as T;
      case LogisticsList:
        return logisticsListFromJson(data as LogisticsList, json) as T;
      case GetRecommendMerchantListRequestEntity:
        return getRecommendMerchantListRequestEntityFromJson(
            data as GetRecommendMerchantListRequestEntity, json) as T;
      case GetGoodsInfoResponseData:
        return getGoodsInfoResponseDataFromJson(
            data as GetGoodsInfoResponseData, json) as T;
      case GetGoodsInfoResponseDataRebateEventSales:
        return getGoodsInfoResponseDataRebateEventSalesFromJson(
            data as GetGoodsInfoResponseDataRebateEventSales, json) as T;
      case GetGoodsInfoResponseDataRebateEventProducts:
        return getGoodsInfoResponseDataRebateEventProductsFromJson(
            data as GetGoodsInfoResponseDataRebateEventProducts, json) as T;
      case GetGoodsInfoResponseDataOnshelf:
        return getGoodsInfoResponseDataOnshelfFromJson(
            data as GetGoodsInfoResponseDataOnshelf, json) as T;
      case GetGoodsInfoResponseDataOnshelfOnshelfSkus:
        return getGoodsInfoResponseDataOnshelfOnshelfSkusFromJson(
            data as GetGoodsInfoResponseDataOnshelfOnshelfSkus, json) as T;
      case GetGoodsInfoResponseDataMerchant:
        return getGoodsInfoResponseDataMerchantFromJson(
            data as GetGoodsInfoResponseDataMerchant, json) as T;
      case GetGoodsInfoResponseDataMerchantMerchantCity:
        return getGoodsInfoResponseDataMerchantMerchantCityFromJson(
            data as GetGoodsInfoResponseDataMerchantMerchantCity, json) as T;
      case GetGoodsInfoResponseDataMerchantMerchantProvince:
        return getGoodsInfoResponseDataMerchantMerchantProvinceFromJson(
                data as GetGoodsInfoResponseDataMerchantMerchantProvince, json)
            as T;
      case GetGoodsInfoResponseDataFileJsonObj:
        return getGoodsInfoResponseDataFileJsonObjFromJson(
            data as GetGoodsInfoResponseDataFileJsonObj, json) as T;
      case GetGoodsInfoResponseDataProduct:
        return getGoodsInfoResponseDataProductFromJson(
            data as GetGoodsInfoResponseDataProduct, json) as T;
      case GetGoodsInfoResponseDataProductSkus:
        return getGoodsInfoResponseDataProductSkusFromJson(
            data as GetGoodsInfoResponseDataProductSkus, json) as T;
      case GetGoodsInfoResponseDataProductFileJsonObj:
        return getGoodsInfoResponseDataProductFileJsonObjFromJson(
            data as GetGoodsInfoResponseDataProductFileJsonObj, json) as T;
      case GetGoodsInfoResponseDataProductStore:
        return getGoodsInfoResponseDataProductStoreFromJson(
            data as GetGoodsInfoResponseDataProductStore, json) as T;
      case GetGoodsInfoResponseDataProductStoreMerchantCity:
        return getGoodsInfoResponseDataProductStoreMerchantCityFromJson(
                data as GetGoodsInfoResponseDataProductStoreMerchantCity, json)
            as T;
      case GetGoodsInfoResponseDataProductStoreMerchantProvince:
        return getGoodsInfoResponseDataProductStoreMerchantProvinceFromJson(
            data as GetGoodsInfoResponseDataProductStoreMerchantProvince,
            json) as T;
      case SignInOpenIdResponseEntityEntity:
        return signInOpenIdResponseEntityEntityFromJson(
            data as SignInOpenIdResponseEntityEntity, json) as T;
      case CityEntity:
        return cityEntityFromJson(data as CityEntity, json) as T;
      case GoodsManageReponseData:
        return goodsManageReponseDataFromJson(
            data as GoodsManageReponseData, json) as T;
      case GoodsManageReponseList:
        return goodsManageReponseListFromJson(
            data as GoodsManageReponseList, json) as T;
      case GoodsManageReponseListProduct:
        return goodsManageReponseListProductFromJson(
            data as GoodsManageReponseListProduct, json) as T;
      case GoodsManageReponseListMerchant:
        return goodsManageReponseListMerchantFromJson(
            data as GoodsManageReponseListMerchant, json) as T;
      case CompanyInfo:
        return companyInfoFromJson(data as CompanyInfo, json) as T;
      case CompanyGoodsType:
        return companyGoodsTypeFromJson(data as CompanyGoodsType, json) as T;
      case CompanyGoodsTypeList:
        return companyGoodsTypeListFromJson(data as CompanyGoodsTypeList, json)
            as T;
      case CompanyNewsType:
        return companyNewsTypeFromJson(data as CompanyNewsType, json) as T;
      case CompanyStatus:
        return companyStatusFromJson(data as CompanyStatus, json) as T;
      case CompanyInfoConfig:
        return companyInfoConfigFromJson(data as CompanyInfoConfig, json) as T;
      case CompanyInfoMerchant:
        return companyInfoMerchantFromJson(data as CompanyInfoMerchant, json)
            as T;
      case CompanyInfoMerchantMerchantCity:
        return companyInfoMerchantMerchantCityFromJson(
            data as CompanyInfoMerchantMerchantCity, json) as T;
      case CompanyInfoMerchantTemplate:
        return companyInfoMerchantTemplateFromJson(
            data as CompanyInfoMerchantTemplate, json) as T;
      case CompanyInfoMerchantTemplates:
        return companyInfoMerchantTemplatesFromJson(
            data as CompanyInfoMerchantTemplates, json) as T;
      case GetProductListResponseData:
        return getProductListResponseDataFromJson(
            data as GetProductListResponseData, json) as T;
      case GetProductListResponseDataList:
        return getProductListResponseDataListFromJson(
            data as GetProductListResponseDataList, json) as T;
      case GetProductListResponseDataListProduct:
        return getProductListResponseDataListProductFromJson(
            data as GetProductListResponseDataListProduct, json) as T;
      case GetProductListResponseDataListMerchant:
        return getProductListResponseDataListMerchantFromJson(
            data as GetProductListResponseDataListMerchant, json) as T;
      case GetImAuthData:
        return getImAuthDataFromJson(data as GetImAuthData, json) as T;
      case MyCollectionResponseEntity:
        return myCollectionResponseEntityFromJson(
            data as MyCollectionResponseEntity, json) as T;
      case MyCollectionResponseList:
        return myCollectionResponseListFromJson(
            data as MyCollectionResponseList, json) as T;
      case MyCollectionResponseListInfo:
        return myCollectionResponseListInfoFromJson(
            data as MyCollectionResponseListInfo, json) as T;
      case MyCollectionResponseListInfoEventInfo:
        return myCollectionResponseListInfoEventInfoFromJson(
            data as MyCollectionResponseListInfoEventInfo, json) as T;
      case MyCollectionResponseListInfoEventInfoProduct:
        return myCollectionResponseListInfoEventInfoProductFromJson(
            data as MyCollectionResponseListInfoEventInfoProduct, json) as T;
      case MyCollectionResponseListInfoEventInfoMerchant:
        return myCollectionResponseListInfoEventInfoMerchantFromJson(
            data as MyCollectionResponseListInfoEventInfoMerchant, json) as T;
      case GetAdvertListRequestEntity:
        return getAdvertListRequestEntityFromJson(
            data as GetAdvertListRequestEntity, json) as T;
      case WbGetClerkListResponseData:
        return wbGetClerkListResponseDataFromJson(
            data as WbGetClerkListResponseData, json) as T;
      case GetChatroomListRequestEntity:
        return getChatroomListRequestEntityFromJson(
            data as GetChatroomListRequestEntity, json) as T;
      case GetRsaResponseData:
        return getRsaResponseDataFromJson(data as GetRsaResponseData, json)
            as T;
      case CustomerClerkListModelEntity:
        return customerClerkListModelEntityFromJson(
            data as CustomerClerkListModelEntity, json) as T;
      case CustomerClerkListModelList:
        return customerClerkListModelListFromJson(
            data as CustomerClerkListModelList, json) as T;
      case GetRecommendMerchantListResponseData:
        return getRecommendMerchantListResponseDataFromJson(
            data as GetRecommendMerchantListResponseData, json) as T;
      case GetMyCardResponseEntity:
        return getMyCardResponseEntityFromJson(
            data as GetMyCardResponseEntity, json) as T;
      case GetMyCardResponseData:
        return getMyCardResponseDataFromJson(
            data as GetMyCardResponseData, json) as T;
      case GetMyCardResponseDataGroupList:
        return getMyCardResponseDataGroupListFromJson(
            data as GetMyCardResponseDataGroupList, json) as T;
      case OrderListResponseEntity:
        return orderListResponseEntityFromJson(
            data as OrderListResponseEntity, json) as T;
      case GetProductListRequestEntity:
        return getProductListRequestEntityFromJson(
            data as GetProductListRequestEntity, json) as T;
      case GetGoodsSpecListResponseData:
        return getGoodsSpecListResponseDataFromJson(
            data as GetGoodsSpecListResponseData, json) as T;
      case GetGoodsSpecListResponseDataProductSpecs:
        return getGoodsSpecListResponseDataProductSpecsFromJson(
            data as GetGoodsSpecListResponseDataProductSpecs, json) as T;
      case CompanyGoods:
        return companyGoodsFromJson(data as CompanyGoods, json) as T;
      case CompanyGoodsList:
        return companyGoodsListFromJson(data as CompanyGoodsList, json) as T;
      case CompanyGoodsListProduct:
        return companyGoodsListProductFromJson(
            data as CompanyGoodsListProduct, json) as T;
      case CompanyGoodsListMerchant:
        return companyGoodsListMerchantFromJson(
            data as CompanyGoodsListMerchant, json) as T;
      case GetSelfImInfoData:
        return getSelfImInfoDataFromJson(data as GetSelfImInfoData, json) as T;
      case OrderInfoEntity:
        return orderInfoEntityFromJson(data as OrderInfoEntity, json) as T;
      case OrderInfoStore:
        return orderInfoStoreFromJson(data as OrderInfoStore, json) as T;
      case OrderInfoOnshelfStore:
        return orderInfoOnshelfStoreFromJson(
            data as OrderInfoOnshelfStore, json) as T;
      case OrderInfoUser:
        return orderInfoUserFromJson(data as OrderInfoUser, json) as T;
      case OrderInfoVariables:
        return orderInfoVariablesFromJson(data as OrderInfoVariables, json)
            as T;
      case OrderInfoItems:
        return orderInfoItemsFromJson(data as OrderInfoItems, json) as T;
      case OrderInfoItemsCoupons:
        return orderInfoItemsCouponsFromJson(
            data as OrderInfoItemsCoupons, json) as T;
      case OrderInfoProduct:
        return orderInfoProductFromJson(data as OrderInfoProduct, json) as T;
      case OrderInfoProductStore:
        return orderInfoProductStoreFromJson(
            data as OrderInfoProductStore, json) as T;
      case OrderInfoProductStoreMerchantCity:
        return orderInfoProductStoreMerchantCityFromJson(
            data as OrderInfoProductStoreMerchantCity, json) as T;
      case OrderInfoProductSkus:
        return orderInfoProductSkusFromJson(data as OrderInfoProductSkus, json)
            as T;
      case OrderInfoProductFileJsonObj:
        return orderInfoProductFileJsonObjFromJson(
            data as OrderInfoProductFileJsonObj, json) as T;
      case GetClerkResponseEntity:
        return getClerkResponseEntityFromJson(
            data as GetClerkResponseEntity, json) as T;
      case GetClerkResponseData:
        return getClerkResponseDataFromJson(data as GetClerkResponseData, json)
            as T;
      case ClerkModel:
        return clerkModelFromJson(data as ClerkModel, json) as T;
    }
    return data as T;
  }

  static _getToJson<T>(Type type, data) {
    switch (type) {
      case CompanyNews:
        return companyNewsToJson(data as CompanyNews);
      case CompanyNewsList:
        return companyNewsListToJson(data as CompanyNewsList);
      case CompanyNewsListEventList:
        return companyNewsListEventListToJson(data as CompanyNewsListEventList);
      case CompanyNewsListEventListProduct:
        return companyNewsListEventListProductToJson(
            data as CompanyNewsListEventListProduct);
      case CompanyNewsListEventListMerchant:
        return companyNewsListEventListMerchantToJson(
            data as CompanyNewsListEventListMerchant);
      case UserInfoResponseData:
        return userInfoResponseDataToJson(data as UserInfoResponseData);
      case UserInfoResponseDataCertList:
        return userInfoResponseDataCertListToJson(
            data as UserInfoResponseDataCertList);
      case UserInfoResponseDataMySolution:
        return userInfoResponseDataMySolutionToJson(
            data as UserInfoResponseDataMySolution);
      case UserInfoResponseDataMySquare:
        return userInfoResponseDataMySquareToJson(
            data as UserInfoResponseDataMySquare);
      case UserInfoResponseDataMyHelp:
        return userInfoResponseDataMyHelpToJson(
            data as UserInfoResponseDataMyHelp);
      case UserInfoResponseDataMyMerchant:
        return userInfoResponseDataMyMerchantToJson(
            data as UserInfoResponseDataMyMerchant);
      case UserInfoResponseDataMerchants:
        return userInfoResponseDataMerchantsToJson(
            data as UserInfoResponseDataMerchants);
      case GetChatroomListResponseData:
        return getChatroomListResponseDataToJson(
            data as GetChatroomListResponseData);
      case MemberListModelEntity:
        return memberListModelEntityToJson(data as MemberListModelEntity);
      case MemberListModelList:
        return memberListModelListToJson(data as MemberListModelList);
      case GetImChatListResponseData:
        return getImChatListResponseDataToJson(
            data as GetImChatListResponseData);
      case MerchantInfoResponseData:
        return merchantInfoResponseDataToJson(data as MerchantInfoResponseData);
      case MerchantInfoResponseDataMerchantCity:
        return merchantInfoResponseDataMerchantCityToJson(
            data as MerchantInfoResponseDataMerchantCity);
      case MerchantInfoResponseDataTemplates:
        return merchantInfoResponseDataTemplatesToJson(
            data as MerchantInfoResponseDataTemplates);
      case MerchantInfoResponseDataServices:
        return merchantInfoResponseDataServicesToJson(
            data as MerchantInfoResponseDataServices);
      case MerchantInfoResponseDataCheckProducts:
        return merchantInfoResponseDataCheckProductsToJson(
            data as MerchantInfoResponseDataCheckProducts);
      case MerchantInfoResponseDataProducts:
        return merchantInfoResponseDataProductsToJson(
            data as MerchantInfoResponseDataProducts);
      case GetAdvertListResponseData:
        return getAdvertListResponseDataToJson(
            data as GetAdvertListResponseData);
      case ShoppingCartEntity:
        return shoppingCartEntityToJson(data as ShoppingCartEntity);
      case ShoppingCartItems:
        return shoppingCartItemsToJson(data as ShoppingCartItems);
      case GetConfigResponseData:
        return getConfigResponseDataToJson(data as GetConfigResponseData);
      case SignInResponseData:
        return signInResponseDataToJson(data as SignInResponseData);
      case CustomerMerchantListModelEntity:
        return customerMerchantListModelEntityToJson(
            data as CustomerMerchantListModelEntity);
      case CustomerMerchantListModelList:
        return customerMerchantListModelListToJson(
            data as CustomerMerchantListModelList);
      case AgentListModelEntity:
        return agentListModelEntityToJson(data as AgentListModelEntity);
      case AgentListModelList:
        return agentListModelListToJson(data as AgentListModelList);
      case LogisticsEntity:
        return logisticsEntityToJson(data as LogisticsEntity);
      case LogisticsList:
        return logisticsListToJson(data as LogisticsList);
      case GetRecommendMerchantListRequestEntity:
        return getRecommendMerchantListRequestEntityToJson(
            data as GetRecommendMerchantListRequestEntity);
      case GetGoodsInfoResponseData:
        return getGoodsInfoResponseDataToJson(data as GetGoodsInfoResponseData);
      case GetGoodsInfoResponseDataRebateEventSales:
        return getGoodsInfoResponseDataRebateEventSalesToJson(
            data as GetGoodsInfoResponseDataRebateEventSales);
      case GetGoodsInfoResponseDataRebateEventProducts:
        return getGoodsInfoResponseDataRebateEventProductsToJson(
            data as GetGoodsInfoResponseDataRebateEventProducts);
      case GetGoodsInfoResponseDataOnshelf:
        return getGoodsInfoResponseDataOnshelfToJson(
            data as GetGoodsInfoResponseDataOnshelf);
      case GetGoodsInfoResponseDataOnshelfOnshelfSkus:
        return getGoodsInfoResponseDataOnshelfOnshelfSkusToJson(
            data as GetGoodsInfoResponseDataOnshelfOnshelfSkus);
      case GetGoodsInfoResponseDataMerchant:
        return getGoodsInfoResponseDataMerchantToJson(
            data as GetGoodsInfoResponseDataMerchant);
      case GetGoodsInfoResponseDataMerchantMerchantCity:
        return getGoodsInfoResponseDataMerchantMerchantCityToJson(
            data as GetGoodsInfoResponseDataMerchantMerchantCity);
      case GetGoodsInfoResponseDataMerchantMerchantProvince:
        return getGoodsInfoResponseDataMerchantMerchantProvinceToJson(
            data as GetGoodsInfoResponseDataMerchantMerchantProvince);
      case GetGoodsInfoResponseDataFileJsonObj:
        return getGoodsInfoResponseDataFileJsonObjToJson(
            data as GetGoodsInfoResponseDataFileJsonObj);
      case GetGoodsInfoResponseDataProduct:
        return getGoodsInfoResponseDataProductToJson(
            data as GetGoodsInfoResponseDataProduct);
      case GetGoodsInfoResponseDataProductSkus:
        return getGoodsInfoResponseDataProductSkusToJson(
            data as GetGoodsInfoResponseDataProductSkus);
      case GetGoodsInfoResponseDataProductFileJsonObj:
        return getGoodsInfoResponseDataProductFileJsonObjToJson(
            data as GetGoodsInfoResponseDataProductFileJsonObj);
      case GetGoodsInfoResponseDataProductStore:
        return getGoodsInfoResponseDataProductStoreToJson(
            data as GetGoodsInfoResponseDataProductStore);
      case GetGoodsInfoResponseDataProductStoreMerchantCity:
        return getGoodsInfoResponseDataProductStoreMerchantCityToJson(
            data as GetGoodsInfoResponseDataProductStoreMerchantCity);
      case GetGoodsInfoResponseDataProductStoreMerchantProvince:
        return getGoodsInfoResponseDataProductStoreMerchantProvinceToJson(
            data as GetGoodsInfoResponseDataProductStoreMerchantProvince);
      case SignInOpenIdResponseEntityEntity:
        return signInOpenIdResponseEntityEntityToJson(
            data as SignInOpenIdResponseEntityEntity);
      case CityEntity:
        return cityEntityToJson(data as CityEntity);
      case GoodsManageReponseData:
        return goodsManageReponseDataToJson(data as GoodsManageReponseData);
      case GoodsManageReponseList:
        return goodsManageReponseListToJson(data as GoodsManageReponseList);
      case GoodsManageReponseListProduct:
        return goodsManageReponseListProductToJson(
            data as GoodsManageReponseListProduct);
      case GoodsManageReponseListMerchant:
        return goodsManageReponseListMerchantToJson(
            data as GoodsManageReponseListMerchant);
      case CompanyInfo:
        return companyInfoToJson(data as CompanyInfo);
      case CompanyGoodsType:
        return companyGoodsTypeToJson(data as CompanyGoodsType);
      case CompanyGoodsTypeList:
        return companyGoodsTypeListToJson(data as CompanyGoodsTypeList);
      case CompanyNewsType:
        return companyNewsTypeToJson(data as CompanyNewsType);
      case CompanyStatus:
        return companyStatusToJson(data as CompanyStatus);
      case CompanyInfoConfig:
        return companyInfoConfigToJson(data as CompanyInfoConfig);
      case CompanyInfoMerchant:
        return companyInfoMerchantToJson(data as CompanyInfoMerchant);
      case CompanyInfoMerchantMerchantCity:
        return companyInfoMerchantMerchantCityToJson(
            data as CompanyInfoMerchantMerchantCity);
      case CompanyInfoMerchantTemplate:
        return companyInfoMerchantTemplateToJson(
            data as CompanyInfoMerchantTemplate);
      case CompanyInfoMerchantTemplates:
        return companyInfoMerchantTemplatesToJson(
            data as CompanyInfoMerchantTemplates);
      case GetProductListResponseData:
        return getProductListResponseDataToJson(
            data as GetProductListResponseData);
      case GetProductListResponseDataList:
        return getProductListResponseDataListToJson(
            data as GetProductListResponseDataList);
      case GetProductListResponseDataListProduct:
        return getProductListResponseDataListProductToJson(
            data as GetProductListResponseDataListProduct);
      case GetProductListResponseDataListMerchant:
        return getProductListResponseDataListMerchantToJson(
            data as GetProductListResponseDataListMerchant);
      case GetImAuthData:
        return getImAuthDataToJson(data as GetImAuthData);
      case MyCollectionResponseEntity:
        return myCollectionResponseEntityToJson(
            data as MyCollectionResponseEntity);
      case MyCollectionResponseList:
        return myCollectionResponseListToJson(data as MyCollectionResponseList);
      case MyCollectionResponseListInfo:
        return myCollectionResponseListInfoToJson(
            data as MyCollectionResponseListInfo);
      case MyCollectionResponseListInfoEventInfo:
        return myCollectionResponseListInfoEventInfoToJson(
            data as MyCollectionResponseListInfoEventInfo);
      case MyCollectionResponseListInfoEventInfoProduct:
        return myCollectionResponseListInfoEventInfoProductToJson(
            data as MyCollectionResponseListInfoEventInfoProduct);
      case MyCollectionResponseListInfoEventInfoMerchant:
        return myCollectionResponseListInfoEventInfoMerchantToJson(
            data as MyCollectionResponseListInfoEventInfoMerchant);
      case GetAdvertListRequestEntity:
        return getAdvertListRequestEntityToJson(
            data as GetAdvertListRequestEntity);
      case WbGetClerkListResponseData:
        return wbGetClerkListResponseDataToJson(
            data as WbGetClerkListResponseData);
      case GetChatroomListRequestEntity:
        return getChatroomListRequestEntityToJson(
            data as GetChatroomListRequestEntity);
      case GetRsaResponseData:
        return getRsaResponseDataToJson(data as GetRsaResponseData);
      case CustomerClerkListModelEntity:
        return customerClerkListModelEntityToJson(
            data as CustomerClerkListModelEntity);
      case CustomerClerkListModelList:
        return customerClerkListModelListToJson(
            data as CustomerClerkListModelList);
      case GetRecommendMerchantListResponseData:
        return getRecommendMerchantListResponseDataToJson(
            data as GetRecommendMerchantListResponseData);
      case GetMyCardResponseEntity:
        return getMyCardResponseEntityToJson(data as GetMyCardResponseEntity);
      case GetMyCardResponseData:
        return getMyCardResponseDataToJson(data as GetMyCardResponseData);
      case GetMyCardResponseDataGroupList:
        return getMyCardResponseDataGroupListToJson(
            data as GetMyCardResponseDataGroupList);
      case OrderListResponseEntity:
        return orderListResponseEntityToJson(data as OrderListResponseEntity);
      case GetProductListRequestEntity:
        return getProductListRequestEntityToJson(
            data as GetProductListRequestEntity);
      case GetGoodsSpecListResponseData:
        return getGoodsSpecListResponseDataToJson(
            data as GetGoodsSpecListResponseData);
      case GetGoodsSpecListResponseDataProductSpecs:
        return getGoodsSpecListResponseDataProductSpecsToJson(
            data as GetGoodsSpecListResponseDataProductSpecs);
      case CompanyGoods:
        return companyGoodsToJson(data as CompanyGoods);
      case CompanyGoodsList:
        return companyGoodsListToJson(data as CompanyGoodsList);
      case CompanyGoodsListProduct:
        return companyGoodsListProductToJson(data as CompanyGoodsListProduct);
      case CompanyGoodsListMerchant:
        return companyGoodsListMerchantToJson(data as CompanyGoodsListMerchant);
      case GetSelfImInfoData:
        return getSelfImInfoDataToJson(data as GetSelfImInfoData);
      case OrderInfoEntity:
        return orderInfoEntityToJson(data as OrderInfoEntity);
      case OrderInfoStore:
        return orderInfoStoreToJson(data as OrderInfoStore);
      case OrderInfoOnshelfStore:
        return orderInfoOnshelfStoreToJson(data as OrderInfoOnshelfStore);
      case OrderInfoUser:
        return orderInfoUserToJson(data as OrderInfoUser);
      case OrderInfoVariables:
        return orderInfoVariablesToJson(data as OrderInfoVariables);
      case OrderInfoItems:
        return orderInfoItemsToJson(data as OrderInfoItems);
      case OrderInfoItemsCoupons:
        return orderInfoItemsCouponsToJson(data as OrderInfoItemsCoupons);
      case OrderInfoProduct:
        return orderInfoProductToJson(data as OrderInfoProduct);
      case OrderInfoProductStore:
        return orderInfoProductStoreToJson(data as OrderInfoProductStore);
      case OrderInfoProductStoreMerchantCity:
        return orderInfoProductStoreMerchantCityToJson(
            data as OrderInfoProductStoreMerchantCity);
      case OrderInfoProductSkus:
        return orderInfoProductSkusToJson(data as OrderInfoProductSkus);
      case OrderInfoProductFileJsonObj:
        return orderInfoProductFileJsonObjToJson(
            data as OrderInfoProductFileJsonObj);
      case GetClerkResponseEntity:
        return getClerkResponseEntityToJson(data as GetClerkResponseEntity);
      case GetClerkResponseData:
        return getClerkResponseDataToJson(data as GetClerkResponseData);
      case ClerkModel:
        return clerkModelToJson(data as ClerkModel);
    }
    return data as T;
  }

  //Go back to a single instance by type
  static _fromJsonSingle<M>(json) {
    String type = M.toString();
    if (type == (CompanyNews).toString()) {
      return CompanyNews().fromJson(json);
    }
    if (type == (CompanyNewsList).toString()) {
      return CompanyNewsList().fromJson(json);
    }
    if (type == (CompanyNewsListEventList).toString()) {
      return CompanyNewsListEventList().fromJson(json);
    }
    if (type == (CompanyNewsListEventListProduct).toString()) {
      return CompanyNewsListEventListProduct().fromJson(json);
    }
    if (type == (CompanyNewsListEventListMerchant).toString()) {
      return CompanyNewsListEventListMerchant().fromJson(json);
    }
    if (type == (UserInfoResponseData).toString()) {
      return UserInfoResponseData().fromJson(json);
    }
    if (type == (UserInfoResponseDataCertList).toString()) {
      return UserInfoResponseDataCertList().fromJson(json);
    }
    if (type == (UserInfoResponseDataMySolution).toString()) {
      return UserInfoResponseDataMySolution().fromJson(json);
    }
    if (type == (UserInfoResponseDataMySquare).toString()) {
      return UserInfoResponseDataMySquare().fromJson(json);
    }
    if (type == (UserInfoResponseDataMyHelp).toString()) {
      return UserInfoResponseDataMyHelp().fromJson(json);
    }
    if (type == (UserInfoResponseDataMyMerchant).toString()) {
      return UserInfoResponseDataMyMerchant().fromJson(json);
    }
    if (type == (UserInfoResponseDataMerchants).toString()) {
      return UserInfoResponseDataMerchants().fromJson(json);
    }
    if (type == (GetChatroomListResponseData).toString()) {
      return GetChatroomListResponseData().fromJson(json);
    }
    if (type == (MemberListModelEntity).toString()) {
      return MemberListModelEntity().fromJson(json);
    }
    if (type == (MemberListModelList).toString()) {
      return MemberListModelList().fromJson(json);
    }
    if (type == (GetImChatListResponseData).toString()) {
      return GetImChatListResponseData().fromJson(json);
    }
    if (type == (MerchantInfoResponseData).toString()) {
      return MerchantInfoResponseData().fromJson(json);
    }
    if (type == (MerchantInfoResponseDataMerchantCity).toString()) {
      return MerchantInfoResponseDataMerchantCity().fromJson(json);
    }
    if (type == (MerchantInfoResponseDataTemplates).toString()) {
      return MerchantInfoResponseDataTemplates().fromJson(json);
    }
    if (type == (MerchantInfoResponseDataServices).toString()) {
      return MerchantInfoResponseDataServices().fromJson(json);
    }
    if (type == (MerchantInfoResponseDataCheckProducts).toString()) {
      return MerchantInfoResponseDataCheckProducts().fromJson(json);
    }
    if (type == (MerchantInfoResponseDataProducts).toString()) {
      return MerchantInfoResponseDataProducts().fromJson(json);
    }
    if (type == (GetAdvertListResponseData).toString()) {
      return GetAdvertListResponseData().fromJson(json);
    }
    if (type == (ShoppingCartEntity).toString()) {
      return ShoppingCartEntity().fromJson(json);
    }
    if (type == (ShoppingCartItems).toString()) {
      return ShoppingCartItems().fromJson(json);
    }
    if (type == (GetConfigResponseData).toString()) {
      return GetConfigResponseData().fromJson(json);
    }
    if (type == (SignInResponseData).toString()) {
      return SignInResponseData().fromJson(json);
    }
    if (type == (CustomerMerchantListModelEntity).toString()) {
      return CustomerMerchantListModelEntity().fromJson(json);
    }
    if (type == (CustomerMerchantListModelList).toString()) {
      return CustomerMerchantListModelList().fromJson(json);
    }
    if (type == (AgentListModelEntity).toString()) {
      return AgentListModelEntity().fromJson(json);
    }
    if (type == (AgentListModelList).toString()) {
      return AgentListModelList().fromJson(json);
    }
    if (type == (LogisticsEntity).toString()) {
      return LogisticsEntity().fromJson(json);
    }
    if (type == (LogisticsList).toString()) {
      return LogisticsList().fromJson(json);
    }
    if (type == (GetRecommendMerchantListRequestEntity).toString()) {
      return GetRecommendMerchantListRequestEntity().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseData).toString()) {
      return GetGoodsInfoResponseData().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseDataRebateEventSales).toString()) {
      return GetGoodsInfoResponseDataRebateEventSales().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseDataRebateEventProducts).toString()) {
      return GetGoodsInfoResponseDataRebateEventProducts().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseDataOnshelf).toString()) {
      return GetGoodsInfoResponseDataOnshelf().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseDataOnshelfOnshelfSkus).toString()) {
      return GetGoodsInfoResponseDataOnshelfOnshelfSkus().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseDataMerchant).toString()) {
      return GetGoodsInfoResponseDataMerchant().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseDataMerchantMerchantCity).toString()) {
      return GetGoodsInfoResponseDataMerchantMerchantCity().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseDataMerchantMerchantProvince).toString()) {
      return GetGoodsInfoResponseDataMerchantMerchantProvince().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseDataFileJsonObj).toString()) {
      return GetGoodsInfoResponseDataFileJsonObj().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseDataProduct).toString()) {
      return GetGoodsInfoResponseDataProduct().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseDataProductSkus).toString()) {
      return GetGoodsInfoResponseDataProductSkus().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseDataProductFileJsonObj).toString()) {
      return GetGoodsInfoResponseDataProductFileJsonObj().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseDataProductStore).toString()) {
      return GetGoodsInfoResponseDataProductStore().fromJson(json);
    }
    if (type == (GetGoodsInfoResponseDataProductStoreMerchantCity).toString()) {
      return GetGoodsInfoResponseDataProductStoreMerchantCity().fromJson(json);
    }
    if (type ==
        (GetGoodsInfoResponseDataProductStoreMerchantProvince).toString()) {
      return GetGoodsInfoResponseDataProductStoreMerchantProvince()
          .fromJson(json);
    }
    if (type == (SignInOpenIdResponseEntityEntity).toString()) {
      return SignInOpenIdResponseEntityEntity().fromJson(json);
    }
    if (type == (CityEntity).toString()) {
      return CityEntity().fromJson(json);
    }
    if (type == (GoodsManageReponseData).toString()) {
      return GoodsManageReponseData().fromJson(json);
    }
    if (type == (GoodsManageReponseList).toString()) {
      return GoodsManageReponseList().fromJson(json);
    }
    if (type == (GoodsManageReponseListProduct).toString()) {
      return GoodsManageReponseListProduct().fromJson(json);
    }
    if (type == (GoodsManageReponseListMerchant).toString()) {
      return GoodsManageReponseListMerchant().fromJson(json);
    }
    if (type == (CompanyInfo).toString()) {
      return CompanyInfo().fromJson(json);
    }
    if (type == (CompanyGoodsType).toString()) {
      return CompanyGoodsType().fromJson(json);
    }
    if (type == (CompanyGoodsTypeList).toString()) {
      return CompanyGoodsTypeList().fromJson(json);
    }
    if (type == (CompanyNewsType).toString()) {
      return CompanyNewsType().fromJson(json);
    }
    if (type == (CompanyStatus).toString()) {
      return CompanyStatus().fromJson(json);
    }
    if (type == (CompanyInfoConfig).toString()) {
      return CompanyInfoConfig().fromJson(json);
    }
    if (type == (CompanyInfoMerchant).toString()) {
      return CompanyInfoMerchant().fromJson(json);
    }
    if (type == (CompanyInfoMerchantMerchantCity).toString()) {
      return CompanyInfoMerchantMerchantCity().fromJson(json);
    }
    if (type == (CompanyInfoMerchantTemplate).toString()) {
      return CompanyInfoMerchantTemplate().fromJson(json);
    }
    if (type == (CompanyInfoMerchantTemplates).toString()) {
      return CompanyInfoMerchantTemplates().fromJson(json);
    }
    if (type == (GetProductListResponseData).toString()) {
      return GetProductListResponseData().fromJson(json);
    }
    if (type == (GetProductListResponseDataList).toString()) {
      return GetProductListResponseDataList().fromJson(json);
    }
    if (type == (GetProductListResponseDataListProduct).toString()) {
      return GetProductListResponseDataListProduct().fromJson(json);
    }
    if (type == (GetProductListResponseDataListMerchant).toString()) {
      return GetProductListResponseDataListMerchant().fromJson(json);
    }
    if (type == (GetImAuthData).toString()) {
      return GetImAuthData().fromJson(json);
    }
    if (type == (MyCollectionResponseEntity).toString()) {
      return MyCollectionResponseEntity().fromJson(json);
    }
    if (type == (MyCollectionResponseList).toString()) {
      return MyCollectionResponseList().fromJson(json);
    }
    if (type == (MyCollectionResponseListInfo).toString()) {
      return MyCollectionResponseListInfo().fromJson(json);
    }
    if (type == (MyCollectionResponseListInfoEventInfo).toString()) {
      return MyCollectionResponseListInfoEventInfo().fromJson(json);
    }
    if (type == (MyCollectionResponseListInfoEventInfoProduct).toString()) {
      return MyCollectionResponseListInfoEventInfoProduct().fromJson(json);
    }
    if (type == (MyCollectionResponseListInfoEventInfoMerchant).toString()) {
      return MyCollectionResponseListInfoEventInfoMerchant().fromJson(json);
    }
    if (type == (GetAdvertListRequestEntity).toString()) {
      return GetAdvertListRequestEntity().fromJson(json);
    }
    if (type == (WbGetClerkListResponseData).toString()) {
      return WbGetClerkListResponseData().fromJson(json);
    }
    if (type == (GetChatroomListRequestEntity).toString()) {
      return GetChatroomListRequestEntity().fromJson(json);
    }
    if (type == (GetRsaResponseData).toString()) {
      return GetRsaResponseData().fromJson(json);
    }
    if (type == (CustomerClerkListModelEntity).toString()) {
      return CustomerClerkListModelEntity().fromJson(json);
    }
    if (type == (CustomerClerkListModelList).toString()) {
      return CustomerClerkListModelList().fromJson(json);
    }
    if (type == (GetRecommendMerchantListResponseData).toString()) {
      return GetRecommendMerchantListResponseData().fromJson(json);
    }
    if (type == (GetMyCardResponseEntity).toString()) {
      return GetMyCardResponseEntity().fromJson(json);
    }
    if (type == (GetMyCardResponseData).toString()) {
      return GetMyCardResponseData().fromJson(json);
    }
    if (type == (GetMyCardResponseDataGroupList).toString()) {
      return GetMyCardResponseDataGroupList().fromJson(json);
    }
    if (type == (OrderListResponseEntity).toString()) {
      return OrderListResponseEntity().fromJson(json);
    }
    if (type == (GetProductListRequestEntity).toString()) {
      return GetProductListRequestEntity().fromJson(json);
    }
    if (type == (GetGoodsSpecListResponseData).toString()) {
      return GetGoodsSpecListResponseData().fromJson(json);
    }
    if (type == (GetGoodsSpecListResponseDataProductSpecs).toString()) {
      return GetGoodsSpecListResponseDataProductSpecs().fromJson(json);
    }
    if (type == (CompanyGoods).toString()) {
      return CompanyGoods().fromJson(json);
    }
    if (type == (CompanyGoodsList).toString()) {
      return CompanyGoodsList().fromJson(json);
    }
    if (type == (CompanyGoodsListProduct).toString()) {
      return CompanyGoodsListProduct().fromJson(json);
    }
    if (type == (CompanyGoodsListMerchant).toString()) {
      return CompanyGoodsListMerchant().fromJson(json);
    }
    if (type == (GetSelfImInfoData).toString()) {
      return GetSelfImInfoData().fromJson(json);
    }
    if (type == (OrderInfoEntity).toString()) {
      return OrderInfoEntity().fromJson(json);
    }
    if (type == (OrderInfoStore).toString()) {
      return OrderInfoStore().fromJson(json);
    }
    if (type == (OrderInfoOnshelfStore).toString()) {
      return OrderInfoOnshelfStore().fromJson(json);
    }
    if (type == (OrderInfoUser).toString()) {
      return OrderInfoUser().fromJson(json);
    }
    if (type == (OrderInfoVariables).toString()) {
      return OrderInfoVariables().fromJson(json);
    }
    if (type == (OrderInfoItems).toString()) {
      return OrderInfoItems().fromJson(json);
    }
    if (type == (OrderInfoItemsCoupons).toString()) {
      return OrderInfoItemsCoupons().fromJson(json);
    }
    if (type == (OrderInfoProduct).toString()) {
      return OrderInfoProduct().fromJson(json);
    }
    if (type == (OrderInfoProductStore).toString()) {
      return OrderInfoProductStore().fromJson(json);
    }
    if (type == (OrderInfoProductStoreMerchantCity).toString()) {
      return OrderInfoProductStoreMerchantCity().fromJson(json);
    }
    if (type == (OrderInfoProductSkus).toString()) {
      return OrderInfoProductSkus().fromJson(json);
    }
    if (type == (OrderInfoProductFileJsonObj).toString()) {
      return OrderInfoProductFileJsonObj().fromJson(json);
    }
    if (type == (GetClerkResponseEntity).toString()) {
      return GetClerkResponseEntity().fromJson(json);
    }
    if (type == (GetClerkResponseData).toString()) {
      return GetClerkResponseData().fromJson(json);
    }
    if (type == (ClerkModel).toString()) {
      return ClerkModel().fromJson(json);
    }

    return null;
  }

  //list is returned by type
  static M _getListChildType<M>(List data) {
    if (<CompanyNews>[] is M) {
      return data.map<CompanyNews>((e) => CompanyNews().fromJson(e)).toList()
          as M;
    }
    if (<CompanyNewsList>[] is M) {
      return data
          .map<CompanyNewsList>((e) => CompanyNewsList().fromJson(e))
          .toList() as M;
    }
    if (<CompanyNewsListEventList>[] is M) {
      return data
          .map<CompanyNewsListEventList>(
              (e) => CompanyNewsListEventList().fromJson(e))
          .toList() as M;
    }
    if (<CompanyNewsListEventListProduct>[] is M) {
      return data
          .map<CompanyNewsListEventListProduct>(
              (e) => CompanyNewsListEventListProduct().fromJson(e))
          .toList() as M;
    }
    if (<CompanyNewsListEventListMerchant>[] is M) {
      return data
          .map<CompanyNewsListEventListMerchant>(
              (e) => CompanyNewsListEventListMerchant().fromJson(e))
          .toList() as M;
    }
    if (<UserInfoResponseData>[] is M) {
      return data
          .map<UserInfoResponseData>((e) => UserInfoResponseData().fromJson(e))
          .toList() as M;
    }
    if (<UserInfoResponseDataCertList>[] is M) {
      return data
          .map<UserInfoResponseDataCertList>(
              (e) => UserInfoResponseDataCertList().fromJson(e))
          .toList() as M;
    }
    if (<UserInfoResponseDataMySolution>[] is M) {
      return data
          .map<UserInfoResponseDataMySolution>(
              (e) => UserInfoResponseDataMySolution().fromJson(e))
          .toList() as M;
    }
    if (<UserInfoResponseDataMySquare>[] is M) {
      return data
          .map<UserInfoResponseDataMySquare>(
              (e) => UserInfoResponseDataMySquare().fromJson(e))
          .toList() as M;
    }
    if (<UserInfoResponseDataMyHelp>[] is M) {
      return data
          .map<UserInfoResponseDataMyHelp>(
              (e) => UserInfoResponseDataMyHelp().fromJson(e))
          .toList() as M;
    }
    if (<UserInfoResponseDataMyMerchant>[] is M) {
      return data
          .map<UserInfoResponseDataMyMerchant>(
              (e) => UserInfoResponseDataMyMerchant().fromJson(e))
          .toList() as M;
    }
    if (<UserInfoResponseDataMerchants>[] is M) {
      return data
          .map<UserInfoResponseDataMerchants>(
              (e) => UserInfoResponseDataMerchants().fromJson(e))
          .toList() as M;
    }
    if (<GetChatroomListResponseData>[] is M) {
      return data
          .map<GetChatroomListResponseData>(
              (e) => GetChatroomListResponseData().fromJson(e))
          .toList() as M;
    }
    if (<MemberListModelEntity>[] is M) {
      return data
          .map<MemberListModelEntity>(
              (e) => MemberListModelEntity().fromJson(e))
          .toList() as M;
    }
    if (<MemberListModelList>[] is M) {
      return data
          .map<MemberListModelList>((e) => MemberListModelList().fromJson(e))
          .toList() as M;
    }
    if (<GetImChatListResponseData>[] is M) {
      return data
          .map<GetImChatListResponseData>(
              (e) => GetImChatListResponseData().fromJson(e))
          .toList() as M;
    }
    if (<MerchantInfoResponseData>[] is M) {
      return data
          .map<MerchantInfoResponseData>(
              (e) => MerchantInfoResponseData().fromJson(e))
          .toList() as M;
    }
    if (<MerchantInfoResponseDataMerchantCity>[] is M) {
      return data
          .map<MerchantInfoResponseDataMerchantCity>(
              (e) => MerchantInfoResponseDataMerchantCity().fromJson(e))
          .toList() as M;
    }
    if (<MerchantInfoResponseDataTemplates>[] is M) {
      return data
          .map<MerchantInfoResponseDataTemplates>(
              (e) => MerchantInfoResponseDataTemplates().fromJson(e))
          .toList() as M;
    }
    if (<MerchantInfoResponseDataServices>[] is M) {
      return data
          .map<MerchantInfoResponseDataServices>(
              (e) => MerchantInfoResponseDataServices().fromJson(e))
          .toList() as M;
    }
    if (<MerchantInfoResponseDataCheckProducts>[] is M) {
      return data
          .map<MerchantInfoResponseDataCheckProducts>(
              (e) => MerchantInfoResponseDataCheckProducts().fromJson(e))
          .toList() as M;
    }
    if (<MerchantInfoResponseDataProducts>[] is M) {
      return data
          .map<MerchantInfoResponseDataProducts>(
              (e) => MerchantInfoResponseDataProducts().fromJson(e))
          .toList() as M;
    }
    if (<GetAdvertListResponseData>[] is M) {
      return data
          .map<GetAdvertListResponseData>(
              (e) => GetAdvertListResponseData().fromJson(e))
          .toList() as M;
    }
    if (<ShoppingCartEntity>[] is M) {
      return data
          .map<ShoppingCartEntity>((e) => ShoppingCartEntity().fromJson(e))
          .toList() as M;
    }
    if (<ShoppingCartItems>[] is M) {
      return data
          .map<ShoppingCartItems>((e) => ShoppingCartItems().fromJson(e))
          .toList() as M;
    }
    if (<GetConfigResponseData>[] is M) {
      return data
          .map<GetConfigResponseData>(
              (e) => GetConfigResponseData().fromJson(e))
          .toList() as M;
    }
    if (<SignInResponseData>[] is M) {
      return data
          .map<SignInResponseData>((e) => SignInResponseData().fromJson(e))
          .toList() as M;
    }
    if (<CustomerMerchantListModelEntity>[] is M) {
      return data
          .map<CustomerMerchantListModelEntity>(
              (e) => CustomerMerchantListModelEntity().fromJson(e))
          .toList() as M;
    }
    if (<CustomerMerchantListModelList>[] is M) {
      return data
          .map<CustomerMerchantListModelList>(
              (e) => CustomerMerchantListModelList().fromJson(e))
          .toList() as M;
    }
    if (<AgentListModelEntity>[] is M) {
      return data
          .map<AgentListModelEntity>((e) => AgentListModelEntity().fromJson(e))
          .toList() as M;
    }
    if (<AgentListModelList>[] is M) {
      return data
          .map<AgentListModelList>((e) => AgentListModelList().fromJson(e))
          .toList() as M;
    }
    if (<LogisticsEntity>[] is M) {
      return data
          .map<LogisticsEntity>((e) => LogisticsEntity().fromJson(e))
          .toList() as M;
    }
    if (<LogisticsList>[] is M) {
      return data
          .map<LogisticsList>((e) => LogisticsList().fromJson(e))
          .toList() as M;
    }
    if (<GetRecommendMerchantListRequestEntity>[] is M) {
      return data
          .map<GetRecommendMerchantListRequestEntity>(
              (e) => GetRecommendMerchantListRequestEntity().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseData>[] is M) {
      return data
          .map<GetGoodsInfoResponseData>(
              (e) => GetGoodsInfoResponseData().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataRebateEventSales>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataRebateEventSales>(
              (e) => GetGoodsInfoResponseDataRebateEventSales().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataRebateEventProducts>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataRebateEventProducts>(
              (e) => GetGoodsInfoResponseDataRebateEventProducts().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataOnshelf>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataOnshelf>(
              (e) => GetGoodsInfoResponseDataOnshelf().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataOnshelfOnshelfSkus>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataOnshelfOnshelfSkus>(
              (e) => GetGoodsInfoResponseDataOnshelfOnshelfSkus().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataMerchant>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataMerchant>(
              (e) => GetGoodsInfoResponseDataMerchant().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataMerchantMerchantCity>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataMerchantMerchantCity>(
              (e) => GetGoodsInfoResponseDataMerchantMerchantCity().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataMerchantMerchantProvince>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataMerchantMerchantProvince>((e) =>
              GetGoodsInfoResponseDataMerchantMerchantProvince().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataFileJsonObj>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataFileJsonObj>(
              (e) => GetGoodsInfoResponseDataFileJsonObj().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataProduct>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataProduct>(
              (e) => GetGoodsInfoResponseDataProduct().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataProductSkus>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataProductSkus>(
              (e) => GetGoodsInfoResponseDataProductSkus().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataProductFileJsonObj>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataProductFileJsonObj>(
              (e) => GetGoodsInfoResponseDataProductFileJsonObj().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataProductStore>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataProductStore>(
              (e) => GetGoodsInfoResponseDataProductStore().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataProductStoreMerchantCity>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataProductStoreMerchantCity>((e) =>
              GetGoodsInfoResponseDataProductStoreMerchantCity().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsInfoResponseDataProductStoreMerchantProvince>[] is M) {
      return data
          .map<GetGoodsInfoResponseDataProductStoreMerchantProvince>((e) =>
              GetGoodsInfoResponseDataProductStoreMerchantProvince()
                  .fromJson(e))
          .toList() as M;
    }
    if (<SignInOpenIdResponseEntityEntity>[] is M) {
      return data
          .map<SignInOpenIdResponseEntityEntity>(
              (e) => SignInOpenIdResponseEntityEntity().fromJson(e))
          .toList() as M;
    }
    if (<CityEntity>[] is M) {
      return data.map<CityEntity>((e) => CityEntity().fromJson(e)).toList()
          as M;
    }
    if (<GoodsManageReponseData>[] is M) {
      return data
          .map<GoodsManageReponseData>(
              (e) => GoodsManageReponseData().fromJson(e))
          .toList() as M;
    }
    if (<GoodsManageReponseList>[] is M) {
      return data
          .map<GoodsManageReponseList>(
              (e) => GoodsManageReponseList().fromJson(e))
          .toList() as M;
    }
    if (<GoodsManageReponseListProduct>[] is M) {
      return data
          .map<GoodsManageReponseListProduct>(
              (e) => GoodsManageReponseListProduct().fromJson(e))
          .toList() as M;
    }
    if (<GoodsManageReponseListMerchant>[] is M) {
      return data
          .map<GoodsManageReponseListMerchant>(
              (e) => GoodsManageReponseListMerchant().fromJson(e))
          .toList() as M;
    }
    if (<CompanyInfo>[] is M) {
      return data.map<CompanyInfo>((e) => CompanyInfo().fromJson(e)).toList()
          as M;
    }
    if (<CompanyGoodsType>[] is M) {
      return data
          .map<CompanyGoodsType>((e) => CompanyGoodsType().fromJson(e))
          .toList() as M;
    }
    if (<CompanyGoodsTypeList>[] is M) {
      return data
          .map<CompanyGoodsTypeList>((e) => CompanyGoodsTypeList().fromJson(e))
          .toList() as M;
    }
    if (<CompanyNewsType>[] is M) {
      return data
          .map<CompanyNewsType>((e) => CompanyNewsType().fromJson(e))
          .toList() as M;
    }
    if (<CompanyStatus>[] is M) {
      return data
          .map<CompanyStatus>((e) => CompanyStatus().fromJson(e))
          .toList() as M;
    }
    if (<CompanyInfoConfig>[] is M) {
      return data
          .map<CompanyInfoConfig>((e) => CompanyInfoConfig().fromJson(e))
          .toList() as M;
    }
    if (<CompanyInfoMerchant>[] is M) {
      return data
          .map<CompanyInfoMerchant>((e) => CompanyInfoMerchant().fromJson(e))
          .toList() as M;
    }
    if (<CompanyInfoMerchantMerchantCity>[] is M) {
      return data
          .map<CompanyInfoMerchantMerchantCity>(
              (e) => CompanyInfoMerchantMerchantCity().fromJson(e))
          .toList() as M;
    }
    if (<CompanyInfoMerchantTemplate>[] is M) {
      return data
          .map<CompanyInfoMerchantTemplate>(
              (e) => CompanyInfoMerchantTemplate().fromJson(e))
          .toList() as M;
    }
    if (<CompanyInfoMerchantTemplates>[] is M) {
      return data
          .map<CompanyInfoMerchantTemplates>(
              (e) => CompanyInfoMerchantTemplates().fromJson(e))
          .toList() as M;
    }
    if (<GetProductListResponseData>[] is M) {
      return data
          .map<GetProductListResponseData>(
              (e) => GetProductListResponseData().fromJson(e))
          .toList() as M;
    }
    if (<GetProductListResponseDataList>[] is M) {
      return data
          .map<GetProductListResponseDataList>(
              (e) => GetProductListResponseDataList().fromJson(e))
          .toList() as M;
    }
    if (<GetProductListResponseDataListProduct>[] is M) {
      return data
          .map<GetProductListResponseDataListProduct>(
              (e) => GetProductListResponseDataListProduct().fromJson(e))
          .toList() as M;
    }
    if (<GetProductListResponseDataListMerchant>[] is M) {
      return data
          .map<GetProductListResponseDataListMerchant>(
              (e) => GetProductListResponseDataListMerchant().fromJson(e))
          .toList() as M;
    }
    if (<GetImAuthData>[] is M) {
      return data
          .map<GetImAuthData>((e) => GetImAuthData().fromJson(e))
          .toList() as M;
    }
    if (<MyCollectionResponseEntity>[] is M) {
      return data
          .map<MyCollectionResponseEntity>(
              (e) => MyCollectionResponseEntity().fromJson(e))
          .toList() as M;
    }
    if (<MyCollectionResponseList>[] is M) {
      return data
          .map<MyCollectionResponseList>(
              (e) => MyCollectionResponseList().fromJson(e))
          .toList() as M;
    }
    if (<MyCollectionResponseListInfo>[] is M) {
      return data
          .map<MyCollectionResponseListInfo>(
              (e) => MyCollectionResponseListInfo().fromJson(e))
          .toList() as M;
    }
    if (<MyCollectionResponseListInfoEventInfo>[] is M) {
      return data
          .map<MyCollectionResponseListInfoEventInfo>(
              (e) => MyCollectionResponseListInfoEventInfo().fromJson(e))
          .toList() as M;
    }
    if (<MyCollectionResponseListInfoEventInfoProduct>[] is M) {
      return data
          .map<MyCollectionResponseListInfoEventInfoProduct>(
              (e) => MyCollectionResponseListInfoEventInfoProduct().fromJson(e))
          .toList() as M;
    }
    if (<MyCollectionResponseListInfoEventInfoMerchant>[] is M) {
      return data
          .map<MyCollectionResponseListInfoEventInfoMerchant>((e) =>
              MyCollectionResponseListInfoEventInfoMerchant().fromJson(e))
          .toList() as M;
    }
    if (<GetAdvertListRequestEntity>[] is M) {
      return data
          .map<GetAdvertListRequestEntity>(
              (e) => GetAdvertListRequestEntity().fromJson(e))
          .toList() as M;
    }
    if (<WbGetClerkListResponseData>[] is M) {
      return data
          .map<WbGetClerkListResponseData>(
              (e) => WbGetClerkListResponseData().fromJson(e))
          .toList() as M;
    }
    if (<GetChatroomListRequestEntity>[] is M) {
      return data
          .map<GetChatroomListRequestEntity>(
              (e) => GetChatroomListRequestEntity().fromJson(e))
          .toList() as M;
    }
    if (<GetRsaResponseData>[] is M) {
      return data
          .map<GetRsaResponseData>((e) => GetRsaResponseData().fromJson(e))
          .toList() as M;
    }
    if (<CustomerClerkListModelEntity>[] is M) {
      return data
          .map<CustomerClerkListModelEntity>(
              (e) => CustomerClerkListModelEntity().fromJson(e))
          .toList() as M;
    }
    if (<CustomerClerkListModelList>[] is M) {
      return data
          .map<CustomerClerkListModelList>(
              (e) => CustomerClerkListModelList().fromJson(e))
          .toList() as M;
    }
    if (<GetRecommendMerchantListResponseData>[] is M) {
      return data
          .map<GetRecommendMerchantListResponseData>(
              (e) => GetRecommendMerchantListResponseData().fromJson(e))
          .toList() as M;
    }
    if (<GetMyCardResponseEntity>[] is M) {
      return data
          .map<GetMyCardResponseEntity>(
              (e) => GetMyCardResponseEntity().fromJson(e))
          .toList() as M;
    }
    if (<GetMyCardResponseData>[] is M) {
      return data
          .map<GetMyCardResponseData>(
              (e) => GetMyCardResponseData().fromJson(e))
          .toList() as M;
    }
    if (<GetMyCardResponseDataGroupList>[] is M) {
      return data
          .map<GetMyCardResponseDataGroupList>(
              (e) => GetMyCardResponseDataGroupList().fromJson(e))
          .toList() as M;
    }
    if (<OrderListResponseEntity>[] is M) {
      return data
          .map<OrderListResponseEntity>(
              (e) => OrderListResponseEntity().fromJson(e))
          .toList() as M;
    }
    if (<GetProductListRequestEntity>[] is M) {
      return data
          .map<GetProductListRequestEntity>(
              (e) => GetProductListRequestEntity().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsSpecListResponseData>[] is M) {
      return data
          .map<GetGoodsSpecListResponseData>(
              (e) => GetGoodsSpecListResponseData().fromJson(e))
          .toList() as M;
    }
    if (<GetGoodsSpecListResponseDataProductSpecs>[] is M) {
      return data
          .map<GetGoodsSpecListResponseDataProductSpecs>(
              (e) => GetGoodsSpecListResponseDataProductSpecs().fromJson(e))
          .toList() as M;
    }
    if (<CompanyGoods>[] is M) {
      return data.map<CompanyGoods>((e) => CompanyGoods().fromJson(e)).toList()
          as M;
    }
    if (<CompanyGoodsList>[] is M) {
      return data
          .map<CompanyGoodsList>((e) => CompanyGoodsList().fromJson(e))
          .toList() as M;
    }
    if (<CompanyGoodsListProduct>[] is M) {
      return data
          .map<CompanyGoodsListProduct>(
              (e) => CompanyGoodsListProduct().fromJson(e))
          .toList() as M;
    }
    if (<CompanyGoodsListMerchant>[] is M) {
      return data
          .map<CompanyGoodsListMerchant>(
              (e) => CompanyGoodsListMerchant().fromJson(e))
          .toList() as M;
    }
    if (<GetSelfImInfoData>[] is M) {
      return data
          .map<GetSelfImInfoData>((e) => GetSelfImInfoData().fromJson(e))
          .toList() as M;
    }
    if (<OrderInfoEntity>[] is M) {
      return data
          .map<OrderInfoEntity>((e) => OrderInfoEntity().fromJson(e))
          .toList() as M;
    }
    if (<OrderInfoStore>[] is M) {
      return data
          .map<OrderInfoStore>((e) => OrderInfoStore().fromJson(e))
          .toList() as M;
    }
    if (<OrderInfoOnshelfStore>[] is M) {
      return data
          .map<OrderInfoOnshelfStore>(
              (e) => OrderInfoOnshelfStore().fromJson(e))
          .toList() as M;
    }
    if (<OrderInfoUser>[] is M) {
      return data
          .map<OrderInfoUser>((e) => OrderInfoUser().fromJson(e))
          .toList() as M;
    }
    if (<OrderInfoVariables>[] is M) {
      return data
          .map<OrderInfoVariables>((e) => OrderInfoVariables().fromJson(e))
          .toList() as M;
    }
    if (<OrderInfoItems>[] is M) {
      return data
          .map<OrderInfoItems>((e) => OrderInfoItems().fromJson(e))
          .toList() as M;
    }
    if (<OrderInfoItemsCoupons>[] is M) {
      return data
          .map<OrderInfoItemsCoupons>(
              (e) => OrderInfoItemsCoupons().fromJson(e))
          .toList() as M;
    }
    if (<OrderInfoProduct>[] is M) {
      return data
          .map<OrderInfoProduct>((e) => OrderInfoProduct().fromJson(e))
          .toList() as M;
    }
    if (<OrderInfoProductStore>[] is M) {
      return data
          .map<OrderInfoProductStore>(
              (e) => OrderInfoProductStore().fromJson(e))
          .toList() as M;
    }
    if (<OrderInfoProductStoreMerchantCity>[] is M) {
      return data
          .map<OrderInfoProductStoreMerchantCity>(
              (e) => OrderInfoProductStoreMerchantCity().fromJson(e))
          .toList() as M;
    }
    if (<OrderInfoProductSkus>[] is M) {
      return data
          .map<OrderInfoProductSkus>((e) => OrderInfoProductSkus().fromJson(e))
          .toList() as M;
    }
    if (<OrderInfoProductFileJsonObj>[] is M) {
      return data
          .map<OrderInfoProductFileJsonObj>(
              (e) => OrderInfoProductFileJsonObj().fromJson(e))
          .toList() as M;
    }
    if (<GetClerkResponseEntity>[] is M) {
      return data
          .map<GetClerkResponseEntity>(
              (e) => GetClerkResponseEntity().fromJson(e))
          .toList() as M;
    }
    if (<GetClerkResponseData>[] is M) {
      return data
          .map<GetClerkResponseData>((e) => GetClerkResponseData().fromJson(e))
          .toList() as M;
    }
    if (<ClerkModel>[] is M) {
      return data.map<ClerkModel>((e) => ClerkModel().fromJson(e)).toList()
          as M;
    }

    throw Exception("not found");
  }

  static M fromJsonAsT<M>(json) {
    if (json is List) {
      return _getListChildType<M>(json);
    } else {
      return _fromJsonSingle<M>(json) as M;
    }
  }
}
