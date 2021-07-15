import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 首页广告列表
/// "/remote/advert"
class GetAdvertListRequestEntity with JsonConvert<GetAdvertListRequestEntity> {
  /// 构造
  GetAdvertListRequestEntity({
    this.cityId,
    this.channel = 'merchantBg_style1',
  });

  /// 当前城市定位id
  String? cityId;

  /// 广告通道
  String channel;

  /// 拷贝
  GetAdvertListRequestEntity copyWith({
    String? cityId,
    String? channel,
  }) =>
      GetAdvertListRequestEntity(
        cityId: cityId ?? this.cityId,
        channel: channel ?? this.channel,
      );

  /// 复制
  GetAdvertListRequestEntity merge(GetAdvertListRequestEntity? other) =>
      copyWith(
        cityId: other?.cityId,
        channel: other?.channel,
      );
}
