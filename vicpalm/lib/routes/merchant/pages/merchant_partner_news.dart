import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/pages/location_picker.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_partner_news_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';

/// 合伙人动态
@GetXRouteGetPage(
    name: CompanyPageKeys.merchantPartnerNews, binding: CompanyBinding)
class MerchantPartnerNews extends StatelessWidget {
  ///
  MerchantPartnerNews({Key? key}) : super(key: key);

  /// 控制器
  final controller = Get.find<CompanyController>();

  /// 商家code
  final merchantCode = Get.arguments.toString();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "合伙人动态",
        body: Container(
          padding: const EdgeInsets.all(12),
          child: DSList<CompanyPartnerNewsList>.list(
              requestNetworkData: (int page) async {
            final result = await controller.getMerchantPartnerNews(
                merchantCode: merchantCode, page: page);

            return DSListRequestNetworkResult(
              noMore: (result.page ?? 1) <= page,
              data: result.xList,
            );
          }, itemBuilder: (CompanyPartnerNewsList? item, int index) {
            final data = json.decode(item?.params ?? "") as Map;

            return DSTouchable(
              onPress: () {
                showDialogs(item!, context);
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: DSColors.white,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          item?.action == "clerkHot" ? "每日最热合伙人" : "新的合伙人",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 14),
                        ),
                        Expanded(child: Container()),
                        Text(
                          Commons.getBusinessTime(item?.createdTime),
                          style:
                              TextStyle(color: DSColors.black9, fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.network(
                            (data["headimg"] ?? "").toString(),
                            width: 48,
                            height: 48,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                            child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              (data["name"] ?? "").toString(),
                              style: TextStyle(
                                  color: DSColors.black3,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              (data["roleName"] ?? "").toString(),
                              style: TextStyle(
                                color: DSColors.black6,
                                fontSize: 12,
                              ),
                            )
                          ],
                        )),
                        const SizedBox(width: 12),
                        Text(
                          item?.action == "clerkHot"
                              ? "浏览次数${data["count"] ?? 0}"
                              : "今日新增${item?.level}人",
                          style: TextStyle(
                            color: DSColors.primaryColor,
                            fontSize: 13,
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            );
          }),
        ));
  }

  /// 弹窗
  void showDialogs(CompanyPartnerNewsList item, BuildContext context) {
    showDialog<dynamic>(
        context: context,
        builder: (BuildContext context) {
          final data = json.decode(item?.params ?? "") as Map;
          return Material(
            color: Colors.transparent,
            child: DSTouchable(
              onPress: () {
                Navigator.pop(context);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: DSColors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Text(
                            item?.action == "clerkHot" ? "每日最热合伙人" : "新的合伙人",
                            style: TextStyle(
                              color: DSColors.black3,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            Commons.getBusinessTime(item?.createdTime),
                            style: TextStyle(
                              color: DSColors.black6,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: DSColors.color_F8,
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: Image.network(
                                    (data["headimg"] ?? "").toString(),
                                    width: 64,
                                    height: 64,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                    child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      (data["name"] ?? "").toString(),
                                      style: TextStyle(
                                          color: DSColors.black3,
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      (data["roleName"] ?? "").toString(),
                                      style: TextStyle(
                                          color: DSColors.black6,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      (data["merchantName"] ?? "").toString(),
                                      style: TextStyle(
                                          color: DSColors.black6,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 4),
                                  ],
                                ))
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text(
                                "浏览次数 ${data["count"] ?? 0}",
                                style: TextStyle(
                                    color: DSColors.black6, fontSize: 13),
                              ),
                              Text(
                                "分享次数 ${data["shares"] ?? 0}",
                                style: TextStyle(
                                    color: DSColors.black6, fontSize: 13),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    DSTouchable(
                        onPress: () {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.clear,
                          size: 20,
                          color: DSColors.white,
                        ))
                  ],
                ),
              ),
            ),
          );
        });
  }
}
