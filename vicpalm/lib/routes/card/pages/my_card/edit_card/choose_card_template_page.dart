import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/7/27 14:49
/// 说明: 选择名片模板
@GetXRouteGetPage(name: CardPageKeys.chooseCardTemplate)
class ChooseCardTemplatePage extends StatefulWidget {
  /// 构造
  const ChooseCardTemplatePage({Key? key}) : super(key: key);

  @override
  _ChooseCardTemplatePageState createState() => _ChooseCardTemplatePageState();
}

class _ChooseCardTemplatePageState extends State<ChooseCardTemplatePage> {
  List<String> businessCardList = [
    CardCommon.imgUrlOne,
    CardCommon.imgUrlTwo,
    CardCommon.imgUrlOne,
    CardCommon.imgUrlTwo,
    CardCommon.imgUrlOne,
    CardCommon.imgUrlTwo,
    CardCommon.imgUrlOne,
  ];

  List<String> festivalCardList = [
    CardCommon.imgUrlOne,
    CardCommon.imgUrlTwo,
    CardCommon.imgUrlOne,
    CardCommon.imgUrlTwo,
    CardCommon.imgUrlOne,
    CardCommon.imgUrlTwo,
  ];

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
          DSText(
            data: text,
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
          onTap: () {
            Get.toNamed<dynamic>(
              CardPageKeys.editCard,
              arguments: {"title": "商务", "type": "business"},
            );
          },
          padding: const EdgeInsets.symmetric(
            vertical: 16,
          ),
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Wrap(
            runSpacing: 16,
            alignment: WrapAlignment.spaceBetween,
            children: businessCardList.asMap().keys.map((index) {
              return Image.network(
                businessCardList[index],
                width: (MediaQuery.of(context).size.width - 16 * 3) / 2,
                height: 100,
                fit: BoxFit.fill,
              );
            }).toList(),
          ),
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
          onTap: () {
            Get.toNamed<dynamic>(
              CardPageKeys.editCard,
              arguments: {"title": "贺卡", "type": "festival"},
            );
          },
          padding: const EdgeInsets.symmetric(
            vertical: 16,
          ),
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Wrap(
            runSpacing: 16,
            alignment: WrapAlignment.spaceBetween,
            children: festivalCardList.asMap().keys.map((index) {
              return Image.network(
                festivalCardList[index],
                width: (MediaQuery.of(context).size.width - 16 * 3) / 3,
                height: (MediaQuery.of(context).size.width - 16 * 3) / 3,
                fit: BoxFit.fill,
              );
            }).toList(),
          ),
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
          onTap: () {
            Get.toNamed<dynamic>(
              CardPageKeys.editCard,
              arguments: {"title": "视频", "type": "video"},
            );
          },
          padding: const EdgeInsets.symmetric(
            vertical: 16,
          ),
        ),
        DSTouchable(
          // onPress: () {
          //   Get.toNamed<dynamic>(
          //     CardPageKeys.editCard,
          //     arguments: {"title": "视频", "type": "video"},
          //   );
          // },
          child: uploadTemplateView(text: "请上传视频"),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(
            vertical: 16,
          ),
          child: DSText(
            data: "视频长度不能小于5秒或者大于5分钟",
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
          onTap: () {
            Get.toNamed<dynamic>(
              CardPageKeys.editCard,
              arguments: {"title": "海报", "type": "placard"},
            );
          },
          padding: const EdgeInsets.symmetric(
            vertical: 16,
          ),
        ),
        DSTouchable(
          // onPress: () {
          //   Get.toNamed<dynamic>(
          //     CardPageKeys.editCard,
          //     arguments: {"title": "海报", "type": "placard"},
          //   );
          // },
          child: uploadTemplateView(text: "请上传海报"),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "选择名片模板",
      leadingColor: Colors.black,
      appBarColor: DSColors.white,
      backgroundColor: DSColors.white,
      titleStyle: TextStyle(
        color: DSColors.black,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      body: SingleChildScrollView(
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
    );
  }
}
