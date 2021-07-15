import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 直播间列表请求参数
/// "/im/chatroom/merchant/list"
class GetChatroomListRequestEntity
    with JsonConvert<GetChatroomListRequestEntity> {
  /// 构造
  GetChatroomListRequestEntity({
    this.type = 'local',
    this.tagCode = 'merchant',
    this.skip = 0,
    this.limit = 10,
    this.orderBy = 'distance',
    this.lng,
    this.lat,
    String? firstTime,
  }) : firstTime = firstTime ?? DateTime.now().millisecond.toString();

  /// 类型
  String type;

  /// 标签
  String tagCode;

  /// 分页
  int skip;

  /// 分页
  int limit;

  /// p排序
  String orderBy;

  /// 定位
  double? lng;

  /// 定位
  double? lat;

  /// 时间
  String firstTime;

  /// 拷贝
  GetChatroomListRequestEntity copyWith({
    String? type,
    String? tagCode,
    int? skip,
    int? limit,
    String? orderBy,
    double? lng,
    double? lat,
    String? firstTime,
  }) =>
      GetChatroomListRequestEntity(
        type: type ?? this.type,
        tagCode: tagCode ?? this.tagCode,
        skip: skip ?? this.skip,
        limit: limit ?? this.limit,
        orderBy: orderBy ?? this.orderBy,
        lng: lng ?? this.lng,
        lat: lat ?? this.lat,
        firstTime: firstTime ?? this.firstTime,
      );

  /// 复制
  GetChatroomListRequestEntity merge(GetChatroomListRequestEntity? other) =>
      copyWith(
        type: other?.type,
        tagCode: other?.tagCode,
        skip: other?.skip,
        limit: other?.limit,
        orderBy: other?.orderBy,
        lng: other?.lng,
        lat: other?.lat,
        firstTime: other?.firstTime,
      );
}
