import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// create by 韦斌 on 2021/7/30 14:24
/// 说明: 海报名片详情页
@GetXRouteGetPage(name: CardPageKeys.placard)
class PlacardPage extends StatefulWidget {
  const PlacardPage({Key? key}) : super(key: key);

  @override
  _PlacardPageState createState() => _PlacardPageState();
}

class _PlacardPageState extends State<PlacardPage> {
  Widget peopleView() {
    return Flexible(
      child: Container(
        color: Colors.red,
        height: 30,
        child: Flow(
          delegate: SimpleFlowDelegate(),
          children: List.generate(
            8,
            (index) {
              if (index == 7) {
                return Container(
                  margin: const EdgeInsets.only(
                    left: 50,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                    color: DSColors.black.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DSText(
                        data: "已有6565人浏览",
                        style: TextStyle(
                          color: DSColors.white,
                        ),
                      ),
                    ],
                  ),
                );
              }
              if (index == 6) {
                return Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: DSColors.color_9E,
                    border: Border.all(
                      color: DSColors.white,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Icon(
                    Icons.more_horiz,
                    color: DSColors.white,
                  ),
                );
              }
              return Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: DSColors.white,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: Image.network(
                    CardCommon.imgUrlTwo,
                    width: 26,
                    height: 26,
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  /// icon点击处理栏
  Widget iconView() {
    final List<IconData> iconList = [
      Icons.contact_phone_sharp,
      Icons.smartphone_sharp,
      Icons.screen_share_rounded,
      Icons.shopping_bag_outlined,
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: iconList.asMap().keys.map((index) {
        return DSTouchable(
          onPress: () {
            if (index == 0) {
              // handleOnPressFlip();
            } else if (index == 1) {
              // handlePhonePanel();
            } else if (index == 2) {
              // handleSharingPanelView();
            } else if (index == 3) {
              // handleShoppingPanel();
            }
          },
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
            child: Icon(
              iconList[index],
              color: Colors.white,
            ),
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("海报名片"),
      ),
      body: Container(
        color: Colors.blue,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            peopleView(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 300,
                  height: 100,
                  color: Colors.orange,
                ),
                Container(
                  width: 300,
                  height: 100,
                  color: Colors.red,
                ),
                Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQueryData.fromWindow(window).padding.bottom,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Flexible(
                        flex: 1,
                        child: Icon(
                          Icons.padding,
                          size: 50,
                        ),
                      ),
                      Flexible(
                        flex: 2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Icon(Icons.padding),
                            Icon(Icons.padding),
                            Icon(Icons.padding),
                            Icon(Icons.padding),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SimpleFlowDelegate extends FlowDelegate {
  @override
  void paintChildren(FlowPaintingContext context) {
    for (int i = 0; i < context.childCount; ++i) {
      context.paintChild(
        i,
        transform: Matrix4.translationValues(i * 20.0, 0, 0),
      );
    }
  }

  @override
  bool shouldRepaint(SimpleFlowDelegate oldDelegate) {
    return false;
  }
}
