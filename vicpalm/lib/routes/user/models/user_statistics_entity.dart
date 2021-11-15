import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///用户信息统计
class UserStatisticsEntity with JsonConvert<UserStatisticsEntity> {
	/// 会员卡数量
	int? vipCardCount;
	/// 购物车数量
	int? cartCount;
	/// 关注数量
	int? favoritesCount;
	/// 阅览记录
	int? browRecordCount;
}
