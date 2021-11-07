import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';

///
@GetXRouteGetPage(name: CompanyPageKeys.merchantGoodsClass)
class MerchantGoodsClass extends StatelessWidget {
  ///
  MerchantGoodsClass({Key? key}) : super(key: key);

  /// 分类列表
  final typeList = Get.arguments as List<CompanyGoodsTypeList>;

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "全部分类",
      body: Container(
        padding: const EdgeInsets.all(12),
        child: ListView.builder(
          itemCount: typeList.length,
          itemBuilder: (BuildContext context, int index) {
            final item = typeList[index];
            return DSTouchable(
              onPress: () {
                Get.back(result: index);
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: DSColors.white,
                ),
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Text(
                      item.name ?? "",
                      style: TextStyle(color: DSColors.black3, fontSize: 15),
                    ),
                    Expanded(child: Container()),
                    Text(
                      "(${item.count ?? 0})",
                      style: TextStyle(color: DSColors.black9, fontSize: 14),
                    ),
                    const SizedBox(width: 16),
                    Icon(
                      Icons.keyboard_arrow_right,
                      color: DSColors.black9,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
