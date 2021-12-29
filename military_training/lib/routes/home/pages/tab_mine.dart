import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:military_training/commons/styles/colors.dart';
import 'package:military_training/commons/styles/my_icon.dart';
import 'package:military_training/constants/app_config.dart';
import 'package:military_training/widgets/page_widget.dart';

/// 我的
class TabMine extends StatefulWidget {
  ///
  const TabMine({Key? key}) : super(key: key);

  @override
  _TabMineState createState() => _TabMineState();
}

class _TabMineState extends State<TabMine> with KeepAliveParentDataMixin {
  @override
  bool get keptAlive => true;

  @override
  Widget build(BuildContext context) {
    return PageWidget(showAppBar: false, body: getContent());
  }

  Widget getContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          getHeader(),
          getAction(),
        ],
      ),
    );
  }

  Widget getHeader() {
    return Container(
      padding: EdgeInsets.only(
          top: MediaQueryData.fromWindow(window).padding.top,
          left: 12,
          right: 12),
      decoration: const BoxDecoration(
        // gradient: LinearGradient(
        //   begin: Alignment.topCenter,
        //   end: Alignment.bottomCenter,
        //   colors: [
        //     DSColors.red1,
        //     DSColors.f8,
        //   ],
        // ),
        image: DecorationImage(
            image: AssetImage("assets/images/icon_mine_header.png"),
            fit: BoxFit.fill),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 44,
            child: Text(
              "我的",
              style: TextStyle(color: DSColors.title, fontSize: 17),
            ),
          ),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.network(
                  AppConfig.squareImage,
                  width: 54,
                  height: 54,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "Hi，李教官",
                        style: TextStyle(
                            color: DSColors.title,
                            fontSize: 20,
                            fontWeight: FontWeight.bold),
                      ),
                      Expanded(child: Container()),
                      InkWell(
                        child: Row(
                          children: [
                            const Icon(
                              MyIcon.icon_switch_status,
                              size: 18,
                            ),
                            const SizedBox(width: 3),
                            Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: Text(
                                "切换身份",
                                style: TextStyle(
                                    color: DSColors.subTitle, fontSize: 13),
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  Text(
                    "训练期限至2021-12-26",
                    style: TextStyle(color: DSColors.title, fontSize: 14),
                  )
                ],
              ))
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              InkWell(
                child: Column(
                  children: [
                    Text(
                      "8684.00",
                      style: TextStyle(
                          color: DSColors.title,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "我的收益",
                      style: TextStyle(color: DSColors.subTitle, fontSize: 13),
                    )
                  ],
                ),
              ),
              InkWell(
                child: Column(
                  children: [
                    Text(
                      "204.00",
                      style: TextStyle(
                          color: DSColors.title,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "保证金",
                      style: TextStyle(
                          color: DSColors.subTitle,
                          fontSize: 13,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              ),
              InkWell(
                child: Column(
                  children: [
                    Text(
                      "1",
                      style: TextStyle(color: DSColors.title, fontSize: 20),
                    ),
                    Text(
                      "我的银行卡",
                      style: TextStyle(color: DSColors.subTitle, fontSize: 13),
                    )
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: DSColors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Image.asset(
                  "assets/images/icon_wait_handle.png",
                  width: 48,
                  height: 48,
                ),
                const SizedBox(width: 8),
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "待处理",
                      style: TextStyle(color: DSColors.title, fontSize: 17),
                    ),
                    Text(
                      "您还有3条待处理信息",
                      style: TextStyle(color: DSColors.subTitle, fontSize: 13),
                    )
                  ],
                )),
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: DSColors.primaryColor,
                  ),
                ),
                const SizedBox(width: 2),
                Icon(
                  MyIcon.icon_arrow_right,
                  size: 15,
                  color: DSColors.describe,
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget getAction() {
    final titles = [
      {"title": "训练排期", "icon": ""},
      {"title": "承接任务", "icon": ""},
      {"title": "学生考核", "icon": ""},
      {"title": "报名考证", "icon": ""},
    ];
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: titles.asMap().keys.map((index) {
              return Column(
                children: [
                  const SizedBox(height: 5),
                  Text(
                    titles[index]["title"].toString(),
                    style: TextStyle(color: DSColors.title, fontSize: 13),
                  ),
                ],
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                  child: InkWell(
                child: AspectRatio(
                  aspectRatio: 16 / 6,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "我的日志",
                          style: TextStyle(color: DSColors.title, fontSize: 13),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "16",
                          style: TextStyle(color: DSColors.title, fontSize: 17),
                        )
                      ],
                    ),
                  ),
                ),
              )),
              const SizedBox(width: 10),
              Expanded(
                  child: InkWell(
                child: AspectRatio(
                  aspectRatio: 16 / 6,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "资质年审",
                          style: TextStyle(color: DSColors.title, fontSize: 13),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "待评审",
                          style:
                              TextStyle(color: DSColors.subTitle, fontSize: 13),
                        )
                      ],
                    ),
                  ),
                ),
              )),
            ],
          )
        ],
      ),
    );
  }

  @override
  void detach() {}
}
