import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/category_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';
import 'package:weclubbing_design/widgets/list/list.dart';

///
class CategorySelectController extends GetxController
    with GoodsManageService {
  /// 列表控制器
  final listController = DSListController<CategoryListItemEntity>();

  /// 全部分类
  int allCount = 0;

  ///其它分类
  int otherCount = 0;

  /// 已选择列表
  final _selectList = <CategoryListItemEntity>[].obs;
  ///
  List<CategoryListItemEntity> get selectList => _selectList;
  set selectList(List<CategoryListItemEntity> value) {
    _selectList(value);
  }

  /// 商品分类列表
  final _categoryList = <CategoryListItemEntity>[].obs;
  ///
  List<CategoryListItemEntity> get categoryList => _categoryList;
  set categoryList(List<CategoryListItemEntity> value) {
    _categoryList(value);
  }

  /// 是否多选
  bool isSelects = false;

  /// 商品分类列表参数
  Map<String, dynamic>? eventTypeParams;

  ///货源分类列表参数
  Map<String, dynamic>? productTypeParams;


  /// 构造函数初始化
  CategorySelectController();

  /// 方法初始化
  @override
  void onInit() {
    super.onInit();
  }

  ///全选/反选
  void selectAll() {
    if (selectList.length == categoryList.length) {
      //反选
      selectList.clear();
    } else {
      //全选
      selectList.clear();
      selectList.addAll(categoryList);
    }
  }

  /// 获取商品/货源分类
  Future<DSListRequestNetworkResult<CategoryListItemEntity>> getCategoryList(int index) async {
    CategoryListEntity? result;
    if (eventTypeParams != null) {
      result = await getEventTypeListParamsReq(eventTypeParams!);
    }else if (productTypeParams != null) {
      result = await getEventTypeListParamsReq(productTypeParams!);
    }
    if (result != null && result.typeList != null && result.allCount != null && result.otherCount != null) {
      List<CategoryListItemEntity> selectList = [];
      List<CategoryListItemEntity> typeList = result.typeList!;
      allCount = result.allCount!;
      otherCount = result.otherCount!;
      categoryList = typeList;
      for (int i = 0; i < typeList.length; i++) {
        for (var item in selectList) {
          if (item.code == typeList[i].code) {
            selectList.add(item);
            break;
          }
        }
      }
      selectList = selectList;
    }
    return DSListRequestNetworkResult<CategoryListItemEntity>(
      noMore: true,
      data: categoryList,
    );
  }
}
