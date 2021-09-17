import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_live_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_style_all_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/repositories/my_card_repository.dart';

/// 数据层服务
mixin CardService {
  final _myCardRepository = MyCardRepository();

  /// 获取名片直播列表
  Future<List<GetCardLiveResponseData>> getCardLive({
    required String userId,
  }) async {
    try {
      // Map<String, Object> data = <String, Object>{};
      // data["userId"] = userId;
      // final _list =
      //     await HttpControl.getInstance().get<List<GetCardLiveResponseData>>(
      //   "/remote/merchantClerkLive/getLiveMerchantList",
      //   data: data,
      // );
      //
      // return _list!;

      final _result = await _myCardRepository.getCardLive(
        userId: userId,
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCardLive',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return [];
  }

  /// 获取名片列表
  Future<List<CardInfoResponseData>> getMyCardsByFilter({
    String? tagCode,
    String? orderBy,
    String? styleType,
    String? role,
    String skip = "1",
    String limit = "10",
    String? keyword,
    String? filter,
    String? level,
  }) async {
    try {
      assert(tagCode != null);
      assert(orderBy != null);
      assert(role != null);

      // Map<String, Object> data = {
      //   "_spp": "13687877147",
      //   "ssdid": "123",
      //   "tagCode": tagCode!,
      //   "orderBy": orderBy!,
      //   "styleType": "",
      //   "role": role!,
      //   "skip": skip,
      //   "limit": limit,
      //   "keyword": "",
      //   "filter": "",
      //   "level": "",
      // };
      // final _list =
      //     await HttpControl.getInstance().get<List<GetMyCardResponseData>>(
      //   "/remote/biz/user/merchant/clerk/mine/listByFilter",
      //   data: data,
      // );
      //
      // return _list!;

      final _result = await _myCardRepository.getMyCardList(
        tagCode: tagCode!,
        orderBy: orderBy!,
        styleType: "",
        role: role!,
        skip: skip,
        limit: limit,
        keyword: "",
        filter: "",
        level: "",
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMyCardsByFilter',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return [];
  }

  /// 获取其他名片详情
  Future<CardDetailsResponseEntity?> getOtherCardInfo({
    required String id,
  }) async {
    final CardDetailsResponseEntity _cardDetailsResponseEntity =
        CardDetailsResponseEntity();
    try {
      // final _result = await _myCardRepository.getOtherCardInfo(
      //   id: id,
      // );
      //
      // if (_result.isDataValid) {
      //   return _result.data;
      // }

      await Future.wait([
        _myCardRepository.getOtherCardInfo(id: id),
        _myCardRepository.getBrowseByClerkId(clerkId: id),
      ]).then((value) {
        final _cardDetails = value[0] as ApiClientResult<CardInfoResponseData>;
        final _browseRecord =
            value[1] as ApiClientResult<List<GetBrowseByClerkIdResponseData>>;

        if (_cardDetails.isDataValid) {
          _cardDetailsResponseEntity.cardDetails = _cardDetails.data!;
        }

        if (_browseRecord.isDataValid) {
          _cardDetailsResponseEntity.browseRecord = _browseRecord.data;
        }
      });

      return _cardDetailsResponseEntity;
    } catch (error, stackTrace) {
      Logger().debug(
        'getOtherCardInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取名片商城商品列表
  Future<GetCardMallGoodsListResponseData?> getCardMallGoodsList({
    required String page,
    required String storeCode,
    String? productStoreCode = "",
    String? excludedProductTypeCodes = "",
    String? statuses = "",
    String? categoryCode = "",
    String? hidden = "",
    String? sortOrder = "",
    String? sortType = "",
  }) async {
    try {
      final _result = await _myCardRepository.getFasteventInrewardPage(
        page: page,
        storeCode: storeCode,
        // productStoreCode: productStoreCode!,
        // excludedProductTypeCodes: excludedProductTypeCodes!,
        // statuses: statuses!,
        // categoryCode: categoryCode!,
        // hidden: hidden!,
        // sortOrder: sortOrder!,
        // sortType: sortType!,
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCardMallGoodsList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  ///
  Future<List<GetStyleAllResponseData>?> getStyleAll() async {
    try {
      final _result = await _myCardRepository.getStyleAll();

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getStyleAll',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 编辑名片信息
  Future<String?> editMyCardInfo({
    required String merchantCode,
    required String name,
    String? phone,
    String? email,
    String? addr,
    String? sex,
    String? headimg,
    String? position,
    String? qq,
    String? wx,
    String? userId,
    String? videoUrl,
    String? voiceUrl,
    String? albumUrl,
    String? signature,
    String? styleId,
    String? styleType,
    String? pendantUrl,
    String? bgskinUrl,
    String? clerkskinUrl,
    String? boxUrl,
    String? imgUrl,
    String? bgmUrl,
    String? videoDesc,
    String? useStyle,
  }) async {
    try {
      final _result = await _myCardRepository.editMyCardInfo(
        merchantCode: merchantCode,
        name: name,
        phone: phone,
        email: email,
        addr: addr,
        sex: sex,
        headimg: headimg,
        position: position,
        qq: qq,
        wx: wx,
        userId: userId,
        videoUrl: videoUrl,
        voiceUrl: voiceUrl,
        albumUrl: albumUrl,
        signature: signature,
        styleId: styleId,
        styleType: styleType,
        pendantUrl: pendantUrl,
        bgskinUrl: bgskinUrl,
        clerkskinUrl: clerkskinUrl,
        boxUrl: boxUrl,
        imgUrl: imgUrl,
        bgmUrl: bgmUrl,
        videoDesc: videoDesc,
        useStyle: useStyle,
      );

      if (_result.isDataValid) {
        return _result.data.toString();
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'editMyCardInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }
}
