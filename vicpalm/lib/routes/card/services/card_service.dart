import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/my_card_api.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_live_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_style_all_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_colleague_card_item_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/get_clerk_tag_code_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/my_card_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:get/get_utils/src/extensions/dynamic_extensions.dart';

/// 数据层服务
mixin CardService {
  /// 获取我的名片信息
  ///
  /// * 参数
  ///
  /// * [merchantCode] 类型: [String], 必填, 商家编码
  ///
  /// * [showLoading] 类型: [String], 选填, 是否显示loading
  ///
  Future<MyCardInfoData?> getMyCardInfo({
    required String merchantCode,
    bool? showLoading,
  }) async {
    try {
      final _result = await ApiClient().getResult<MyCardInfoData>(
        path: MyCardApi.getMyCardInfoUrl,
        showLoading: showLoading ?? false,
        query: <String, dynamic>{
          "merchantCode": merchantCode,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMyCardInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取我的名片的行业列表
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<List<GetClerkTagCodeListResponseData>?> getClerkTagCodeList({
    required String userId,
    bool? loading,
  }) async {
    // try {
    //   final _result = await _myCardRepository.getClerkTagCodeList(
    //     userId: userId,
    //   );
    //
    //   if (_result.isDataValid) {
    //     return _result.data!;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getClerkTagCodeList',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    final _result =
        await HttpControl().get<List<GetClerkTagCodeListResponseData>>(
      MyCardApi.getClerkTagCodeList,
      data: {
        "userId": userId,
      },
      loading: loading,
    );

    if (_result != null) {
      return _result;
    }
    return null;
  }

  /// 获取名片直播列表
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  /// * [loading] 类型: [String], 选填, 是否显示loading
  ///
  /// * 结果
  ///
  Future<List<GetCardLiveResponseData>?> getCardLive({
    required String userId,
    bool? loading,
  }) async {
    // try {
    //   // Map<String, Object> data = <String, Object>{};
    //   // data["userId"] = userId;
    //   // final _list =
    //   //     await HttpControl.getInstance().get<List<GetCardLiveResponseData>>(
    //   //   "/remote/merchantClerkLive/getLiveMerchantList",
    //   //   data: data,
    //   // );
    //   //
    //   // return _list!;
    //
    //   final _result = await _myCardRepository.getCardLive(
    //     userId: userId,
    //   );
    //
    //   if (_result.isDataValid) {
    //     return _result.data!;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getCardLive',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    final _result = await HttpControl().get<List<GetCardLiveResponseData>>(
      MyCardApi.getCardLive,
      data: {
        "userId": userId,
      },
      loading: loading,
    );

    if (_result != null) {
      return _result;
    }

    return null;
  }

  /// 获取名片列表
  ///
  /// * 参数
  ///
  /// * [tagCode] 类型: [String], 选填, 行业
  /// * [orderBy] 类型: [String], 选填, 排序（time按时间排序，hot按热度排序，attention按常用频率排序）
  /// * [styleType] 类型: [String], 选填, 名片模板
  /// * [role] 类型: [String], 选填, 名片角色/职位
  /// * [skip] 类型: [String], 选填, 分页页码
  /// * [limit] 类型: [String], 选填, 查询条数
  /// * [keyword] 类型: [String], 选填, 查询关键字
  /// * [filter] 类型: [String], 选填, 过滤条件（旧版app兼容用，五一后删除,理论上跟tagCode的值一样，传tagCode，orderby这些不传）
  /// * [level] 类型: [String], 选填, 商家级别,merchant为基础，channel为品牌，ultimate为旗舰商家级别
  /// * [app] 类型: [String], 选填, 根据商家平台类型获取对应的数据，例如travel、education等不同的行业
  /// * [client] 类型: [String], 选填,
  /// * [mineMerchantCode] 类型: [String], 选填,
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<List<CardInfoResponseData>?> getMyCardList({
    String? tagCode,
    String? orderBy,
    String? styleType,
    String? role,
    String? skip = "1",
    String? limit = "10",
    String? keyword,
    String? filter,
    String? level,
    String? app,
    String? client,
    String? mineMerchantCode,
    bool? loading,
  }) async {
    // try {
    //   assert(tagCode != null);
    //   assert(orderBy != null);
    //   assert(role != null);
    //
    //   // Map<String, Object> data = {
    //   //   "_spp": "13687877147",
    //   //   "ssdid": "123",
    //   //   "tagCode": tagCode!,
    //   //   "orderBy": orderBy!,
    //   //   "styleType": "",
    //   //   "role": role!,
    //   //   "skip": skip,
    //   //   "limit": limit,
    //   //   "keyword": "",
    //   //   "filter": "",
    //   //   "level": "",
    //   // };
    //   // final _list =
    //   //     await HttpControl.getInstance().get<List<GetMyCardResponseData>>(
    //   //   "/remote/biz/user/merchant/clerk/mine/listByFilter",
    //   //   data: data,
    //   // );
    //   //
    //   // return _list!;
    //
    //   final _result = await _myCardRepository.getMyCardList(
    //     tagCode: tagCode!,
    //     orderBy: orderBy!,
    //     styleType: "",
    //     role: role!,
    //     skip: skip,
    //     limit: limit,
    //     keyword: "",
    //     filter: "",
    //     level: "",
    //   );
    //
    //   if (_result.isDataValid) {
    //     return _result.data!;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getMyCardsByFilter',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    final _result = await HttpControl().get<List<CardInfoResponseData>>(
      MyCardApi.getMyCardList,
      data: {
        "tagCode": tagCode,
        "orderBy": orderBy,
        "styleType": styleType,
        "role": role,
        "skip": skip,
        "limit": limit,
        "keyword": keyword,
        "filter": filter,
        "level": level,
        "app": app,
        "client": client,
        "mineMerchantCode": mineMerchantCode,
      },
      loading: loading,
    );

    if (_result != null) {
      return _result;
    }

    return null;
  }

  /// 获取其他名片详情
  ///
  /// * 参数
  ///
  /// * [id] 类型: [String], 必填, 名片id
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  ///
  Future<CardDetailsResponseEntity?> getOtherCardInfo({
    required String id,
    bool? loading,
  }) async {
    final CardDetailsResponseEntity _cardDetailsResponseEntity =
        CardDetailsResponseEntity();
    // try {
    //   // final _result = await _myCardRepository.getOtherCardInfo(
    //   //   id: id,
    //   // );
    //   //
    //   // if (_result.isDataValid) {
    //   //   return _result.data;
    //   // }
    //
    //   await Future.wait([
    //     _myCardRepository.getOtherCardInfo(id: id),
    //     _myCardRepository.getBrowseByClerkId(clerkId: id),
    //   ]).then((value) {
    //     final _cardDetails = value[0] as ApiClientResult<CardInfoResponseData>;
    //     final _browseRecord =
    //         value[1] as ApiClientResult<List<GetBrowseByClerkIdResponseData>>;
    //
    //     if (_cardDetails.isDataValid) {
    //       _cardDetailsResponseEntity.cardDetails = _cardDetails.data!;
    //     }
    //
    //     if (_browseRecord.isDataValid) {
    //       _cardDetailsResponseEntity.browseRecord = _browseRecord.data;
    //     }
    //   });
    //
    //   return _cardDetailsResponseEntity;
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getOtherCardInfo',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    await Future.wait([
      HttpControl().get<CardInfoResponseData>(
        MyCardApi.getOtherCardInfoUrl,
        data: {"id": id},
        loading: loading,
      ),
      HttpControl().get<List<GetBrowseByClerkIdResponseData>>(
        MyCardApi.getBrowseByClerkIdUrl,
        data: {"clerkId": id},
        loading: loading,
      ),
    ]).then((value) {
      final _cardDetails = value[0];
      final _browseRecord = value[1];

      if (_cardDetails != null) {
        _cardDetailsResponseEntity.cardDetails =
            _cardDetails as CardInfoResponseData;
      }

      if (_browseRecord != null) {
        _cardDetailsResponseEntity.browseRecord =
            _browseRecord as List<GetBrowseByClerkIdResponseData>;
      }
    });

    // HttpControl()
    //     .get<CardInfoResponseData>(
    //   MyCardApi.getOtherCardInfo,
    //   data: {"id": id},
    //   loading: loading,
    // )
    //     .then((_cardDetails) {
    //   if (_cardDetails != null) {
    //     _cardDetailsResponseEntity.cardDetails = _cardDetails;
    //
    //     if (_cardDetails.styleType == "video" ||
    //         _cardDetails.styleType == "placard") {
    //       HttpControl()
    //           .get<List<GetBrowseByClerkIdResponseData>>(
    //         MyCardApi.getBrowseByClerkId,
    //         data: {"clerkId": id},
    //         loading: loading,
    //       )
    //           .then((value) {
    //         if (value != null) {
    //           _cardDetailsResponseEntity.browseRecord = value;
    //         }
    //       });
    //     }
    //   }
    // });

    return _cardDetailsResponseEntity;
  }

  /// 获取其他名片详情
  ///
  /// * 参数
  ///
  /// * [id] 类型: [String], 必填, 名片id
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  ///
  Future<CardInfoResponseData?> getCardInfo({
    required String id,
    bool? loading,
  }) async {
    final _result = await HttpControl().get<CardInfoResponseData>(
      MyCardApi.getOtherCardInfoUrl,
      data: {"id": id},
      loading: loading,
    );

    if (_result != null) {
      return _result;
    }

    return null;
  }

  /// 获取前10个浏览用户
  ///
  /// * 参数
  ///
  /// * [id] 类型: [String], 必填, 名片id
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  ///
  Future<List<GetBrowseByClerkIdResponseData>?> getBrowseByClerkId({
    required String id,
    bool? loading,
  }) async {
    final _result =
        await HttpControl().get<List<GetBrowseByClerkIdResponseData>>(
      MyCardApi.getBrowseByClerkIdUrl,
      data: {"clerkId": id},
      loading: loading,
    );

    if (_result != null) {
      return _result;
    }

    return null;
  }

  /// 获取名片商城商品列表
  ///
  /// * 参数
  ///
  /// * [index] 类型: [int]. 选填, 第几页
  /// * [limit] 类型: [int]. 选填, 每页多少条
  /// * [storeCode] 类型: [String], 必填, 店铺编号
  /// * [productStoreCode] 类型: [String], 选填, 品牌厂商编号
  /// * [excludedProductTypeCodes] 类型: [String], 选填, 排除货源类型码
  /// * [statuses] 类型: [String], 选填, 状态
  /// * [categoryCode] 类型: [String], 选填, 分组编号
  /// * [hidden] 类型: [String], 选填, 隐藏标识
  /// * [sortOrder] 类型: [String], 选填, 顺序(desc:降序; asc:升序)
  /// * [sortType] 类型: [String], 选填, 排序(id:id排序; time:时间; customize:商家后台自定义排序
  /// * [keyword] 类型: [String], 选填, 关键字过滤
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  ///
  /// * 结果
  ///
  /// * [GetCardMallGoodsListResponseData]
  Future<GetCardMallGoodsListResponseData?> getCardMallGoodsList({
    int? index,
    int limit = 20,
    required String storeCode,
    String? productStoreCode,
    String? excludedProductTypeCodes,
    String? statuses,
    String? categoryCode,
    String? hidden,
    String? sortOrder = "asc",
    String? sortType = "customize",
    String? keyword,
    bool? loading,
  }) async {
    // try {
    //   final _result = await _myCardRepository.getFasteventInrewardPage(
    //     page: page,
    //     storeCode: storeCode,
    //     // productStoreCode: productStoreCode!,
    //     // excludedProductTypeCodes: excludedProductTypeCodes!,
    //     // statuses: statuses!,
    //     // categoryCode: categoryCode!,
    //     // hidden: hidden!,
    //     // sortOrder: sortOrder!,
    //     // sortType: sortType!,
    //   );
    //
    //   if (_result.isDataValid) {
    //     return _result.data;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getCardMallGoodsList',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    final _result = await HttpControl().get<GetCardMallGoodsListResponseData>(
      MyCardApi.getFasteventInrewardPage,
      data: {
        "index": index,
        "limit": limit,
        "storeCode": storeCode,
        "productStoreCode": productStoreCode,
        "excludedProductTypeCodes": excludedProductTypeCodes,
        "statuses": statuses,
        "categoryCode": categoryCode,
        "hidden": hidden,
        "sortOrder": sortOrder,
        "sortType": sortType,
        "keyword": keyword,
      },
      loading: loading,
    );

    if (_result != null) {
      return _result;
    }

    return null;
  }

  /// 获取所有名片模板
  ///
  /// * 参数
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<List<GetStyleAllResponseData>?> getStyleAll({
    bool? loading,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<List<GetStyleAllResponseData>>(
        path: MyCardApi.getStyleAll,
        showLoading: loading ?? false,
        showErrorToast: true,
      );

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

    // final _result = await HttpControl().get<List<GetStyleAllResponseData>>(
    //   MyCardApi.getStyleAll,
    //   loading: loading,
    // );
    //
    // if (_result != null) {
    //   return _result;
    // }

    return null;
  }

  /// 编辑名片信息
  ///
  /// * 参数
  ///
  /// * [merchantCode] 类型: [String], 必填, 商家编码
  /// * [name] 类型: [String], 必填, 姓名
  /// * [phone] 类型: [String], 选填, 电话
  /// * [email] 类型: [String], 选填, 邮箱
  /// * [addr] 类型: [String], 选填, 地址
  /// * [sex] 类型: [String], 选填, 性别
  /// * [headimg] 类型: [String], 选填, 头像
  /// * [position] 类型: [String], 选填, 职位
  /// * [qq] 类型: [String], 选填, QQ
  /// * [wx] 类型: [String], 选填, 微信
  /// * [userId] 类型: [String], 选填, 测试用userId
  /// * [videoUrl] 类型: [String], 选填, 视频地址url
  /// * [voiceUrl] 类型: [String], 选填, 音频url
  /// * [albumUrl] 类型: [String], 选填, 相册url
  /// * [signature] 类型: [String], 选填, 个性签名
  /// * [styleId] 类型: [String], 选填, 模板id
  /// * [styleType] 类型: [String], 选填, 模板值
  /// * [pendantUrl] 类型: [String], 选填, 挂件url
  /// * [bgskinUrl] 类型: [String], 选填, 主题大背景url
  /// * [clerkskinUrl] 类型: [String], 选填, 名片背景
  /// * [boxUrl] 类型: [String], 选填, 主题框url
  /// * [imgUrl] 类型: [String], 选填, 主题图片url
  /// * [bgmUrl] 类型: [String], 选填, 主题背景音乐url
  /// * [videoDesc] 类型: [String], 选填, 视频描述
  /// * [useStyle] 类型: [String], 选填, 是否使用模板，专门针对元旦节
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  ///
  /// * 结果
  ///
  /// * 后台返回信息: {"result":true,"resultCode":"biz.user.merchant.clerk.info.post.success","message":"编辑职员信息成功!","data":"51644"}
  /// * [String]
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
    String? voiceLength,
    String? albumUrl,
    String? signature,
    String? blessing,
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
    bool? loading,
  }) async {
    // try {
    //   final _result = await _myCardRepository.editMyCardInfo(
    //     merchantCode: merchantCode,
    //     name: name,
    //     phone: phone,
    //     email: email,
    //     addr: addr,
    //     sex: sex,
    //     headimg: headimg,
    //     position: position,
    //     qq: qq,
    //     wx: wx,
    //     userId: userId,
    //     videoUrl: videoUrl,
    //     voiceUrl: voiceUrl,
    //     albumUrl: albumUrl,
    //     signature: signature,
    //     styleId: styleId,
    //     styleType: styleType,
    //     pendantUrl: pendantUrl,
    //     bgskinUrl: bgskinUrl,
    //     clerkskinUrl: clerkskinUrl,
    //     boxUrl: boxUrl,
    //     imgUrl: imgUrl,
    //     bgmUrl: bgmUrl,
    //     videoDesc: videoDesc,
    //     useStyle: useStyle,
    //   );
    //
    //   if (_result.isDataValid) {
    //     return _result.data.toString();
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'editMyCardInfo',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    final _result = await HttpControl().post<ResultInfo>(
      MyCardApi.editMyCardInfo,
      data: {
        "merchantCode": merchantCode,
        "name": name,
        "phone": phone,
        "email": email,
        "addr": addr,
        "sex": sex,
        "headimg": headimg,
        "position": position,
        "qq": qq,
        "wx": wx,
        "userId": userId,
        "videoUrl": videoUrl,
        "voiceUrl": voiceUrl,
        "voiceLength": voiceLength,
        "albumUrl": albumUrl,
        "signature": signature,
        "blessing": blessing,
        "styleId": styleId,
        "styleType": styleType,
        "pendantUrl": pendantUrl,
        "bgskinUrl": bgskinUrl,
        "clerkskinUrl": clerkskinUrl,
        "boxUrl": boxUrl,
        "imgUrl": imgUrl,
        "bgmUrl": bgmUrl,
        "videoDesc": videoDesc,
        "useStyle": useStyle,
      },
      loading: loading,
    );

    if (_result?.result != null && _result!.result! && _result.data != null) {
      return _result.data.toString();
    }

    return null;
  }

  /// 删除名片
  ///
  /// * 参数
  ///
  /// * [id] 类型: String, 必填, 名片id
  /// * [merchantCode] 类型: String, 必填, 商家code
  /// * [userId] 类型: String, 选填, 测试用userId
  ///
  /// * [showLoading] 类型: bool, 选填, 是否显示loading
  Future<bool> delClerk({
    required String id,
    required String merchantCode,
    String? userId,
    bool? showLoading,
  }) async {
    // try {
    //   final _result = await _myCardRepository.delClerk(
    //     id: id,
    //     merchantCode: merchantCode,
    //     userId: userId,
    //   );
    //
    //   if (_result.result) {
    //     return true;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'delClerk',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    try {
      final _result = await ApiClient().postResult<bool>(
        path: MyCardApi.delClerkUrl,
        showLoading: showLoading ?? false,
        query: <String, dynamic>{
          "id": id,
          "merchantCode": merchantCode,
          "userId": userId,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'delClerk',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return false;

    // final _result = await HttpControl().get<ResultInfo>(
    //   MyCardApi.delClerkUrl,
    //   data: {
    //     "id": id,
    //     "merchantCode": merchantCode,
    //     "userId": userId,
    //   },
    //   loading: showLoading,
    // );
    //
    // if (_result?.result != null && _result!.result!) {
    //   return true;
    //
    // return false;
  }

  /// 旗下精英/企业同事
  ///
  /// 参数：
  /// * [ skip] 类型: [int], 录播标题
  /// * [ limit] 类型: [int], 录播图片
  /// * [filter] 类型: [String], 录播ID
  /// * [merchantCode] 类型: [String], 录播ID
  ///
  Future<ApiClientResult<List<BusinessColleagueCardItemData>>>
      getMerchantClerkLists({
    required int skip,
    required int limit,
    required String merchantCode,
    String? filter,
  }) async {
    try {
      return ApiClient().getResult<List<BusinessColleagueCardItemData>>(
        path: MyCardApi.getMerchantClerkList,
        query: <String, dynamic>{
          'skip': skip,
          'limit': limit,
          'merchantCode': merchantCode,
          'filter': filter,
        },
      );
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'getMerchantClerkList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return const ApiClientResult<List<BusinessColleagueCardItemData>>();
  }
}
