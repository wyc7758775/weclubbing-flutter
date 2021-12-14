import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/location_manager.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/benchmark_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///标杆商家item
class BenchmarkingBusinessItem extends StatelessWidget {
  ///构造
  const BenchmarkingBusinessItem({Key? key, required this.benchmarkEntity})
      : super(key: key);

  ///标杆商家实体
  final BenchmarkEntity benchmarkEntity;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(10)),
      child: DSTouchable(
        onPress: () {
          Get.toNamed<dynamic>(
            CompanyPageKeys.companyDetailsPage,
            arguments: benchmarkEntity.code,
          );
        },
        child: Container(
          color: DSColors.white,
          width: MediaQuery.of(context).size.width - 30,
          height: 100,
          child: Row(
            children: [
              const SizedBox(width: 10),
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                child: SizedBox(
                  width: 80,
                  height: 80,
                  child: Image.network(benchmarkEntity.headimg),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Flexible(
                            child: DSText(
                              data: benchmarkEntity.name,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          ClipRRect(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(5)),
                            child: Container(
                                height: 15,
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color.fromARGB(255, 82, 182, 253),
                                      Color.fromARGB(255, 5, 69, 252)
                                    ],
                                  ),
                                ),
                                child: Center(
                                  child: Row(
                                    children: [
                                      const SizedBox(width: 3),
                                      DSText(
                                        data: benchmarkEntity.tagName,
                                        style: TextStyle(
                                          fontSize: 8,
                                          color: DSColors.white,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(width: 3),
                                    ],
                                  ),
                                )),
                          ),
                          const SizedBox(
                            width: 20,
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          Icons.whatshot,
                          color: DSColors.black9,
                          size: 10,
                        ),
                        DSText(
                          data: benchmarkEntity.hot.toString(),
                          style:
                              TextStyle(color: DSColors.black9, fontSize: 10),
                        ),
                        Icon(
                          Icons.location_on_outlined,
                          color: DSColors.black3,
                          size: 10,
                        ),
                        DSText(
                          data: LocationManager.locationInfo["city"] == null
                              ? ""
                              : Commons.getLocationDistance(
                                  lat: benchmarkEntity.lat,
                                  lng: benchmarkEntity.lng),
                          style:
                              TextStyle(color: DSColors.black9, fontSize: 10),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        DSText(
                            style:
                                TextStyle(color: DSColors.black9, fontSize: 10),
                            data:
                                "全国排名${benchmarkEntity.hotRankCountry.toInt()} 全国行业排名${benchmarkEntity.tagRankCountry.toInt()}"),
                        const SizedBox(width: 12),
                        if (benchmarkEntity.isLive == 1)
                          Image.asset(
                            "assets/images/card/icon_card_live@3x.png",
                            width: 15,
                            height: 15,
                          ),
                        const SizedBox(width: 5),
                        if (benchmarkEntity.isLive == 1)
                          Text(
                            "直播中",
                            style: context.t11
                                .copyWith(color: DSColors.main_color_blue),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
