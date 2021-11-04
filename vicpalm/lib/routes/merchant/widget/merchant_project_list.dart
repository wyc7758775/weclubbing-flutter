import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/pages/merchant_details.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 企业-房地产-项目列表
class MerchantProjectList extends StatelessWidget {
  ///
  const MerchantProjectList({Key? key, required this.helper}) : super(key: key);

  /// 企业主页工具类
  final MerchantDetailsHelper helper;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 12, right: 12, top: 12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "房产项目",
                style: TextStyle(
                  color: DSColors.black,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "更多项目",
                style: TextStyle(color: DSColors.black6, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 12),
          getProjectList()
        ],
      ),
    );
  }

  /// 项目列表
  Widget getProjectList() {
    return Obx(() {
      if (helper.estateList.isEmpty) return Container();

      final estate = helper.estate.value;
      String title = estate.title ?? "";
      String price = "￥${estate.orderRealEstateAttach?.price ?? ""}";
      String type = estate.orderRealEstateAttach?.type ?? "";
      double maxArea = 0, minArea = 0;
      for (final temp in estate.orderRealEstateAttach?.estateUnitInfos ??
          <EstateListListOrderRealEstateAttachEstateUnitInfos>[]) {
        if (temp.buildingArea != null) {
          double buildingArea = double.parse(temp.buildingArea!);
          if (maxArea == 0 && minArea == 0) {
            maxArea = buildingArea;
            minArea = buildingArea;
          }
          if (maxArea < buildingArea) {
            maxArea = buildingArea;
          }
          if (minArea > buildingArea) {
            minArea = buildingArea;
          }
        }
      }
      String area = "";
      if (minArea == maxArea && maxArea != 0) {
        area = "$minArea㎡";
      } else {
        area = "$minArea - $maxArea ㎡";
      }

      String unit = estate.orderRealEstateAttach?.unitDesc ?? "";

      String address = estate.orderRealEstateAttach?.address ?? "";

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Wrap(
              spacing: 12,
              crossAxisAlignment: WrapCrossAlignment.end,
              children: helper.estateList.asMap().keys.map((index) {
                final item = helper.estateList[index];
                final image = Commons.getGoodsImg(item.fileJson ?? "").isEmpty
                    ? ""
                    : Commons.getGoodsImg(item.fileJson ?? "")[0].toString();
                return DSTouchable(
                  onPress: () {
                    helper.changeProjectIndex(index);
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                        index == helper.projectIndex.value ? 8 : 4),
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        Image.network(
                          image,
                          width: index == helper.projectIndex.value ? 80 : 64,
                          height: index == helper.projectIndex.value ? 58 : 46,
                          fit: BoxFit.cover,
                        ),
                        if (helper.projectIndex.value != index)
                          Positioned(
                            left: 5,
                            right: 4,
                            bottom: 4,
                            child: Text(
                              item.title ?? "",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 10,
                                color: DSColors.white,
                              ),
                            ),
                          )
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding:
                const EdgeInsets.only(left: 12, right: 12, top: 14, bottom: 16),
            decoration: BoxDecoration(
              color: DSColors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Baseline(
                        baseline: 15,
                        baselineType: TextBaseline.alphabetic,
                        child: Text(
                          title,
                          style: TextStyle(
                            color: DSColors.black3,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    Baseline(
                      baseline: 13,
                      baselineType: TextBaseline.alphabetic,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: DSColors.color_FF6300)),
                        child: Text(
                          "在售",
                          style: TextStyle(
                              fontSize: 11, color: DSColors.color_FF6300),
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: DSColors.primaryColor),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 3),
                      child: Text(
                        "首付",
                        style: TextStyle(color: DSColors.white, fontSize: 12),
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Baseline(
                      baseline: 20,
                      baselineType: TextBaseline.alphabetic,
                      child: Text(
                        price,
                        style: TextStyle(color: DSColors.red, fontSize: 18),
                      ),
                    ),
                    Baseline(
                      baseline: 20,
                      baselineType: TextBaseline.alphabetic,
                      child: Text(
                        "起",
                        style: TextStyle(color: DSColors.black, fontSize: 12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                      border: Border(
                    top: BorderSide(color: DSColors.color_F2),
                    bottom: BorderSide(color: DSColors.color_F2),
                  )),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                              child: Row(
                            children: [
                              Text(
                                "类型",
                                style: TextStyle(
                                    color: DSColors.black6, fontSize: 14),
                              ),
                              const SizedBox(
                                width: 16,
                              ),
                              Text(
                                type,
                                style: TextStyle(
                                    color: DSColors.black3, fontSize: 14),
                              ),
                            ],
                          )),
                          Expanded(
                              child: Row(
                            children: [
                              Text(
                                "建筑面积",
                                style: TextStyle(
                                    color: DSColors.black6, fontSize: 14),
                              ),
                              const SizedBox(
                                width: 16,
                              ),
                              Text(
                                area,
                                style: TextStyle(
                                    color: DSColors.black3, fontSize: 14),
                              ),
                            ],
                          ))
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "户型",
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 14),
                          ),
                          const SizedBox(
                            width: 16,
                          ),
                          Text(
                            unit,
                            style:
                                TextStyle(color: DSColors.black3, fontSize: 14),
                          )
                        ],
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.only(top: 2),
                      child: Image.asset(
                        "assets/images/icon_position.png",
                        width: 16,
                      ),
                    ),
                    const SizedBox(
                      width: 4,
                    ),
                    Expanded(
                        child: Text(
                      address,
                      style: TextStyle(color: DSColors.black, fontSize: 14),
                    )),
                  ],
                ),
                const SizedBox(
                  height: 16,
                ),
                DSTouchable(
                    onPress: () {
                      Get.toNamed<dynamic>(
                          RealEstatePageKeys.realEstateHouseDetails);
                    },
                    child: Container(
                      height: 42,
                      decoration: BoxDecoration(
                        color: DSColors.primaryColor,
                        borderRadius: BorderRadius.circular(21),
                      ),
                      child: Center(
                        child: Text(
                          "查看项目",
                          style: TextStyle(color: DSColors.white, fontSize: 15),
                        ),
                      ),
                    ))
              ],
            ),
          ),
        ],
      );
    });
  }
}
