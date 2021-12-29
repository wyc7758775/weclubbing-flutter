import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic_info_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/business_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/festival_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/placard_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/video_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/12/27 17:35
/// 说明: 第二版名片编辑
class EditCardSecondPage extends StatefulWidget {
  /// 第二版名片编辑
  const EditCardSecondPage({Key? key}) : super(key: key);

  @override
  _EditCardSecondPageState createState() => _EditCardSecondPageState();
}

class _EditCardSecondPageState extends State<EditCardSecondPage> {
  /// 名片类型
  final cardTypeList = [
    "商务名片",
    "贺卡名片",
    "海报名片",
    "视频名片",
  ];

  /// 按钮类型
  var btnTypeList = <String>[];

  /// 当前下标
  final currentIndex = 0.obs;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  /// 标签item
  Widget cardTypeItem({
    String text = "",
    bool isShow = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.wbSize.s18,
      ),
      height: context.wbSize.copyWith(s2: 44).s2,
      // color: CardCommon.randomColor(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: isShow
                ? context.t15.color_primary(context)
                : context.t15.color_27292b(context),
          ),
          SizedBox(
            height: context.wbSize.s4,
          ),
          Container(
            width: 20,
            height: 3,
            decoration: BoxDecoration(
              color: isShow ? context.color_primary : Colors.transparent,
              borderRadius: BorderRadius.circular(context.wbSize.s2),
            ),
          ),
        ],
      ),
    );
  }

  /// 按钮item
  Widget btnItemView({
    String text = "",
    int index = 0,
    int length = 0,
    Function()? onTap,
  }) {
    return Expanded(
      child: DSTouchable(
        onPress: onTap,
        child: Container(
          height: context.wbSize.copyWith(s2: 34).s2,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: length > 1 && index == 0
                ? context.color_5abdff
                : context.color_primary,
            borderRadius: BorderRadius.only(
              topLeft: index == 0
                  ? Radius.circular(context.wbSize.s18)
                  : Radius.zero,
              bottomLeft: index == 0
                  ? Radius.circular(context.wbSize.s18)
                  : Radius.zero,
              topRight: index == btnTypeList.length - 1
                  ? Radius.circular(context.wbSize.s18)
                  : Radius.zero,
              bottomRight: index == btnTypeList.length - 1
                  ? Radius.circular(context.wbSize.s18)
                  : Radius.zero,
            ),
          ),
          child: Text(
            text,
            style: context.t15.color_ffffff(context),
          ),
        ),
      ),
    );
  }

  /// 按钮视图
  Widget btnView() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.wbSize.s12,
        vertical: context.wbSize.s8,
      ),
      child: Row(
        children: List.generate(btnTypeList.length, (i) {
          return btnItemView(
            text: btnTypeList[i],
            index: i,
            length: btnTypeList.length,
            onTap: () {
              if (btnTypeList.length > 1) {
                if (i == 0) {
                  handlePreview();
                } else if (i == 1) {
                  handleSubmit();
                }
              } else {
                handleSubmit();
              }
            },
          );
        }),
      ),
    );
  }

  /// 显示名片类型界面
  Widget handleShowView({int? index}) {
    switch (index) {
      case 0:
        return const BusinessPartPage();
      case 1:
        return const FestivalPartPage();
      case 2:
        return const PlacardPartPage();
      case 3:
        return const VideoPartPage();
      default:
        return Container();
    }
  }

  /// 处理预览
  void handlePreview() {
    print('print 19:39: 处理预览}');
  }

  /// 处理保存
  void handleSubmit() {
    print('print 19:39: 处理保存}');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      child: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(cardTypeList.length, (index) {
                return Obx(() {
                  return DSTouchable(
                    onPress: () {
                      currentIndex(index);
                    },
                    child: cardTypeItem(
                      text: cardTypeList[index],
                      isShow: index == currentIndex.value,
                    ),
                  );
                });
              }),
            ),
          ),
          Expanded(
            child: Obx(() {
              btnTypeList = ["预览", "保存"];
              if (currentIndex.value > 1) {
                btnTypeList = ["保存并预览"];
              }
              return IndexedStack(
                index: currentIndex.value,
                children: List.generate(cardTypeList.length, (index) {
                  return Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            // height: MediaQuery.of(context).size.height,
                            // color: CardCommon.randomColor(),
                            child: Column(
                              children: [
                                const BasicInfoPartPage(),
                                handleShowView(index: currentIndex.value),
                              ],
                            ),
                          ),
                        ),
                      ),
                      btnView(),
                    ],
                  );
                }),
              );
            }),
          ),
        ],
      ),
    );
  }
}
