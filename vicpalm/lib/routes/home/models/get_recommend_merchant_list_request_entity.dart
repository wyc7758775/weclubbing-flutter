import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 首页推荐企业列表
/// "/remote/biz/recommend/merchant/list/filter"
class GetRecommendMerchantListRequestEntity
    with JsonConvert<GetRecommendMerchantListRequestEntity> {
  /// 构造
  GetRecommendMerchantListRequestEntity({
    this.type = 'county',
    this.recommendType = 'benchmarking',
    this.skip = 0,
    this.limit = 5,
  });

  /// 类型
  String type;

  /// 推荐类型
  String recommendType;

  /// 分页
  int skip;

  /// 分页
  int limit;

  /// 拷贝
  GetRecommendMerchantListRequestEntity copyWith({
    String? type,
    String? recommendType,
    int? skip,
    int? limit,
  }) =>
      GetRecommendMerchantListRequestEntity(
        type: type ?? this.type,
        recommendType: recommendType ?? this.recommendType,
        skip: skip ?? this.skip,
        limit: limit ?? this.limit,
      );

  /// 复制
  GetRecommendMerchantListRequestEntity merge(
          GetRecommendMerchantListRequestEntity? other) =>
      copyWith(
        type: other?.type,
        recommendType: other?.recommendType,
        skip: other?.skip,
        limit: other?.limit,
      );
}
