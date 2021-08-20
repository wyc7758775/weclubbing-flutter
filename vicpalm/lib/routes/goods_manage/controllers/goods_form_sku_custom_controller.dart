import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';

///
class GoodsFormSkuCustomController extends GetxController
    with GoodsManageService {
  /// 构造函数初始化
  GoodsFormSkuCustomController();

  ///
  List<String> commonSkuPrototy = [
    '默认',
    '尺寸',
    '型号',
    '款式',
    '器型',
    '材质',
    '口味',
    '色号'
  ];

  ///
  List<String> otherSkuPrototy = [
    '身高体重',
    '尺寸',
    '型号',
    '款式',
    '器型',
    '材质',
    '口味',
    '身高体重',
    '尺寸',
    '型号',
    '款式',
    '器型',
    '材质',
    '口味',
    '色号'
  ];

  ///
  final _currentSkued = <String>[].obs;

  ///
  List<String> get currentSkued => _currentSkued.value;
  set currentSkued(List<String> value) {
    _currentSkued(value);
  }

  /// 方法初始化
  @override
  void onInit() {
    super.onInit();
  }

  ///
  void addCurrentSkued(String tagText) {
    if (_currentSkued.contains(tagText)) {
      _currentSkued.remove(tagText);
    } else {
      if (_currentSkued.length < 2) {
        _currentSkued.add(tagText);
      }
    }
  }
}
