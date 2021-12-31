import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/location_manager.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/edit_address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/quick_map_address_service.dart';

/// 入驻控制器
class QuickMapAddressController extends GetxController
    with QuickMapAddressService {
  ////
  final editAddressController = Get.put(EditAddressController());

  ////
  QuickMapAddressController();

  /// 定位管理器
  final locationManager = LocationManager();

  ///
  final _lng = 0.0.obs;

  ///取值
  double get lng => _lng.value;

  ///赋值
  set lng(double val) {
    _lng(val);
  }

  ///
  final _lat = 0.0.obs;

  ///取值
  double get lat => _lat.value;

  ///赋值
  set lat(double val) {
    _lat(val);
  }

  ///
  final _isMove = true.obs;

  ///取值
  bool get isMove => _isMove.value;

  ///赋值
  set isMove(bool val) {
    _isMove(val);
  }

  ///
  final _provinceName = "".obs;

  ///取值
  String get provinceName => _provinceName.value;

  ///赋值
  set provinceName(String val) {
    if (val != "null") {
      _provinceName(val);
    }
  }

  ///
  final _provinceCode = "".obs;

  ///取值
  String get provinceCode => _provinceCode.value;

  ///赋值
  set provinceCode(String val) {
    _provinceCode(val);
  }

  ///
  final _cityName = "".obs;

  ///取值
  String get cityName => _cityName.value;

  ///赋值
  set cityName(String val) {
    if (val != "null") {
      _cityName(val);
    }
  }

  ///
  final _cityCode = "".obs;

  ///取值
  String get cityCode => _cityCode.value;

  ///赋值
  set cityCode(String val) {
    _cityCode(val);
  }

  ///
  final _areaName = "".obs;

  ///取值
  String get areaName => _areaName.value;

  ///赋值
  set areaName(String val) {
    if (val != "null") {
      _areaName(val);
    }
  }

  ///
  final _areaCode = "".obs;

  ///取值
  String get areaCode => _areaCode.value;

  ///赋值
  set areaCode(String val) {
    _areaCode(val);
  }

  ///
  final _address = "".obs;

  ///取值
  String get address => _address.value;

  ///赋值
  set address(String val) {
    if (val != "null") {
      _address(val);
    }
  }

  /// 提供外部监听
  late Rx<String> addressObs = _address;

  ///提供外部监听
  late Rx<double> lngObs = _lng;

  ///提供外部监听
  late Rx<double> latObs = _lat;

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    init();
  }

  ///  初始化
  void init() async {}

  ///快速定位
  Future<void> fastLocation() async {
    var result = <AmapPoisPois>[];
    if (_lat.value > 0 && _lng.value > 0) {
      result = getProjectMapAround(
          lat: _lat.value,
          city: _cityName.value,
          lng: _lng.value,
          limit: 1,
          page: 1,
          key: "") as List<AmapPoisPois>;
    } else if (_cityName.value != "") {
      result = getProjectMapAround(page: 1, city: _cityName.value, key: '')
          as List<AmapPoisPois>;
    } else {
      locationManager.checkPermission().then((value) {
        if (value) {
          locationManager.getLocation(
              isOnce: true,
              success: (loc) {
                ///
                ///
                final location = loc;
              });
        }
      });
    }

    if (result.isNotEmpty) {
      locationPicker(result);
    }
  }

  /// 获取地图周边信息
  Future<List<AmapPoisPois>> getProjectMapAround({
    double? lat,
    double? lng,
    String? city,
    required String key,
    String? type,
    int? limit,
    int? page,
    int? radius,
  }) async {
    return await getProjectMapAroundService(
        lat: lat,
        lng: lng,
        key: key,
        limit: limit,
        page: page,
        type: type,
        city: city,
        radius: radius);
  }

  /// 选则地址
  void locationPicker(List<AmapPoisPois>? values) {
    final list = editAddressController.allCity;
    if (values != null && values.isNotEmpty) {
      final value = values[0];
      var pIndex = list.indexWhere((element) => element.txCode == value.adcode);
      var aIndex = list.indexWhere((element) => element.txCode == value.pcode);
      var cIndex = list.indexWhere((element) => element.name == value.cityname);
      var temp = editAddressController.customerAddress;
      temp.provinceName = list[aIndex].name;
      temp.provinceCode = list[aIndex].code;
      temp.cityName = list[cIndex].name;
      temp.cityCode = list[cIndex].code;
      temp.areaName = list[pIndex].name;
      temp.areaCode = list[pIndex].code;
      temp.address = value.address;
      editAddressController.customerAddress = temp;

      provinceName = list[aIndex].name ?? "";
      provinceCode = list[aIndex].code ?? "";
      cityName = list[cIndex].name ?? "";
      cityCode = list[cIndex].code ?? "";
      areaName = list[pIndex].name ?? "";
      areaCode = list[pIndex].code ?? "";
      address = value.address ?? '';

      final location = value.location ?? "";
      if (location != "") {
        final arr = location.split(',');
        if (arr.isNotEmpty) {
          lng = double.parse(arr[0]);
          lat = double.parse(arr[1]);

          // ///移动地图
          // if (mapController != null) {
          //   mapController!.moveCamera(CameraUpdate.newLatLngZoom(
          //       LatLng(_quickMapController.lat, _quickMapController.lng),
          //       14));
          // }
        }
      }
    }
  }
}
