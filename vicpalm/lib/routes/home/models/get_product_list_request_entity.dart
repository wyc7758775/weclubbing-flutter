import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 首页商品列表接口请求参数
// /order/fastevent/homePage
// 参数
// pageIndex：页码
// pageLimit：分页条数
// productTypeCode：service（到店），logistics（物流）
// addressType：（productTypeCode为logistics时传user，否则不传）
// sortType：weight（productTypeCode为service时传distance）
// sortOrder：desc（productTypeCode为service时传asc）
// tagCodes：JSON.stringify(["merchant"])
// lng：定位经纬度
// lat：定位经纬度
// typeCodes：（更新苹果市场时为了应付审核传）JSON.stringify(["original"])，JSON.stringify(["original", "universalRebate"])
// excludedProductTypeCodes：（更新苹果市场时为了应付审核传）JSON.stringify(['virtual'])，否则不传
// hidden：（更新苹果市场时为了应付审核传）1，否则传0
// locationCityId：定位城市id
class GetProductListRequestEntity
    with JsonConvert<GetProductListRequestEntity> {
  /// 构造
  GetProductListRequestEntity({
    // 是否审核中
    bool isReview = false,
    this.pageIndex = 1,
    this.pageLimit = 10,
    this.productTypeCode = 'service',
    String addressType = 'merchant',
    String sortType = 'weight',
    String sortOrder = 'desc',
    this.tagCodes = '["merchant"]',
    this.lng,
    this.lat,
    String typeCodes = '["original","universalRebate"]',
    String? excludedProductTypeCodes,
    int hidden = 0,
    this.locationCityId,
  })  : addressType = productTypeCode == 'logistics' ? 'user' : addressType,
        sortType = productTypeCode == 'service' ? 'distance' : sortType,
        sortOrder = productTypeCode == 'service' ? 'asc' : sortOrder,
        typeCodes = isReview ? '["original"]' : typeCodes,
        excludedProductTypeCodes =
            isReview ? '["virtual"]' : excludedProductTypeCodes,
        hidden = isReview ? 1 : hidden;

  /// 分页
  int pageIndex;

  /// 分页
  int pageLimit;

  /// 商品类型：service（到店），logistics（物流）
  String productTypeCode;

  ///
  String addressType;

  ///
  String sortType;

  ///
  String sortOrder;

  ///
  String tagCodes;

  /// 定位
  double? lng;

  /// 定位
  double? lat;

  ///
  String typeCodes;

  ///
  String? excludedProductTypeCodes;

  ///
  int hidden;

  ///
  int? locationCityId;

  /// 拷贝
  GetProductListRequestEntity copyWith({
    int? pageIndex,
    int? pageLimit,
    String? productTypeCode,
    String? addressType,
    String? sortType,
    String? sortOrder,
    String? tagCodes,
    double? lng,
    double? lat,
    String? typeCodes,
    String? excludedProductTypeCodes,
    int? hidden,
    int? locationCityId,
  }) =>
      GetProductListRequestEntity(
        pageIndex: pageIndex ?? this.pageIndex,
        pageLimit: pageLimit ?? this.pageLimit,
        productTypeCode: productTypeCode ?? this.productTypeCode,
        addressType: addressType ?? this.addressType,
        sortType: sortType ?? this.sortType,
        sortOrder: sortOrder ?? this.sortOrder,
        tagCodes: tagCodes ?? this.tagCodes,
        lng: lng ?? this.lng,
        lat: lat ?? this.lat,
        typeCodes: typeCodes ?? this.typeCodes,
        excludedProductTypeCodes:
            excludedProductTypeCodes ?? this.excludedProductTypeCodes,
        hidden: hidden ?? this.hidden,
        locationCityId: locationCityId ?? this.locationCityId,
      );

  /// 复制
  GetProductListRequestEntity merge(GetProductListRequestEntity? other) =>
      copyWith(
        pageIndex: other?.pageIndex,
        pageLimit: other?.pageLimit,
        productTypeCode: other?.productTypeCode,
        addressType: other?.addressType,
        sortType: other?.sortType,
        sortOrder: other?.sortOrder,
        tagCodes: other?.tagCodes,
        lng: other?.lng,
        lat: other?.lat,
        typeCodes: other?.typeCodes,
        excludedProductTypeCodes: other?.excludedProductTypeCodes,
        hidden: other?.hidden,
        locationCityId: other?.locationCityId,
      );
}
