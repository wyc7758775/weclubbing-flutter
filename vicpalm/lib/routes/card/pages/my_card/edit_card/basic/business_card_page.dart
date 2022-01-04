import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/choose_card_template_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/mask_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/12/30 15:58
/// 说明: 商务名片皮肤样式
class BusinessCardPage extends StatelessWidget {
  ///
  final _chooseCardTemplateController =
      Get.find<ChooseCardTemplateController>();

  ///
  BusinessCardPage({
    this.title,
    Key? key,
  }) : super(key: key);

  /// 标题
  final String? title;

  ///
  Widget handleMaskView({
    int index = 0,
  }) {
    var isShow = false;

    final versionIndex = _chooseCardTemplateController.versionIndex.value;

    isShow = _chooseCardTemplateController.currentIndex
        .toString()
        .contains([0, index].toString());

    // if (versionIndex == 0) {
    //   isShow = _chooseCardTemplateController.currentIndex
    //       .toString()
    //       .contains([0, index].toString());
    // } else if (versionIndex == 1) {
    //   isShow = _chooseCardTemplateController.businessIndex == index;
    // }

    return GestureDetector(
      onTap: () {
        _chooseCardTemplateController.handleBgTap([0, index]);
        // if (versionIndex == 0) {
        //   _chooseCardTemplateController.handleBgTap([0, index]);
        // } else if (versionIndex == 1) {
        //   _chooseCardTemplateController.businessIndex = index;
        // }
      },
      child: isShow
          ? const MaskPage()
          : Container(
              color: Colors.white.withAlpha(0),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleView(
          text: title ?? "商务名片",
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Obx(() {
            return Wrap(
              runSpacing: 16,
              alignment: WrapAlignment.spaceBetween,
              children: (_chooseCardTemplateController
                              .businessAndFestivalBgImg["businessBg"] ??
                          [])
                      .isNotEmpty
                  ? _chooseCardTemplateController
                      .businessAndFestivalBgImg["businessBg"]!
                      .asMap()
                      .keys
                      .map((index) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: Stack(
                          children: [
                            // Image.network(
                            //   _chooseCardTemplateController
                            //           .businessAndFestivalBgImg['businessBg']![
                            //       index]["clerkskin"]!,
                            //   width:
                            //       (MediaQuery.of(context).size.width - 16 * 3) /
                            //           2,
                            //   height: 100,
                            //   fit: BoxFit.fill,
                            // ),
                            DSImage.network(
                              _chooseCardTemplateController
                                      .businessAndFestivalBgImg['businessBg']![
                                  index]["clerkskin"]!,
                              width:
                                  (MediaQuery.of(context).size.width - 16 * 3) /
                                      2,
                              height: 100,
                              fit: BoxFit.fill,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            Positioned(
                              top: 0,
                              left: 0,
                              right: 0,
                              bottom: 0,
                              child: handleMaskView(index: index),
                            ),
                            // if (false)
                            const Positioned(
                              bottom: 0,
                              right: 0,
                              child: HintPage(),
                            ),
                            if (false)
                              const Positioned(
                                top: 0,
                                left: 0,
                                right: 0,
                                bottom: 0,
                                child: LockPage(),
                              ),
                          ],
                        ),
                      );
                    }).toList()
                  : [
                      Container(),
                    ],
            );
          }),
        ),
      ],
    );
  }
}
