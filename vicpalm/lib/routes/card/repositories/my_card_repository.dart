import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/add_card_signature_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/del_card_signature_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_live_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_signature_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_elite_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_style_all_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_user_share_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/get_clerk_tag_code_list_response_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';

part 'my_card_repository.g.dart';

///请求
class MyCardRepository extends _MyCardApis {
  ///构造
  MyCardRepository() : super(ApiClient());
}

///购物车相关接口
@RestApi()
abstract class MyCardApis {
  ///构造
  factory MyCardApis(Dio dio) = _MyCardApis;

  /// 获取我的名片列表
  @GET("/remote/biz/user/merchant/clerk/mine/listByFilter")
  Future<ApiClientResult<List<CardInfoResponseData>>> getMyCardList({
    /// 行业
    @Query("tagCode") String? tagCode,

    /// 排序（time按时间排序，hot按热度排序，attention按常用频率排序）
    @Query("orderBy") String? orderBy,

    /// 名片模板
    @Query("styleType") String? styleType,

    /// 名片角色/职位
    @Query("role") String? role,

    /// 分页页码
    @Query("skip") String? skip,

    /// 查询条数
    @Query("limit") String? limit,

    /// 查询关键字
    @Query("keyword") String? keyword,

    /// 过滤条件（旧版app兼容用，五一后删除,理论上跟tagCode的值一样，传tagCode，orderby这些不传）
    @Query("filter") String? filter,

    /// 商家级别,merchant为基础，channel为品牌，ultimate为旗舰商家级别
    @Query("level") String? level,

    /// 根据商家平台类型获取对应的数据，例如travel、education等不同的行业
    @Query("app") String? app,
  });

  ///  名片直播列表
  @GET("/remote/merchantClerkLive/getLiveMerchantList")
  Future<ApiClientResult<List<GetCardLiveResponseData>>> getCardLive({
    /// 用户id
    @Query("userId") required String userId,
  });

  /// 获取自己名片中的旗下精英
  @GET("/remote/biz/user/merchant/clerk/user/count")
  Future<ApiClientResult<GetMyCardEliteResponseEntity>> getMyCardElite({
    /// 登录拿到的merchantCode
    @Query("merchantCode") required String merchantCode,
  });

  /// 自己的名片详情 商家code: 664726862303105221
  @GET("/remote/biz/user/merchant/clerk/mine/info")
  Future<ApiClientResult<GetMyCardInfoResponseData>> getMyCardInfo({
    /// 登录拿到的merchantCode
    @Query("merchantCode") required String merchantCode,
  });

  /// 编辑我的名片信息
  /// 后台返回信息: {"result":true,"resultCode":"biz.user.merchant.clerk.info.post.success","message":"编辑职员信息成功!","data":"51644"}
  @POST("/remote/biz/user/merchant/clerk/mine/info")
  Future<ApiClientResult> editMyCardInfo({
    /// 商家编码
    @Query("merchantCode") required String merchantCode,

    /// 姓名
    @Query("name") required String name,

    /// 电话
    @Query("phone") String? phone,

    /// 邮箱
    @Query("email") String? email,

    /// 地址
    @Query("addr") String? addr,

    /// 性别
    @Query("sex") String? sex,

    /// 头像
    @Query("headimg") String? headimg,

    /// 职位
    @Query("position") String? position,

    /// 微信
    @Query("qq") String? qq,

    /// 微信
    @Query("wx") String? wx,

    /// 测试用userId
    @Query("userId") String? userId,

    /// 视频地址url
    @Query("videoUrl") String? videoUrl,

    /// 音频url
    @Query("voiceUrl") String? voiceUrl,

    /// 相册url
    @Query("albumUrl") String? albumUrl,

    /// 个性签名
    @Query("signature") String? signature,

    /// 模板id
    @Query("styleId") String? styleId,

    /// 模板值
    @Query("styleType") String? styleType,

    /// 挂件url
    @Query("pendantUrl") String? pendantUrl,

    /// 主题大背景url
    @Query("bgskinUrl") String? bgskinUrl,

    /// 名片背景url
    @Query("clerkskinUrl") String? clerkskinUrl,

    /// 主题框url
    @Query("boxUrl") String? boxUrl,

    /// 主题图片url
    @Query("imgUrl") String? imgUrl,

    /// 主题背景音乐url
    @Query("bgmUrl") String? bgmUrl,

    /// 视频描述
    @Query("videoDesc") String? videoDesc,

    /// 是否使用模板，专门针对元旦节
    @Query("useStyle") String? useStyle,
  });

  /// 其他名片详情 664726862303105221
  @GET("/remote/biz/user/merchant/clerk/info")
  Future<ApiClientResult<CardInfoResponseData>> getOtherCardInfo({
    /// 名片id
    @Query("id") required String id,
  });

  /// 获取名片签名列表
  @GET("/remote/biz/user/clerk/template/list/mine")
  Future<ApiClientResult<GetCardSignatureListResponseData>>
      getCardSignatureList();

  /// 名片签名删除
  @POST("/remote/biz/user/clerk/template/del")
  Future<ApiClientResult<DelCardSignatureResponseEntity>> delCardSignature({
    /// 模板id
    @Query("id") required String id,
  });

  /// 名片签名新增
  @POST("/remote/biz/user/clerk/template/add")
  Future<ApiClientResult<AddCardSignatureResponseEntity>> addCardSignature({
    /// 名片ID
    @Query("clerkId") required String clerkId,

    /// 分享内容
    @Query("content") required String content,

    /// 标题
    @Query("title") required String title,

    /// 路径
    @Query("url") required String url,
  });

  /// 获取前10个浏览用户
  @GET("/remote/biz/clerkbrowsingrel/getRecordsByClerkId")
  Future<ApiClientResult<List<GetBrowseByClerkIdResponseData>>>
      getBrowseByClerkId({
    /// 名片ID
    @Query("clerkId") required String clerkId,
  });

  /// 获取用户分享信息
  @GET("/remote/biz/usershare/get")
  Future<ApiClientResult<GetUserShareResponseData>> getUserShare({
    /// 分享ID
    @Query("id") required String id,
  });

  /// 名片商城
  @GET("/order/fastevent/inrewardPage")
  Future<ApiClientResult<GetCardMallGoodsListResponseData>>
      getFasteventInrewardPage({
    /// 页码
    @Query("page") required String page,

    /// 店铺编号
    @Query("storeCode") required String storeCode,

    /// 品牌厂商编号
    @Query("productStoreCode") String? productStoreCode,

    /// 排除货源类型码
    @Query("excludedProductTypeCodes") String? excludedProductTypeCodes,

    /// 状态
    @Query("statuses") String? statuses,

    /// 分组编号
    @Query("categoryCode") String? categoryCode,

    /// 隐藏标识
    @Query("hidden") String? hidden,

    /// 顺序(desc:降序; asc:升序)
    @Query("sortOrder") String? sortOrder,

    /// 排序(id:id排序; time:时间; customize:商家后台自定义排序;
    @Query("sortType") String? sortType,

    /// 关键字过滤
    @Query("keyword") String? keyword,
  });

  /// 获取所有名片模板 13687877147
  @GET("/remote/biz/clerk/style/getStyleAll")
  Future<ApiClientResult<List<GetStyleAllResponseData>>> getStyleAll();

  /// 获取我的名片的行业列表 13687877147
  @GET("/remote/biz/user/merchant/clerk/getClerkTagCodeList")
  Future<ApiClientResult<List<GetClerkTagCodeListResponseData>>>
      getClerkTagCodeList({
    /// 用户id
    @Query("userId") required String userId,
  });

  /// 删除名片 13687877147
  @POST("/remote/biz/user/merchant/clerk/del")
  Future<ApiClientResult> delClerk({
    /// 名片id
    @Query("id") required String id,

    /// 商家code
    @Query("merchantCode") required String merchantCode,

    /// 测试用userId
    @Query("userId") String? userId,
  });
}
