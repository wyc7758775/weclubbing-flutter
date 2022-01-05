import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/edit_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/choose_card_template_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/business_card_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/festival_card_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/edit_card_second_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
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

  /// 视频名片
  Widget videoCardView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleView(
          text: "视频名片",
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
            final versionIndex =
                _chooseCardTemplateController.versionIndex.value;
            if (versionIndex == 0) {
              _chooseCardTemplateController.versionIndex(1);
            } else if (versionIndex == 1) {
              _chooseCardTemplateController.versionIndex(0);
            }
          },
        ),
      ],
      body: Obx(() {
        final versionIndex = _chooseCardTemplateController.versionIndex.value;
        if (versionIndex == 0) {
          return Container(
            padding:
                EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BusinessCardPage(),
                  FestivalCardPage(),
                  placardCardView(),
                  videoCardView(),
                ],
              ),
            ),
          );
        } else if (versionIndex == 1) {
          return const EditCardSecondPage();
        }

        return Text(versionIndex.toString());
      }),
    );
  }
}
