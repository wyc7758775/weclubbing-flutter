import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';

/// 选地址
@GetXRouteGetPage(name: AddressPageKeys.locationPicker)
class LocationPicker extends StatelessWidget {
  ///
  const LocationPicker({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "地址选择",
        body: Column(
          children: [
            getSearch(),
          ],
        ));
  }

  /// 搜索条
  Widget getSearch() {
    return Container(
      height: 50,
      child: Row(
        children: [
          DSTouchable(
            child: Container(
              width: 70,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "南宁",
                    style: TextStyle(color: DSColors.black),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
