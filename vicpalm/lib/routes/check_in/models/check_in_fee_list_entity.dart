import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class CheckInFeeListEntity with JsonConvert<CheckInFeeListEntity> {
	/// 入驻期限：year
	String? type;
	/// 入驻费用
	int? fee;
	/// 入驻期限字符串
	String? typeName;
	/// 入驻类型名称
	String? roleName;
	/// 入驻金额/期限字符串
	String? text;
	/// 年费，月费，日费
	String? name;
	/// 入驻类型(旗舰，智控，品牌等)选择卡片，图片url
	String? img;
	/// 入驻类型(旗舰，智控，品牌等)提交按钮图片url
	String? imgBtn;
	/// 入驻类型(旗舰，智控，品牌等)h5入驻介绍url
	String? url;
	/// 是否有协议，有则返回url，无则返回null
	String? protocol;
	/// 支付方式：是否支持线上支付
	int? online;
	/// 支付方式：是否支持线下支付
	int? offline;
	/// 入驻类型（ultimate，channel，merchant等）
	String? merchantType;
	///
	int? feeRaw;
	///
	int? merchant;
	///
	int? ultimate;
	///
	int? channel;
}
