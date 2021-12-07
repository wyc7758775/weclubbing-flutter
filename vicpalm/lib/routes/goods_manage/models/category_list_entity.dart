import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///货源/商品分类实体
class CategoryListEntity with JsonConvert<CategoryListEntity> {
	/// 分类列表
	List<CategoryListItemEntity>? typeList;
	/// 其它分类数量
	int? otherCount;
	/// 全部分类数量
	int? allCount;
}

///货源/商品分类实体
class CategoryListItemEntity with JsonConvert<CategoryListItemEntity> {
	///
	String? code;
	///
	String? name;
	///
	int? count;
}