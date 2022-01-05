import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_sort_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_square_repository_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_type_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_goods_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_partner_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/merchant_chart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/merchant_map_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/services/company_service.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/merchant_poster_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/merchant_poster_template_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/tag_response.dart';

/// 控制器
class CompanyController extends GetxController with CompanyService {
  /// 初始化
  CompanyController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    // _goodsClassList.add("全部商品");
    // _goodsClassList.add("防城港特产");
    // _goodsClassList.add("海鲜");
    //
    // _typeList.add("全部");
    // _typeList.add("慈善");
    // _typeList.add("风采");
    // _typeList.add("产品介绍");
    // _typeList.add("美食制作");
    // clearCachedCompanyInfo();
    getCacheCompanyInfoMap();
  }

  /// tab索引
  final _currentIndex = 0.obs;

  /// tabIndex
  int get currentIndex => _currentIndex.value;

  set currentIndex(int value) {
    _currentIndex(value);
  }

  /// 活动商品的分类
  final _goodsClassList = <String>[].obs;

  /// 活动商品分类索引
  final _classIndex = 0.obs;

  /// 活动商品的分类
  List<String> get goodsClassList => _goodsClassList;

  /// 活动商品的分类
  set goodsClassList(List<String> value) {
    _goodsClassList(value);
  }

  /// 活动商品分类索引
  int get classIndex => _classIndex.value;

  /// 活动商品分类索引
  set classIndex(int value) {
    _classIndex(value);
  }

  /// 动态分类
  final _typeList = <String>[].obs;

  /// 动态分类索引
  final _typeIndex = 0.obs;

  /// 动态分类
  List<String> get typeList => _typeList;

  /// 动态分类
  set typeList(List<String> value) {
    _typeList(value);
  }

  /// 动态分类索引
  int get typeIndex => _typeIndex.value;

  /// 动态分类索引
  set typeIndex(int value) {
    _typeIndex(value);
  }

  /// 是否展示企业信息
  final _showDetails = false.obs;

  /// 是否展示企业信息
  bool get showDetails => _showDetails.value;

  /// 是否展示企业信息
  set showDetails(bool value) {
    _showDetails(value);
  }

  /// 获取企业信息
  Future<CompanyInfo> getCompanyInfo(String merchantCode,
      {Rx<CompanyInfo>? info}) async {
    /// 记录访问
    merchantHot(merchantCode);

    if (companyMap.containsKey(merchantCode)) {
      if (info != null) {
        info(companyMap[merchantCode]!);
      }

      getCompanyInfoFromRemote(merchantCode).then((value) {
        if (info != null) {
          info(value);
        }
      });

      return companyMap[merchantCode]!;
    } else {
      final temp = await getCompanyInfoFromRemote(merchantCode);
      if (info != null) {
        info(temp);
      }
      return temp;
    }
  }

  /// 获取企业详情
  Future<void> getMerchant(
      {required String merchantCode, Rx<CompanyInfo>? info}) async {
    merchantHot(merchantCode);

    if (companyMap.containsKey(merchantCode)) {
      if (info != null) {
        info(companyMap[merchantCode]);
      }
    }

    final temp = await getMerchantInfo(code: merchantCode);
    if (info != null) {
      info(temp);
    }
  }

  /// 获取企业是否有签到
  Future<bool> checkSignInStatus({required String merchantCode}) async {
    return await signInCheckStatus(merchantCode: merchantCode);
  }

  /// 签到
  Future<bool> merchantSignIn({required String merchantCode}) async {
    final result = await signIn(merchantCode: merchantCode);
    if (result == null) {
      return false;
    } else {
      return result.result;
    }
  }

  /// 获取旗下精英数
  Future<int> getMerchantElitesCount({required String merchantCode}) async {
    return await getElitesCount(merchantCode: merchantCode) ?? 0;
  }

  /// 获取企业是否有会员系统(显示签到)
  Future<bool> getMerchantServiceIsVip({required String merchantCode}) async {
    final list = await getServiceList(merchantCode: merchantCode);

    for (final temp in list) {
      if (temp.serviceCode == "merchant.vip.system") {
        return true;
      }
    }

    return false;
  }

  /// 收藏企业
  Future<bool> collectionMerchant(
      {required String merchantCode, required bool collection}) async {
    if (collection) {
      return await Get.find<UserCollectionController>()
          .addCollection(merchantCode, CollectionType.company);
    } else {
      return await Get.find<UserCollectionController>()
          .cancelCollection(merchantCode, CollectionType.company);
    }
  }

  /// 收藏动态
  Future<bool> collectionNews(
      {required String newId, required bool collection}) async {
    if (collection) {
      return await Get.find<UserCollectionController>()
          .addCollection(newId, CollectionType.news);
    } else {
      return await Get.find<UserCollectionController>()
          .cancelCollection(newId, CollectionType.news);
    }
  }

  /// 获取地图周边信息
  Future<List<AmapPoisPois>> getEstateMapAround({
    required double lat,
    required double lng,
    required String key,
    String? city,
    String? type,
    int? limit,
    int? page,
    int? radius,
    String? region,
  }) async {
    return await getEstateMapAroundService(
        lat: lat, lng: lng, key: key, limit: limit, page: page, type: type);
  }

  Future<List<AmapPoisPois>> getProjectMapAround({
    double? lat,
    double? lng,
    String? city,
    required String key,
    String? type,
    int? limit,
    int? page,
    int? radius,
    String? region,
  }) async {
    return await getProjectMapAroundService(
        lat: lat,
        lng: lng,
        key: key,
        limit: limit,
        page: page,
        type: type,
        city: city,
        region: region,
        radius: radius);
  }

  /// 逆地理位置数据获取
  Future<Map<String, dynamic>> getGeocodeData(
      {required double lat, required double lng}) async {
    return getGeocodeDataService(lat: lat, lng: lng);
  }

  /// 获取企业资讯
  Future<CompanyNews> getCompanyNewsList(
      {required String merchantCode, required int page, String? type}) async {
    return await getCompanyNews(
        merchantCode: merchantCode, page: page, type: type);
  }

  /// 获取企业商品
  Future<CompanyGoods> getMerchantGoodsList(
      {required String merchantCode,
      required int page,
      String? role,
      String? typeCode}) async {
    return await getCompanyGoods(merchantCode, role, page, typeCode: typeCode);
  }

  /// 获取动态详情
  Future<CompanyNewsList> getNewsInfoById({required String id}) async {
    return await getNewsInfo(id: id);
  }

  /// 获取企业合伙人动态
  Future<CompanyPartnerNewsEntity> getMerchantPartnerNews({
    required String merchantCode,
    required int page,
    int? limit,
  }) async {
    return await getMerchantPartnerNewsService(
        merchantCode: merchantCode, page: page);
  }

  /// 根据支付Code获取 企业信息
  Future<MerchantInfoMerchant> getMerchantByPayCode(
      {required String payCode}) async {
    return await getMerchantByPayCodeService(payCode: payCode);
  }

  ///  企业展示分类
  Future<List<TagResponse>> getType({required String code}) async {
    //  分类列表   需要手动添加all {type:'', typeName:'全部', id:null}
    final temp = await getNewTypeList(code: code);
    temp.insert(
        0,
        TagResponse()
          ..type = ''
          ..typeName = '全部'
          ..id = null);
    return temp;
  }

  ///  企业展示列表
  Future<List<CompanyNewsList>> getMerchantNewsData({
    required String code,
    String? type,
    required int page,
  }) async {
    //  分类列表   需要手动添加all {type:'', typeName:'全部', id:null}
    return await getNewList(
      code: code,
      type: type ?? "",
      index: page,
    );
  }

  /// 获取企业货源分类列表
  Future<CompanyGoodsType> getMerchantSourceTypeList(
      {required String merchantCode}) async {
    return await getMerchantSourceTypeListService(merchantCode: merchantCode);
  }

  /// 获取企业货源列表
  Future<GoodsSourceSquareData> getMerchantSourceList(
      {required String merchantCode,
      required int pageIndex,
      String? categoryCode}) async {
    return await getMerchantSourceListService(
        merchantCode: merchantCode,
        pageIndex: pageIndex,
        categoryCode: categoryCode);
  }

  /// 获取企业智控地图数据
  Future<MerchantMapInfo> getMerchantMapData(
      {required String merchantCode, int? page, int? limit}) async {
    return getMerchantMapDataService(
        merchantCode: merchantCode, page: page, limit: limit);
  }

  /// 这个接口很多地方都有用到，但是！这里只用于获取企业的主店经纬度
  Future<List<BusinessSortResponseEntity>> getMerchantMainStore(
      {required String merchantCode}) async {
    return getMerchantMainStoreService(merchantCode: merchantCode);
  }

  /// 获取企业经营范围图表数据
  Future<MerchantChartEntity> getMerchantChartData(
      {required String merchantCode}) async {
    return getMerchantChartDataService(merchantCode: merchantCode);
  }

  /// 企业海报模板
  Future<List<MerchantPosterTemplateEntity>> getMerchantPostTemplate() async {
    return await getMerchantPostTemplateService();
  }

  /// 企业海报
  Future<MerchantPosterEntity> getMerchantPoster({
    required String templateCode,
    String? merchantCode,
    List<String>? eventCodes,
    String? clerkId,
    String? showName,
    String? showPhone,
    String? onlyGoods,
  }) async {
    return getMerchantPosterService(
      templateCode: templateCode,
      merchantCode: merchantCode,
      eventCodes: eventCodes,
      clerkId: clerkId,
      showName: showName,
      showPhone: showPhone,
      onlyGoods: onlyGoods,
    );
  }

  /// 获取企业海报商品列表
  Future<GetProductListResponseData> getMerchantShareGoods(
      {required String storeCode, int? index, int? limit}) async {
    return await getMerchantShareGoodsService(
        storeCode: storeCode, index: index, limit: limit);
  }

  /// 获取名片商城海报商品列表
  Future<GetCardMallGoodsListResponseData> getCardShopShareGoods(
      {required String storeCode, int? index, int? limit}) async {
    return await getCardShopShareGoodsService(
        storeCode: storeCode, index: index, limit: limit);
  }

  /// 商家动态在名片显示
  Future<bool> merchantNewsShow({required String newsId}) async {
    return await merchantNewsShowService(newsId: newsId);
  }

  /// 商家动态取消在名片显示
  Future<bool> merchantNewsCancel({required String newsId}) async {
    return await merchantNewsCancelService(newsId: newsId);
  }
}
