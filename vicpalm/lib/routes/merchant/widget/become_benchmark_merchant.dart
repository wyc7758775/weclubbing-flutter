import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/benchmark_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';

@GetXRouteGetPage(name: CompanyPageKeys.becomeBenchmarkMerchant)

/// 成为标杆商家
class BecomeBenchmarkMerchant extends StatelessWidget {
  ///
  const BecomeBenchmarkMerchant({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      showAppBar: false,
      body: SingleChildScrollView(
        primary: false,
        child: Stack(
          children: [
            DSImage.asset(
              "assets/images/mainhome/recommend_merchant_example1.png",
            ),
            Positioned(
              top: 40,
              left: 12,
              child: DSTouchable(
                onPress: () {
                  Get.back<dynamic>();
                },
                child: SizedBox(
                    width: 50,
                    height: 50,
                    child: Icon(Icons.arrow_back_ios, color: DSColors.white)),
              ),
            ),
            // 第一步 870  第二步 2097    图高度 2757
            Positioned(
              top: (1030 / 2757) * MediaQuery.of(context).size.height,
              right: 36.0,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6.0, vertical: 3.0),
                decoration: BoxDecoration(
                  color: DSColors.main_color_blue,
                  borderRadius: BorderRadius.circular(24.0),
                ),
                child: Text("企业续费", style: context.t14.color_white(context)),
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * (2420 / 2757),
              right: 36.0,
              child: Container(
                alignment: Alignment.center,
                padding:
                    const EdgeInsets.symmetric(horizontal: 6.0, vertical: 3.0),
                decoration: BoxDecoration(
                  color: DSColors.main_color_blue,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Text("去购买", style: context.t14.color_white(context)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
