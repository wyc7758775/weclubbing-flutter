import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 货源类型实体
class ProductTypeEntity with JsonConvert<ProductTypeEntity> {
	///
	List<ProductTypeTypeList>? typeList;
	///
	int? otherCount;
	///
	int? allCount;
}

///
class ProductTypeTypeList with JsonConvert<ProductTypeTypeList> {
	///
	String? code;
	///
	String? name;
	///
	int? count;
}
