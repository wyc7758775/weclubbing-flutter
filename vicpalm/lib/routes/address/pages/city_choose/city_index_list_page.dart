import 'dart:developer';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/city_choose/city_choose_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/index_bar/index_bar.dart';

/// create by 韦斌 on 2021/9/24 11:22
/// 说明: 城市列表
class CityIndexListPage extends StatefulWidget {
  /// 构造函数
  const CityIndexListPage({Key? key}) : super(key: key);

  @override
  _CityIndexListPageState createState() => _CityIndexListPageState();
}

class _CityIndexListPageState extends State<CityIndexListPage> {
  ///
  final _cityChooseController = Get.put(CityChooseController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return _cityChooseController.countyOrAreaMapData.isEmpty
          ? Container()
          : Container(
              color: DSColors.color_E5,
              child: DSIndexBar(
                count: _cityChooseController.countyOrAreaMapData.length,
                tagBuilder: (BuildContext context, int index, bool isCheck) {
                  final temp =
                      _cityChooseController.countyOrAreaMapData.keys.toList();
                  return DSText(
                    data: temp[index].toString(),
                    style: TextStyle(
                      color: isCheck ? Colors.black : Colors.blue,
                    ),
                  );
                },
                headHeight: 40,
                headBuilder: (BuildContext context, int index) {
                  final temp =
                      _cityChooseController.countyOrAreaMapData.keys.toList();
                  return Container(
                    height: 40,
                    color: DSColors.color_E5,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        DSText(
                          data: temp[index].toString(),
                        ),
                      ],
                    ),
                  );
                },
                childHeight: 48,
                childCount: _cityChooseController.countyOrAreaMapDataLen,
                childBuilder: (BuildContext context, int section, int index) {
                  final temp = _cityChooseController.countyOrAreaMapData.values
                      .toList()[section];
                  return Container(
                    color: DSColors.white,
                    padding: const EdgeInsets.only(
                      left: 12,
                      right: 12 * 3,
                    ),
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border(
                          bottom: BorderSide(
                            color: DSColors.color_E5,
                          ),
                        ),
                      ),
                      child: DSTouchable(
                        onPress: () {
                          log('print 14:50: ${temp[index].toJson()}');

                          Get.back<dynamic>(result: {
                            "name": temp[index].name,
                            "lat": temp[index].lat,
                            "lng": temp[index].lng,
                            "code": temp[index].code
                          });
                        },
                        child: Row(
                          children: [
                            Expanded(
                              child: DSText(
                                data: temp[index].name,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
    });
  }
}
