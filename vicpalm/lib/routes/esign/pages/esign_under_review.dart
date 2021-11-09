import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/image/image.dart';

export 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';

@GetXRouteGetPage(name: EsignPageKeys.underreview)

///
class UnderReview extends StatelessWidget {
  ///

  UnderReview({Key? key}) : super(key: key);

  ///
  // const CorporateRanKings({Key? key}) : super(key: key);

  ///
  void initState() {}

  ///
  void dispose() {
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(title: Text("详情",
          style: TextStyle(
              color: CustomTheme.naviBarTitleColor, //设置字体颜色
              fontSize: CustomTheme.fontSize18,
              fontFamily: CustomTheme.fontFamily //设置字体大小ß
          ))),
      body: SingleChildScrollView(
        child: Container(
          height: 150,
          alignment: Alignment.center,
          margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            color: Colors.white,
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 10),
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(30)),
                  child: DSImage.asset(
                    'assets/images/e_sign/audit.png',
                    width: 50,
                    height: 50,
                    // fit: BoxFit.fitHeight,
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 10),
                child: const DSText(
                  data: "审核中",
                  style: TextStyle(fontSize: 16),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 10),
                child: const DSText(
                  data: "信息已提交正在审核，审核通过后即可签约",
                  style: TextStyle(fontSize: 14),
                ),
              )
            ],
          ),
        ),
      ),

    );
  }
}
