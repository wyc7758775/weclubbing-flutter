import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city_classification_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/city_choose_service.dart';

///编辑地址控制器
class CityChooseController extends GetxController with CityChooseService {
  ///初始化
  CityChooseController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    getCityChildrenClassification().then((value) {
      if (value != null) {
        final temp = handleCityDatas(list: value);

        final tempInt = <int>[];
        temp!.forEach((key, value) {
          tempInt.add(value.length);
        });

        _countyOrAreaMapDataLen(tempInt);
        _countyOrAreaMapData(temp);
      }
    });
  }

  /// 区或县map数据
  final _countyOrAreaMapData = <String, List<CountyOrAreaClassifyData>>{}.obs;

  /// 获取区或县map数据
  Map<String, List<CountyOrAreaClassifyData>> get countyOrAreaMapData =>
      _countyOrAreaMapData;

  /// 设置区或县map数据
  set countyOrAreaMaps(Map<String, List<CountyOrAreaClassifyData>> value) {
    _countyOrAreaMapData(value);
  }

  /// 区或县map数据长度
  final _countyOrAreaMapDataLen = <int>[].obs;

  /// 获取区或县map数据长度
  List<int> get countyOrAreaMapDataLen => _countyOrAreaMapDataLen;

  /// 设置区或县map数据长度
  set countyOrAreaMapDataLen(List<int> value) {
    _countyOrAreaMapDataLen(value);
  }

  /// 赋值数据
  Future<void> getCountyOrAreaMap() async {
    _countyOrAreaMapData(countyOrAreaMap);
  }
}
