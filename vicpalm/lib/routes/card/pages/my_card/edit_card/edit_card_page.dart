import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/edit_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/choose_card_template_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic_info_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/business_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/festival_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/placard_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/video_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/edit_card_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/7/27 14:27
/// 说明: 编辑名片
@GetXRouteGetPage(
  name: CardPageKeys.editCard,
  binding: EditCardBinding,
)
class EditCardPage extends StatefulWidget {
  /// 构造函数
  const EditCardPage({Key? key}) : super(key: key);

  @override
  _EditCardPageState createState() => _EditCardPageState();
}

class _EditCardPageState extends State<EditCardPage> {
  /// 设置控制器
  final _editCardController = Get.find<EditCardController>();

  ///
  final _chooseCardTemplateController =
      Get.find<ChooseCardTemplateController>();

  /// 显示名片类型界面
  Widget handleShowView() {
    final info = _chooseCardTemplateController
        .cardTypeLists[_chooseCardTemplateController.currentIndex[0]];

    switch (info['type']) {
      case 'business':
        return const BusinessPartPage();
      case "festival":
        return const FestivalPartPage();
      case "video":
        return const VideoPartPage();
      case "placard":
        return const PlacardPartPage();
      default:
        return Container();
    }
  }

  /// 底部按钮展示
  Widget bottomBtnView() {
    final info = _chooseCardTemplateController
        .cardTypeLists[_chooseCardTemplateController.currentIndex[0]];

    if (info["type"] == "business" || info["type"] == "festival") {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: DSCommonStyles.spacingMd,
        ),
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  _editCardController.handleData().then((value) {
                    if (value) {
                      Get.back<dynamic>();
                      Get.back<dynamic>(result: "refresh");
                    }
                  });
                },
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "保存",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: DSCommonStyles.spacingMd,
            ),
            GestureDetector(
              onTap: () {
                _editCardController.handleData(type: "preview");
              },
              child: Container(
                height: 40,
                padding: EdgeInsets.symmetric(
                  horizontal: DSCommonStyles.spacingMd * 3,
                ),
                decoration: BoxDecoration(
                  color: DSColors.primaryColor.withAlpha(150),
                  borderRadius: BorderRadius.circular(100),
                ),
                alignment: Alignment.center,
                child: const Text(
                  "预览",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    } else if (info["type"] == "video" || info["type"] == "placard") {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: DSCommonStyles.spacingSm,
        ),
        child: DSButtonTheme(
          data: DSButtonThemeData(
            largeSizeHeight: 40,
            primaryTypeBackgroundColor: DSColors.blue,
            primaryTypeTextColor: DSColors.white,
          ),
          child: DSButton(
            type: DSButtonType.primary,
            size: DSButtonSize.large,
            text: "保存并预览",
            mainAxisSize: MainAxisSize.max,
            onPress: () async {
              _editCardController.handleData().then((value) {
                if (value) {
                  Get.back<dynamic>();
                  Get.back<dynamic>(result: "refresh");
                }
              });
            },
          ),
        ),
      );
    }

    return const SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      // titleLabel: "${info['title'] ?? ''}名片编辑",
      titleLabel: "名片编辑",
      backgroundColor: DSColors.white,
      titleStyle: TextStyle(
        color: DSColors.black,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      body: Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BasicInfoPartPage(),
                    handleShowView(),
                  ],
                ),
              ),
            ),
            bottomBtnView(),
          ],
        ),
      ),
    );
  }
}

// class EditCardPage extends GetView<EditCardController> {
//   /// 设置控制器
//   final _editCardController = Get.find<EditCardController>();
//
//   ///
//   final _chooseCardTemplateController =
//       Get.find<ChooseCardTemplateController>();
//
//   final info = _chooseCardTemplateController
//       .cardTypeLists[_chooseCardTemplateController.currentIndex[0]];
//
//   /// 显示名片类型界面
//   Widget handleShowView() {
//     switch (_editCardController.info['type']) {
//       case 'business':
//         return const BusinessPartPage();
//       case "festival":
//         return const FestivalPartPage();
//       case "video":
//         return const VideoPartPage();
//       case "placard":
//         return const PlacardPartPage();
//       default:
//         return Container();
//     }
//   }
//
//   /// 底部按钮展示
//   Widget bottomBtnView() {
//     if (_editCardController.info["type"] == "business" ||
//         _editCardController.info["type"] == "festival") {
//       return Padding(
//         padding: EdgeInsets.symmetric(
//           horizontal: DSCommonStyles.spacingMd,
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: GestureDetector(
//                 onTap: () async {
//                   _editCardController.handleData().then((value) {
//                     if (value) {
//                       Get.back<dynamic>();
//                       Get.back<dynamic>(result: "refresh");
//                     }
//                   });
//                 },
//                 child: Container(
//                   height: 40,
//                   decoration: BoxDecoration(
//                     color: DSColors.primaryColor,
//                     borderRadius: BorderRadius.circular(100),
//                   ),
//                   alignment: Alignment.center,
//                   child: const Text(
//                     "保存",
//                     style: TextStyle(
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(
//               width: DSCommonStyles.spacingMd,
//             ),
//             GestureDetector(
//               onTap: () {
//                 _editCardController.handleData(type: "preview");
//               },
//               child: Container(
//                 height: 40,
//                 padding: EdgeInsets.symmetric(
//                   horizontal: DSCommonStyles.spacingMd * 3,
//                 ),
//                 decoration: BoxDecoration(
//                   color: DSColors.primaryColor.withAlpha(150),
//                   borderRadius: BorderRadius.circular(100),
//                 ),
//                 alignment: Alignment.center,
//                 child: const Text(
//                   "预览",
//                   style: TextStyle(
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       );
//     } else if (_editCardController.info["type"] == "video" ||
//         _editCardController.info["type"] == "placard") {
//       return Padding(
//         padding: EdgeInsets.symmetric(
//           horizontal: DSCommonStyles.spacingSm,
//         ),
//         child: DSButtonTheme(
//           data: DSButtonThemeData(
//             largeSizeHeight: 40,
//             primaryTypeBackgroundColor: DSColors.blue,
//             primaryTypeTextColor: DSColors.white,
//           ),
//           child: DSButton(
//             type: DSButtonType.primary,
//             size: DSButtonSize.large,
//             text: "保存并预览",
//             mainAxisSize: MainAxisSize.max,
//             onPress: () async {
//               _editCardController.handleData().then((value) {
//                 if (value) {
//                   Get.back<dynamic>();
//                   Get.back<dynamic>(result: "refresh");
//                 }
//               });
//             },
//           ),
//         ),
//       );
//     }
//
//     return const SizedBox();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return PageWidget(
//       // titleLabel: "${info['title'] ?? ''}名片编辑",
//       titleLabel: "名片编辑",
//       backgroundColor: DSColors.white,
//       titleStyle: TextStyle(
//         color: DSColors.black,
//         fontSize: 16,
//         fontWeight: FontWeight.normal,
//       ),
//       body: Container(
//         padding: EdgeInsets.only(
//           bottom: MediaQuery.of(context).padding.bottom,
//         ),
//         child: Column(
//           children: [
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const BasicInfoPartPage(),
//                     handleShowView(),
//                   ],
//                 ),
//               ),
//             ),
//             bottomBtnView(),
//           ],
//         ),
//       ),
//     );
//   }
// }
