import 'dart:developer';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/city_choose/city_choose_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

/// create by 韦斌 on 2021/9/24 11:22
/// 说明: 省市列表
class CityProvinceListPage extends StatefulWidget {
  /// 构造函数
  const CityProvinceListPage({Key? key}) : super(key: key);

  @override
  _CityProvinceListPageState createState() => _CityProvinceListPageState();
}

class _CityProvinceListPageState extends State<CityProvinceListPage> {
  ///
  final _cityChooseController = Get.put(CityChooseController());

  /// 右边视图
  Widget rightView() {
    final tempList = _cityChooseController
        .allCityDataList[_cityChooseController.tabIndex].children;

    if (tempList == null || tempList.isEmpty) {
      return Container();
    }

    return Padding(
      padding: const EdgeInsets.only(left: 12, top: 12),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: tempList.asMap().keys.map((index) {
          return DSTagTheme(
            data: DSTagThemeData(
              minWidth: 100,
              borderWidth: 1,
              borderColor: DSColors.color_E5,
              borderRadius: 8,
            ),
            child: DSTag(
              click: () {
                Get.back<dynamic>(result: {
                  "name": tempList[index].name,
                  "lat": tempList[index].lat,
                  "lng": tempList[index].lng,
                  "code": tempList[index].code,
                  "cityCode": tempList[index].cityCode,
                });

                log('print 10:25: ${tempList[index]}');
              },
              title: tempList[index].name ?? "",
            ),
          );
        }).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return _cityChooseController.allCityDataList.isEmpty
          ? Container()
          : Container(
              color: DSColors.white,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                        // top: 12,
                        ),
                    child: SizedBox(
                      width: 100,
                      child: Obx(() {
                        return ListView.builder(
                          itemExtent: 40,
                          itemCount:
                              _cityChooseController.allCityDataList.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            return DSTouchable(
                              onPress: () {
                                _cityChooseController.tabIndex = index;
                                // _loadData(isRefresh: true);
                              },
                              child: Obx(() {
                                return Container(
                                  padding: const EdgeInsets.only(left: 5),
                                  color: index == _cityChooseController.tabIndex
                                      ? Colors.white
                                      : DSColors.color_F5,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 2,
                                        height: 30,
                                        color: index ==
                                                _cityChooseController.tabIndex
                                            ? DSColors.primaryColor
                                            : DSColors.color_F5,
                                      ),
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 5,
                                          ),
                                          color: index ==
                                                  _cityChooseController.tabIndex
                                              ? Colors.white
                                              : DSColors.color_F5,
                                          alignment: Alignment.center,
                                          child: DSText(
                                            data: _cityChooseController
                                                    .allCityDataList[index]
                                                    .name ??
                                                "",
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            );
                          },
                        );
                      }),
                    ),
                  ),
                  Expanded(
                    child: Obx(() {
                      return rightView();
                    }),
                  ),
                ],
              ),
            );
    });
  }
}
