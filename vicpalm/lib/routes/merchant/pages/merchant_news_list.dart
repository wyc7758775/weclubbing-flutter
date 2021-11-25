import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/company_news_item.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';

@GetXRouteGetPage(
    name: CompanyPageKeys.merchantNewsList, binding: CompanyBinding)

/// 企业展示
class MerchantNewsList extends StatelessWidget {
  /// 企业展示
  MerchantNewsList({
    Key? key,
  }) : super(key: key);

  /// 控制器
  final controller = Get.find<CompanyController>();

  /// 数据列表
  final List<CompanyNewsList> dataList = <CompanyNewsList>[];

  /// 企业Code
  final merchantCode = Get.arguments.toString();

  /// 企业动态分类
  // final newsTypeList = [];

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "企业展示",
      body: Column(
        children: [
          // getTab(),
          Expanded(
              child: DSList<CompanyNewsList>.list(
                  requestNetworkData: (int page) async {
            if (page == 1) {
              dataList.clear();

              // final temp = await controller.getCompanyNewsTypeList(
              //     merchantCode: merchantCode);
            }

            final result = await controller.getCompanyNewsList(
                merchantCode: merchantCode, page: page);

            dataList.addAll(result.xList ?? []);

            return DSListRequestNetworkResult<CompanyNewsList>(
              noMore: page >= (result.page ?? 1),
              data: result.xList ?? [],
            );
          }, itemBuilder: (CompanyNewsList item, int index) {
            return CompanyNewsItem(
              dataList: dataList,
              index: index,
            );
          }))
        ],
      ),
    );
  }
}
