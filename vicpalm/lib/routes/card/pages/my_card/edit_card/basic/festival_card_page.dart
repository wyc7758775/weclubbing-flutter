import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/choose_card_template_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/mask_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/12/30 16:01
/// 说明: 贺卡名片皮肤样式
class FestivalCardPage extends StatelessWidget {
  ///
  final _chooseCardTemplateController =
      Get.find<ChooseCardTemplateController>();

  ///
  FestivalCardPage({
    this.title,
    Key? key,
  }) : super(key: key);

  /// 标题
  final String? title;

  /// 处理遮罩
  Widget handleMaskView({
    int index = 0,
  }) {
    var isShow = false;

    final versionIndex = _chooseCardTemplateController.versionIndex.value;

    isShow = _chooseCardTemplateController.currentIndex
        .toString()
        .contains([1, index].toString());

    // if (versionIndex == 0) {
    //   isShow = _chooseCardTemplateController.currentIndex
    //       .toString()
    //       .contains([1, index].toString());
    // } else if (versionIndex == 1) {
    //   isShow = _chooseCardTemplateController.festivalIndex == index;
    // }

    return GestureDetector(
      onTap: () {
        _chooseCardTemplateController.handleBgTap([1, index]);
        // if (versionIndex == 0) {
        //   _chooseCardTemplateController.handleBgTap([1, index]);
        // } else if (versionIndex == 1) {
        //   _chooseCardTemplateController.festivalIndex = index;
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
          text: title ?? "贺卡名片",
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Obx(() {
            return Wrap(
              runSpacing: 16,
              alignment: WrapAlignment.spaceBetween,
              children: (_chooseCardTemplateController
                              .businessAndFestivalBgImg["festivalBg"] ??
                          [])
                      .isNotEmpty
                  ? _chooseCardTemplateController
                      .businessAndFestivalBgImg["festivalBg"]!
                      .asMap()
                      .keys
                      .map((index) {
                      return Stack(
                        children: [
                          // Image.network(
                          //   _chooseCardTemplateController
                          //           .businessAndFestivalBgImg['festivalBg']![
                          //       index]["imgUrl"]!,
                          //   width:
                          //       (MediaQuery.of(context).size.width - 16 * 3) /
                          //           3,
                          //   height:
                          //       (MediaQuery.of(context).size.width - 16 * 3) /
                          //           3,
                          //   fit: BoxFit.fill,
                          // ),
                          DSImage.network(
                            _chooseCardTemplateController
                                    .businessAndFestivalBgImg['festivalBg']![
                                index]["imgUrl"]!,
                            width:
                                (MediaQuery.of(context).size.width - 16 * 3) /
                                    3,
                            height:
                                (MediaQuery.of(context).size.width - 16 * 3) /
                                    3,
                            fit: BoxFit.fill,
                          ),
                          Positioned(
                            top: 0,
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: handleMaskView(index: index),
                          ),
                        ],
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
