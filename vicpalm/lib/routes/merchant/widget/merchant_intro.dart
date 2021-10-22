import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';

/// 企业简介     普通企业使用
class MerchantIntro extends StatelessWidget {
  ///
  MerchantIntro({Key? key, required this.merchantInfo}) : super(key: key);

  /// 企业实体
  final CompanyInfo merchantInfo;

  /// 是否完整显示简介
  final showDetails = false.obs;

  @override
  Widget build(BuildContext context) {
    if (merchantInfo.merchant == null) {
      return Container();
    }

    final String intro = merchantInfo.merchant?.intro ?? "";
    final String address = merchantInfo.merchant?.addr ?? "";

    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.only(left: 10, top: 20),
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          color: DSColors.white),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_E5)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: DSColors.black9,
                ),
                const SizedBox(
                  width: 6,
                ),
                Expanded(
                    child: Text(
                  address,
                  style: TextStyle(fontSize: 12, color: DSColors.black),
                )),
                DSTouchable(
                    onPress: () async {
                      Get.toNamed<dynamic>(CompanyPageKeys.merchantNavigation,
                          parameters: {
                            "name": merchantInfo.merchant?.name ?? "",
                            "lat": (merchantInfo.merchant?.lat ?? 0).toString(),
                            "lng": (merchantInfo.merchant?.lng ?? 0).toString(),
                            "address": merchantInfo.merchant?.addr ?? ""
                          });
                    },
                    child: Container(
                      width: 50,
                      decoration: BoxDecoration(
                        border:
                            Border(left: BorderSide(color: DSColors.color_E5)),
                      ),
                      child: Center(
                        child: DSText(
                          data: "导航",
                          style:
                              TextStyle(fontSize: 12, color: DSColors.black9),
                        ),
                      ),
                    ))
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.only(top: 25, bottom: 20),
            child: IntrinsicHeight(
              child: Obx(() {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.list_alt_rounded,
                      color: DSColors.black9,
                      size: 16,
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    Expanded(
                      child: DSText(
                        data: intro,
                        style: TextStyle(fontSize: 12, color: DSColors.black),
                        overflow: showDetails.value
                            ? TextOverflow.visible
                            : TextOverflow.ellipsis,
                        maxLines: showDetails.value ? null : 3,
                      ),
                    ),
                    DSTouchable(
                      onPress: () {
                        showDetails(!showDetails.value);
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 50,
                            child: Center(
                              child: Icon(
                                showDetails.value
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                                color: DSColors.black9,
                                size: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                );
              }),
            ),
          )
        ],
      ),
    );
  }
}
