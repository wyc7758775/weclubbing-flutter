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
    Future.delayed(Duration.zero, () {
      getCityChildrenClassification().then((value) {
        if (value != null) {
          /// 设置所有的城市数据
          _allCityDataList(value);

          /// 预处理数据,取县(区)
          final temp = handleCityDatas(list: value);

          final tempInt = <int>[];

          if (temp != null) {
            temp.forEach((key, value) {
              tempInt.add(value.length);
            });
            _countyOrAreaMapDataLen(tempInt);
          }

          _countyOrAreaMapData(temp);
        }
      });
    });
  }

  /// 所有的城市列表数据(包括省市县[区])
  final _allCityDataList = <ProvinceClassifyData>[].obs;

  /// 获取所有的城市列表数据(包括省市县[区])
  List<ProvinceClassifyData> get allCityDataList => _allCityDataList;

  /// 设置所有的城市列表数据(包括省市县[区])
  set allCityDataList(List<ProvinceClassifyData> value) {
    _allCityDataList(value);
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

  /// tab下标
  final _tabIndex = 0.obs;

  /// 获取tab下标
  int get tabIndex => _tabIndex.value;

  /// 设置tab下标
  set tabIndex(int value) {
    _tabIndex(value);
  }

  ///  用户选中的城市
  final _selectCity = CityClassifyData().obs;

  ///  用户选中的城市
  CityClassifyData get selectCity => _selectCity.value;

  ///  用户选中的城市
  set selectCity(CityClassifyData value) {
    _selectCity(value);
    _selectCity.refresh();
  }

  /// 赋值数据
  Future<void> getCountyOrAreaMap() async {
    _countyOrAreaMapData(countyOrAreaMap);
  }
}
