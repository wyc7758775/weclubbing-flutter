import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/edit_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/choose_card_template_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/edit_card_second_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/edit_card_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/7/27 14:49
/// 说明: 选择名片模板
@GetXRouteGetPage(
  name: CardPageKeys.chooseCardTemplate,
  binding: EditCardBinding,
)
class ChooseCardTemplatePage extends StatefulWidget {
  /// 构造
  const ChooseCardTemplatePage({Key? key}) : super(key: key);

  @override
  _ChooseCardTemplatePageState createState() => _ChooseCardTemplatePageState();
}

class _ChooseCardTemplatePageState extends State<ChooseCardTemplatePage> {
  ///
  final _chooseCardTemplateController =
      Get.find<ChooseCardTemplateController>();

  /// 当前下标
  final currentIndex = 0.obs;

  /// 遮罩
  Widget maskView() {
    return Container(
      color: Colors.black.withAlpha(80),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(100),
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  /// 上传模板
  Widget uploadTemplateView({IconData? icon = Icons.add, String? text}) {
    return Container(
      width: 104,
      height: 104,
      decoration: BoxDecoration(
        color: DSColors.blue.withOpacity(0.2),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 30,
            color: DSColors.blue,
          ),
          Text(
            text ?? '',
            style: TextStyle(
              color: DSColors.blue,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  /// 商务名片
  Widget businessCardView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleView(
          text: "商务名片",
          onTap: () => handleJumpEdit(jumpType: CardType.business),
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
                              child: GestureDetector(
                                onTap: () {
                                  _chooseCardTemplateController
                                      .handleBgTap([0, index]);
                                },
                                child: _chooseCardTemplateController
                                        .currentIndex
                                        .toString()
                                        .contains([0, index].toString())
                                    ? maskView()
                                    : Container(
                                        color: Colors.white.withAlpha(0),
                                      ),
                              ),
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

  /// 贺卡名片
  Widget festivalCardView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleView(
          text: "贺卡名片",
          onTap: () => handleJumpEdit(jumpType: CardType.festival),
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
                            child: GestureDetector(
                              onTap: () {
                                _chooseCardTemplateController
                                    .handleBgTap([1, index]);
                              },
                              child: _chooseCardTemplateController.currentIndex
                                      .toString()
                                      .contains([1, index].toString())
                                  ? maskView()
                                  : Container(
                                      color: Colors.white.withAlpha(0),
                                    ),
                            ),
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

  /// 视频名片
  Widget videoCardView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleView(
          text: "视频名片",
          onTap: () => handleJumpEdit(jumpType: CardType.video),
        ),
        DSTouchable(
          onPress: () {
            _chooseCardTemplateController.handleBgTap([3, 0]);
          },
          child: uploadTemplateView(text: "请上传视频"),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(
            vertical: 16,
          ),
          child: Text(
            "视频长度不能小于5秒或者大于5分钟",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }

  /// 海报名片
  Widget placardCardView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleView(
          text: "海报名片",
          onTap: () => handleJumpEdit(jumpType: CardType.placard),
        ),
        DSTouchable(
          onPress: () {
            _chooseCardTemplateController.handleBgTap([2, 0]);
          },
          child: uploadTemplateView(text: "请上传海报"),
        )
      ],
    );
  }

  ///
  void handleJumpEdit({CardType jumpType = CardType.business}) {
    switch (jumpType) {
      case CardType.business:
        Get.toNamed<dynamic>(
          CardPageKeys.editCard,
          arguments: {"title": "商务", "type": "business"},
        );
        return;
      case CardType.festival:
        Get.toNamed<dynamic>(
          CardPageKeys.editCard,
          arguments: {"title": "贺卡", "type": "festival"},
        );
        return;
      case CardType.placard:
        Get.toNamed<dynamic>(
          CardPageKeys.editCard,
          arguments: {"title": "海报", "type": "placard"},
        );
        return;
      case CardType.video:
        Get.toNamed<dynamic>(
          CardPageKeys.editCard,
          arguments: {"title": "视频", "type": "video"},
        );
        return;
      default:
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "选择名片模板",
      backgroundColor: DSColors.white,
      // resizeToAvoidBottomInset: false,
      action: [
        IconButton(
          icon: const Icon(Icons.repeat),
          onPressed: () {
            if (currentIndex.value == 0) {
              currentIndex(1);
            } else if (currentIndex.value == 1) {
              currentIndex(0);
            }
          },
        ),
        // IconButton(
        //   icon: const Icon(Icons.repeat),
        //   padding: EdgeInsets.zero,
        //   onPressed: () {
        //     Get.toNamed<dynamic>(UserPageKeys.applyPromote);
        //   },
        // ),
      ],
      body: Obx(() {
        return currentIndex.value == 0
            ? Container(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).padding.bottom),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      businessCardView(),
                      festivalCardView(),
                      placardCardView(),
                      videoCardView(),
                    ],
                  ),
                ),
              )
            : const EditCardSecondPage();
      }),
    );
  }
}
