import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:dash_painter/dash_decoration.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/8/5 15:33
/// 说明: 基础组件-分享名片
class ShareCardPage extends StatelessWidget {
  /// 头像
  final String? headimg;

  /// 名字
  final String? name;

  /// 职位
  final String? position;

  /// 电话
  final String? phone;

  /// 微信
  final String? wx;

  ///公司名字
  final String? merchantName;

  /// 公司地址
  final String? merchantAddr;

  /// 提示文字
  final String? sharePromptText;

  /// 点击电话按钮回调
  final Function? onPhonePress;

  /// 点击分享回调
  final Function? onShareCard;

  /// 构造函数
  const ShareCardPage({
    Key? key,
    this.headimg,
    this.name,
    this.position,
    this.phone,
    this.wx,
    this.merchantName,
    this.merchantAddr,
    this.sharePromptText = "分享名片",
    this.onPhonePress,
    this.onShareCard,
  }) : super(key: key);

  ///
  Widget listView({String? text}) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: DSText(
        data: text,
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
        style: TextStyle(
          color: DSColors.white,
          fontSize: 12,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: DSColors.primaryColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.all(16),

              // width: MediaQuery.of(context).size.width,
              // // height: 100,
              // decoration: BoxDecoration(
              //   color: DSColors.primaryColor,
              //   borderRadius: BorderRadius.circular(10),
              // ),
              decoration: DashDecoration(
                pointWidth: 2,
                step: 5,
                // pointCount: 1,
                // color: Colors.white,
                radius: const Radius.circular(10),
                gradient: const SweepGradient(colors: [
                  Colors.white,
                  // Colors.red,
                  // Colors.yellow,
                  Colors.white,
                ]),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            width: 2,
                            color: DSColors.white,
                          ),
                          image: DecorationImage(
                            image: NetworkImage(
                              headimg ?? "",
                            ),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.only(
                            left: 10,
                            right: 10,
                          ),
                          height: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DSText(
                                data: name ?? "名字",
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: DSColors.white,
                                ),
                              ),
                              DSText(
                                data: position ?? "职位",
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: DSColors.white,
                                ),
                              ),
                              DSText(
                                data: phone ?? "电话号码",
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: DSColors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 2,
                        height: 50,
                        color: DSColors.white,
                      ),
                      DSTouchable(
                        onPress: () {
                          if (onPhonePress != null) {
                            onPhonePress!();
                          }
                        },
                        child: SizedBox(
                          width: 60,
                          child: Icon(
                            Icons.phone_enabled,
                            color: DSColors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  if (wx != null)
                    listView(
                      text: "微信: $wx",
                    ),
                  if (merchantName != null)
                    listView(
                      text: "公司: $merchantName",
                    ),
                  if (merchantAddr != null)
                    listView(
                      text: "地址: $merchantAddr",
                    ),
                ],
              ),
            ),
          ),
          DSTouchable(
            onPress: () {
              if (onShareCard != null) {
                onShareCard!();
              }
            },
            child: Container(
              margin: const EdgeInsets.only(top: 30),
              padding: const EdgeInsets.symmetric(
                vertical: 5,
              ),
              width: MediaQuery.of(context).size.width,
              // height: 100,
              color: DSColors.blue,
              alignment: Alignment.center,
              child: DSText(
                data: "分享名片",
                style: TextStyle(
                  color: DSColors.white,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
