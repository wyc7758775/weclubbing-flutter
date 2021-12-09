import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/spec_list_item_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_publish_service.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

///
class GoodsFormSkuCustomController extends GetxController
    with GoodsManageService, GoodsPublishService {
  /// 构造函数初始化
  GoodsFormSkuCustomController();

  /// 规格清单
  final _specList = <SpecListItemEntity>[].obs;
  ///
  List<SpecListItemEntity> get specList => _specList;
  set specList(List<SpecListItemEntity> value) {
    _specList(value);
  }

  /// 已选择的弹框规格类型数组
  final _popSkuSelect = <SpecListItemEntity>[].obs;

  ///
  List<SpecListItemEntity> get popSkuSelect => _popSkuSelect;
  set popSkuSelect(List<SpecListItemEntity> value) {
    _popSkuSelect(value);
  }

  /// 已选中的规格数组
  final _skuPropertyList = <Map<String, dynamic>>[].obs;
  ///
  List<Map<String, dynamic>> get skuPropertyList => _skuPropertyList;
  set skuPropertyList(List<Map<String, dynamic>> value) {
    _skuPropertyList(value);
  }

  /// 是否弹出要输入的skuproperty
  final _isShowInputSkuProperty = false.obs;

  ///
  bool get isShowInputSkuProperty => _isShowInputSkuProperty.value;
  set isShowInputSkuProperty(bool value) {
    _isShowInputSkuProperty(value);
  }

  /// 方法初始化
  @override
  void onInit() {
    super.onInit();
  }

  ///
  void addCurrentSku(SpecListItemEntity selectItem) {
    bool find = false;
    for (var item in popSkuSelect) {
      if (item.code != null && item.code == selectItem.code) {
        popSkuSelect.remove(item);
        find = true;
        break;
      }
    }
    if (!find && popSkuSelect.length < 2) {
      popSkuSelect.add(selectItem);
    }
  }

  /// 获取规格清单
  Future<void> getSpecList() async {
    final result = await specListReq();
    if (result != null) {
      specList.addAll(result);
    }
  }

  /// 生成规格数组
  void makeSkuPropertyList() {
    for (var itemPop in popSkuSelect) {
      bool find = false;
      for (var itemCustom in skuPropertyList) {
        if (itemPop.code == itemCustom["code"]) {
          find = true;
          break;
        }
      }
      // 添加一栏新的自定义sku数组
      if (!find) {
        final map = <String, dynamic>{};
        map["code"] = itemPop.code;
        map["name"] = itemPop.name;
        map["customSkuList"] = <String>[];
        skuPropertyList.add(map);
      }
    }
  }

  /// 删除规格
  void delSkuPropertyList(int index) {
    String delCode = skuPropertyList[index]["code"] as String;
    // 删除已选中规格
    skuPropertyList.removeAt(index);

    int delPopSkuIndex = -1;
    for (int i = 0; i < popSkuSelect.length; i++) {
      final item = popSkuSelect[i];
      if (delCode == item.code) {
        delPopSkuIndex = i;
        break;
      }
    }

    // 删除规格弹框中选中的规格
    if (delPopSkuIndex >= 0) {
      popSkuSelect.removeAt(delPopSkuIndex);
    }
  }
}
