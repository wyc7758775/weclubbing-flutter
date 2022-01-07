import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:military_training/commons/styles/colors.dart';
import 'package:military_training/commons/styles/my_icon.dart';
import 'package:military_training/constants/app_config.dart';
import 'package:military_training/routes/registration_form/pages/soldier_registration.dart';
import 'package:military_training/widgets/navigator_ex.dart';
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
          getWaitHandle(),
          getAction(),
          getOtherService(),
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
                      /*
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

                       */
                    ],
                  ),
                  /*
                  Text(
                    "训练期限至2021-12-26",
                    style: TextStyle(color: DSColors.title, fontSize: 14),
                  )

                   */
                ],
              ))
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 44,
            padding: const EdgeInsets.only(left: 16, right: 12),
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(8)),
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  DSColors.white,
                  DSColors.color_fff0e3,
                  DSColors.color_f7d9c6,
                ],
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.star, size: 20),
                const SizedBox(width: 8),
                Text(
                  "初级教官",
                  style: TextStyle(color: DSColors.title, fontSize: 15),
                ),
                Expanded(child: Container()),
                Text(
                  "当前等级",
                  style: TextStyle(color: DSColors.title, fontSize: 13),
                ),
              ],
            ),
          ),
          Container(
            height: 76,
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.vertical(bottom: Radius.circular(8)),
              color: DSColors.white,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "8684.00",
                        style: TextStyle(
                            color: DSColors.title,
                            fontSize: 20,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "我的收益",
                        style:
                            TextStyle(color: DSColors.subTitle, fontSize: 13),
                      )
                    ],
                  ),
                ),
                InkWell(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "204.00",
                        style: TextStyle(
                            color: DSColors.title,
                            fontSize: 20,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "保证金",
                        style: TextStyle(
                          color: DSColors.subTitle,
                          fontSize: 13,
                        ),
                      )
                    ],
                  ),
                ),
                InkWell(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "1",
                        style: TextStyle(color: DSColors.title, fontSize: 20),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "我的银行卡",
                        style:
                            TextStyle(color: DSColors.subTitle, fontSize: 13),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget getWaitHandle() {
    return Container(
      margin: const EdgeInsets.only(top: 18, left: 12, right: 12),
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
                style: TextStyle(
                  color: DSColors.title,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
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
          const SizedBox(width: 9),
          Icon(
            MyIcon.icon_arrow_right,
            size: 15,
            color: DSColors.color_dadee2,
          )
        ],
      ),
    );
  }

  Widget getAction() {
    final titles = [
      {"title": "教官信息", "icon": ""},
      {"title": "学生考核", "icon": ""},
      {"title": "训练排期", "icon": ""},
      {"title": "承接任务", "icon": ""},
      {"title": "签到打卡", "icon": ""},
      {"title": "每日点评", "icon": ""},
      {"title": "协议合同", "icon": ""},
      {"title": "小助手", "icon": ""},
    ];

    final margin = (MediaQuery.of(context).size.width - 48 - 60 * 4) / 3;

    return Container(
      margin: const EdgeInsets.only(top: 12, left: 12, right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "我的服务",
                style: TextStyle(
                    color: DSColors.title,
                    fontSize: 17,
                    fontWeight: FontWeight.bold),
              )
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
              spacing: margin,
              runSpacing: 20,
              children: titles.asMap().keys.map((index) {
                return InkWell(
                  onTap: () {},
                  child: SizedBox(
                    width: 60,
                    child: Column(
                      children: [
                        const SizedBox(height: 5),
                        Text(
                          titles[index]["title"].toString(),
                          style: TextStyle(color: DSColors.title, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList()),
        ],
      ),
    );
  }

  Widget getOtherService() {
    return Container(
      margin: const EdgeInsets.only(top: 12, left: 12, right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: DSColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "其他服务",
            style: TextStyle(
                color: DSColors.title,
                fontSize: 17,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                  child: InkWell(
                onTap: toRegistration,
                child: AspectRatio(
                  aspectRatio: 16 / 6,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: DSColors.color_ebedf9),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "承训资质考核",
                          style: TextStyle(color: DSColors.title, fontSize: 13),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "填写报名表",
                          style:
                              TextStyle(color: DSColors.subTitle, fontSize: 13),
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
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: DSColors.color_faf7f2,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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

  void toRegistration() {
    const Navigator().pushRoute<dynamic>(context, const SoldierRegistration());
  }

  @override
  void detach() {}
}
