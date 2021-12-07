import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/pages/merchant_details.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_document.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_elite.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_header.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_intro.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_project_list.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_project_map.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_sign_in_live.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_source.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/controllers/real_estate_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 房地产
class EstateDetails extends StatefulWidget {
  ///
  const EstateDetails(
      {Key? key, required this.merchantInfo, required this.helper})
      : super(key: key);

  ///
  final CompanyInfo merchantInfo;

  ///
  final MerchantDetailsHelper helper;

  @override
  _EstateDetailsState createState() => _EstateDetailsState();
}

class _EstateDetailsState extends State<EstateDetails> {
  late String merchantCode;

  late CompanyInfo merchantInfo;

  final offsetA = const Offset(15, kToolbarHeight + 100).obs;

  final estateController = Get.find<RealEstateController>();

  @override
  void initState() {
    super.initState();
    merchantCode = widget.merchantInfo.merchant!.code!;
    merchantInfo = widget.merchantInfo;

    estateController.getEstates(storeCode: merchantCode).then((projectList) {
      if ((projectList.xList ?? []).isNotEmpty) {
        widget.helper.estateList(projectList.xList!);
        widget.helper.changeProjectIndex(0);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Stack(
        children: [
          Container(
            padding: EdgeInsets.only(
                bottom: MediaQueryData.fromWindow(window).padding.bottom),
            child: NestedScrollView(
              headerSliverBuilder:
                  (BuildContext context, bool innerBoxIsScrolled) {
                return [
                  /// 头
                  MerchantHeader(
                      merchantInfo: merchantInfo, helper: widget.helper),

                  SliverToBoxAdapter(
                      child: MerchantIntro(merchantInfo: merchantInfo)),

                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: MerchantSignInLive(merchantInfo: merchantInfo),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: MerchantElite(merchantInfo: merchantInfo),
                  ),
                  SliverToBoxAdapter(
                    child: MerchantSource(
                      merchantInfo: merchantInfo,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: MerchantProjectList(
                      helper: widget.helper,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: MerchantProjectMap(
                      helper: widget.helper,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: getGoodsList(),
                  ),
                  SliverToBoxAdapter(
                    child: MerchantDocument(merchantInfo: merchantInfo),
                  ),
                ];
              },
              body: getNewsView(),
            ),
          ),
          Positioned(
            left: offsetA.value.dx,
            top: offsetA.value.dy,
            child: Draggable(
                childWhenDragging: Container(),
                feedback: Material(
                  color: Colors.transparent,
                  child: Image.asset(
                    "assets/images/merchant/icon_merchant_call.png",
                    width: 44,
                    height: 44,
                  ),
                ),
                child: DSTouchable(
                  child: Image.asset(
                    "assets/images/merchant/icon_merchant_call.png",
                    width: 44,
                    height: 44,
                  ),
                ),
                onDraggableCanceled: (Velocity velocity, Offset offset) {
                  double x;
                  double y;
                  if (offset.dx > MediaQuery.of(context).size.width / 2) {
                    x = MediaQuery.of(context).size.width - 44 - 15;
                  } else {
                    x = 15;
                  }

                  double bottomRes = MediaQuery.of(context).size.height -
                      MediaQuery.of(context).padding.bottom -
                      44;

                  if (offset.dy < MediaQuery.of(context).size.height / 2) {
                    if (offset.dy < MediaQuery.of(context).padding.top) {
                      y = MediaQuery.of(context).padding.top + 44;
                    } else {
                      y = offset.dy;
                    }
                  } else {
                    if (offset.dy > bottomRes) {
                      y = bottomRes;
                    } else {
                      y = offset.dy;
                    }
                  }

                  offsetA(Offset(x, y));

                  // setState(() {});
                }),
          )
        ],
      );
    });
  }

  Widget getNewsView() {
    return NewsTabView(
      typeList: const [],
      merchantCode: merchantCode,
      helper: widget.helper,
      onCreateTabController: (controller) {},
    );
  }

  /// 商品列表
  Widget getGoodsList() {
    return DSTouchable(
      child: Container(
        margin: const EdgeInsets.only(left: 12, right: 12, top: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: DSColors.white,
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: DSColors.color_F2),
              child: Center(
                child: Image.asset(
                  "assets/images/merchant/icon_merchant_go.png",
                  width: 28,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "商品列表",
                  style: TextStyle(fontSize: 14, color: DSColors.primaryColor),
                ),
                const SizedBox(
                  height: 6,
                ),
                Text(
                  "快来看看有没有你喜欢的",
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                ),
              ],
            )),
            Icon(
              Icons.keyboard_arrow_right,
              size: 20,
              color: DSColors.black9,
            )
          ],
        ),
      ),
    );
  }

  /// 最新资讯标题
  Widget getNewsListTitle() {
    return Container(
      margin: const EdgeInsets.only(left: 12, right: 12, top: 12, bottom: 12),
      child: Text(
        "动态",
        style: TextStyle(
          color: DSColors.black,
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
