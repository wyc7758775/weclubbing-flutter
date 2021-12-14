import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/location_manager.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/edit_address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/quick_map_address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/settle_in_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';
import 'package:amap_flutter_base/amap_flutter_base.dart';

/// 快速选择地址
class QuickMapAddress extends StatefulWidget {
  ///
  const QuickMapAddress({
    Key? key,
    this.lat,
    this.lng,
    this.address,
    this.provinceCode,
    this.provinceName,
    this.cityCode,
    this.cityName,
    this.areaCode,
    this.areaName,
    this.titleName = "定位地址",
    this.paddingEdge = 16,
    this.borderRadius = 12,
    this.warnText = "",
    this.examineStatus = false,
  }) : super(key: key);

  ///经度
  final double? lat;

  ///纬度
  final double? lng;

  ///详细地址
  final String? address;

  ///省
  final String? provinceCode;

  ///省
  final String? provinceName;

  ///城市
  final String? cityCode;

  ///城市
  final String? cityName;

  ///区域
  final String? areaCode;

  ///区域
  final String? areaName;

  ///区域
  final double? paddingEdge;

  ///圆角
  final double? borderRadius;

  ///
  final String? titleName;

  ///审核提示
  final String? warnText;

  ///是审核中
  final bool? examineStatus;

  @override
  _QuickMapAddressState createState() => _QuickMapAddressState();
}

class _QuickMapAddressState extends State<QuickMapAddress> {
  final _quickMapController = Get.put(QuickMapAddressController());

  final _textController = TextEditingController();

  /// 定位管理器
  final locationManager = LocationManager();

  ///
  AMapController? mapController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    fastLocation();

    ///赋值初始经纬度
    //lat(widget.lat);
    //lng(widget.lng);
  }

  @override
  Widget build(BuildContext context) {
    ///如果不传就用默认的
    return Container(
      padding: EdgeInsets.all(widget.paddingEdge ?? 0),
      decoration: BoxDecoration(
          color: context.color_ffffff,
          borderRadius: BorderRadius.all(
            Radius.circular(widget.borderRadius ?? 0),
          )),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  DSImage.asset("assets/images/settlein/icon_name.png",
                      width: 20, height: 20),
                  SizedBox(width: context.wbSize.s12),
                ],
              ),
              SizedBox(
                  width: 200,
                  child: Row(
                    children: [
                      Text(
                        "${widget.titleName}",
                        style: context.t16.normal,
                      ),
                      if (widget.warnText != "")
                        DSTouchable(
                          onPress: () {
                            DSDialog.show(
                                titleText: "拒绝理由",
                                cancelText: null,
                                messageText: widget.warnText,
                                onConfirm: () {
                                  /// 直接调起支付
                                });
                          },
                          child: Row(
                            children: [
                              const SizedBox(
                                height: 40,
                              ),
                              DSImage.asset(
                                "assets/images/settlein/icon_circle_question.png",
                                width: 14,
                                height: 14,
                              ),
                              const SizedBox(width: 6),
                              Text("查看拒绝理由",
                                  style: context.t11.color_red(context))
                            ],
                          ),
                        ),
                      if (widget.examineStatus == true)
                        Text("审核中", style: context.t11.color_red(context))
                    ],
                  )),
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          Row(
            children: [
              SizedBox(
                height: 50,
                width: context.wbSize.s12 + 20,
              ),
              Expanded(
                  child: DSTouchable(
                onPress: () {
                  //创建焦点以防止键盘遮盖住地址选择器
                  FocusScope.of(context).requestFocus(FocusNode());
                  DSPickerCascade.show(
                    level: 3,
                    textStyle: const TextStyle(fontSize: 10),
                    data: _quickMapController.editAddressController.cityData,
                    onConfirm: (code, index) {
                      var temp = _quickMapController
                          .editAddressController.customerAddress;
                      temp.provinceName = _quickMapController
                          .editAddressController.cityData[index[0]].name;
                      temp.provinceCode = code[0].toString();
                      temp.cityName = _quickMapController.editAddressController
                          .cityData[index[0]].children![index[1]].name;
                      temp.cityCode = code[1].toString();
                      temp.areaName = _quickMapController
                          .editAddressController
                          .cityData[index[0]]
                          .children![index[1]]
                          .children![index[2]]
                          .name;
                      temp.areaCode = code[2].toString();

                      ///赋值
                      _quickMapController.provinceName = _quickMapController
                          .editAddressController.cityData[index[0]].name;
                      _quickMapController.provinceCode = code[0].toString();
                      _quickMapController.cityName = _quickMapController
                          .editAddressController
                          .cityData[index[0]]
                          .children![index[1]]
                          .name;
                      _quickMapController.cityCode = code[1].toString();
                      _quickMapController.areaName = _quickMapController
                          .editAddressController
                          .cityData[index[0]]
                          .children![index[1]]
                          .children![index[2]]
                          .name;
                      _quickMapController.areaCode = code[2].toString();

                      _quickMapController
                          .editAddressController.customerAddress = temp;
                    },
                  );
                },
                child: Row(
                  children: [
                    Text('所在地区:', style: context.t16.normal),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 180,
                      child: Obx(
                        () => Text(
                          _quickMapController.editAddressController
                                      .customerAddress.provinceName ==
                                  null
                              ? '请选择所在地区'
                              : "${_quickMapController.editAddressController.customerAddress.provinceName}"
                                  "${_quickMapController.editAddressController.customerAddress.cityName}"
                                  "${_quickMapController.editAddressController.customerAddress.areaName}",
                          style: _quickMapController.editAddressController
                                      .customerAddress.cityName ==
                                  null
                              ? context.t14.light
                              : context.t14.normal,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ),
                    const Expanded(child: SizedBox()),
                    DSTouchable(
                      onPress: () {
                        locationPicker();
                      },
                      child: DSImage.asset(
                        'assets/images/icon_location@3x.png',
                        width: 20,
                        height: 20,
                      ),
                    ),
                  ],
                ),
              )),
            ],
          ),
          Row(
            children: [
              SizedBox(
                width: context.wbSize.s12 + 20,
              ),
              Row(
                children: [
                  Text(
                    "详细地址:",
                    style: context.t16.normal,
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 200,
                    child: TextField(
                      controller: _textController,
                      maxLines: 1,
                      maxLength: 20,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.zero,
                        hintText: "详细地址",
                        counterText: '',
                        hintStyle: context.t14.light,
                      ),
                      style: context.t14.normal,
                      onChanged: (val) {
                        _quickMapController.editAddressController
                            .customerAddress.address = val;
                        _quickMapController.address = val;
                      },
                    ),
                  )
                ],
              )
            ],
          ),
          Row(
            children: [
              SizedBox(
                width: context.wbSize.s12 + 20,
              ),
              getMap(context),
            ],
          )
        ],
      ),
    );
  }

  /// 地图
  Widget getMap(BuildContext context) {
    return Obx(() {
      final set = <Marker>{};
      if (_quickMapController.lat > 0 && _quickMapController.lng > 0) {
        set.add(Marker(
            position:
                LatLng(_quickMapController.lat, _quickMapController.lng)));
      }
      return SizedBox(
        width: MediaQuery.of(context).size.width -
            context.wbSize.s12 -
            20 -
            36 -
            16,
        height: MediaQuery.of(context).size.height / 4,
        child: AMapWidget(
          apiKey: AppConfig.aMapKey,
          onMapCreated: onMapCreated,
          onCameraMoveEnd: _onCameraMoveEnd,
          onCameraMove: _onCameraMove,
          markers: set,
          myLocationStyleOptions: MyLocationStyleOptions(true),
        ),
      );
    });
  }

  /// 地图创建回调
  void onMapCreated(AMapController controller) {
    mapController = controller;
    if (_quickMapController.lat > 0 && _quickMapController.lng > 0) {
      _quickMapController.isMove = true;
      mapController!.moveCamera(CameraUpdate.newLatLngZoom(
          LatLng(_quickMapController.lat, _quickMapController.lng), 14));
    }
  }

  /// 移动地图停止
  void _onCameraMoveEnd(CameraPosition? cameraPosition) {
    if (null == cameraPosition) {
      return;
    }
    // if (_quickMapController.isMove) {
    //   _quickMapController.lat = cameraPosition.target.latitude;
    //   _quickMapController.lng = cameraPosition.target.longitude;
    //   // refresh();
    // } else {
    //   _quickMapController.isMove = true;
    // }
  }

  /// 移动地图
  void _onCameraMove(CameraPosition? cameraPosition) {
    if (null == cameraPosition) {
      return;
    }
  }

  /// 选则地址
  void locationPicker() {
    Get.toNamed<dynamic>(AddressPageKeys.locationPicker)!
        .then((dynamic value) async {
      moveLocation(value as AmapPoisPois);
    });
  }

  ///快速定位
  void fastLocation() {
    final lat = widget.lat ?? 0;
    final lng = widget.lng ?? 0;
    final provinceName = widget.provinceName ?? "";
    final provinceCode = widget.provinceCode ?? "";
    final cityName = widget.cityName ?? "";
    final cityCode = widget.cityCode ?? "";
    final areaName = widget.areaName ?? "";
    final areaCode = widget.areaCode ?? "";
    final address = widget.address ?? "";

    _quickMapController.provinceName = provinceName;
    _quickMapController.provinceCode = provinceName;
    _quickMapController.cityName = cityName;
    _quickMapController.cityCode = cityCode;
    _quickMapController.areaName = areaName;
    _quickMapController.areaCode = areaCode;
    _quickMapController.address = address;
    _quickMapController.lat = lat;
    _quickMapController.lng = lng;

    if ((lat != 0 && lng != 0) ||
        provinceName == "" ||
        provinceCode == "" ||
        cityName == "" ||
        cityCode == "" ||
        areaName == "" ||
        areaCode == "") {
      ///数据不全就去快速定位一次
      //_quickMapController.fastLocation();
      locationManager.checkPermission().then((value) {
        if (value) {
          locationManager.getLocation(
              isOnce: true,
              success: (loc) {
                final location = AmapPoisPois();
                location.cityname = loc["city"].toString();
                location.citycode = loc["cityCode"].toString();
                location.address = loc["address"].toString();
                location.adcode = loc["adCode"].toString();
                location.pname = loc["province"].toString();
                location.adname = loc["district"].toString();
                final lat = loc["latitude"].toString();
                final lng = loc["longitude"].toString();
                if (lng != "" && lat != "") {
                  location.location = lng + "," + lat;
                }
                location.pcode = loc["adCode"].toString();
                if (location.cityname != "" &&
                    location.adcode != "" &&
                    location.location != "") {
                  Future.delayed(const Duration(milliseconds: 2000), () {
                    moveLocation(location);
                  });
                }
              });
        }
      });
    }
  }

  ///选好地址后定位地图
  void moveLocation(AmapPoisPois value) {
    final list = _quickMapController.editAddressController.allCity;

    var pIndex = list.indexWhere((element) => element.txCode == value.adcode);
    var aIndex = list.indexWhere((element) => element.txCode == value.pcode);
    var cIndex = list.indexWhere((element) => element.name == value.cityname);
    var temp = _quickMapController.editAddressController.customerAddress;
    temp.provinceName = list[aIndex].name;
    temp.provinceCode = list[aIndex].code;
    temp.cityName = list[cIndex].name;
    temp.cityCode = list[cIndex].code;
    temp.areaName = list[pIndex].name;
    temp.areaCode = list[pIndex].code;
    _textController.text = value.address ?? '';
    temp.address = value.address;
    _quickMapController.editAddressController.customerAddress = temp;

    _quickMapController.provinceName = list[aIndex].name ?? "";
    _quickMapController.provinceCode = list[aIndex].code ?? "";
    _quickMapController.cityName = list[cIndex].name ?? "";
    _quickMapController.cityCode = list[cIndex].code ?? "";
    _quickMapController.areaName = list[pIndex].name ?? "";
    _quickMapController.areaCode = list[pIndex].code ?? "";
    _quickMapController.address = value.address ?? '';

    final location = value.location ?? "";
    if (location != "") {
      final arr = location.split(',');
      if (arr.isNotEmpty) {
        _quickMapController.lng = double.parse(arr[0]);
        _quickMapController.lat = double.parse(arr[1]);

        ///移动地图
        if (mapController != null) {
          mapController!.moveCamera(CameraUpdate.newLatLngZoom(
              LatLng(_quickMapController.lat, _quickMapController.lng), 14));
        }
      }
    }
  }
}
