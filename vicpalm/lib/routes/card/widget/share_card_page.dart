import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:dash_painter/dash_decoration.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/12/21 11:33
/// 说明: 海报和视频名片分享卡片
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

  /// 点击电话按钮回调
  final Function? onPhonePress;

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
    this.onPhonePress,
  }) : super(key: key);

  ///
  Widget listView({String? text}) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        text ?? "",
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
    return Container(
      // width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: context.color_primary,
        borderRadius: BorderRadius.circular(context.wbSize.s10),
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
                    // image: DecorationImage(
                    //   image: NetworkImage(
                    //     headimg ?? "",
                    //   ),
                    //   fit: BoxFit.fill,
                    // ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: DSImage.network(
                      headimg ?? "",
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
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
                        Text(
                          name ?? "名字",
                          overflow: TextOverflow.ellipsis,
                          style: context.t14.color_ffffff(context),
                        ),
                        Text(
                          position ?? "职位",
                          overflow: TextOverflow.ellipsis,
                          style: context.t14.color_ffffff(context),
                        ),
                        Text(
                          phone ?? "电话号码",
                          overflow: TextOverflow.ellipsis,
                          style: context.t12.color_ffffff(context),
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
                Expanded(
                  flex: 1,
                  child: Center(
                    child: DSTouchable(
                      onPress: () {
                        if (onPhonePress != null) {
                          onPhonePress!();
                        }
                      },
                      child: Icon(
                        Icons.phone_enabled,
                        color: DSColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // const SizedBox(
            //   height: 8,
            // ),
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
    );
  }
}

/// create by 韦斌 on 2021/12/22 15:49
/// 说明: 贺卡名片分享卡片
class FestivalShareCardPage extends StatelessWidget {
  /// 头像
  final String? headimg;

  /// 大背景图
  final String? bgskinUrl;

  /// 动图
  final String? imgUrl;

  /// 名字
  final String? name;

  /// 职位
  final String? position;

  ///公司名字
  final String? merchantName;

  /// 构造函数
  const FestivalShareCardPage({
    Key? key,
    this.headimg,
    this.bgskinUrl,
    this.imgUrl,
    this.name,
    this.position,
    this.merchantName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.wbSize.copyWith(s2: 24).s2),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(bgskinUrl ?? ""),
          fit: BoxFit.fitWidth,
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(context.wbSize.s8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: const Color(0xffffd45a), //边框颜色 ffd45a
            width: 2, //边框宽度
          ),
          borderRadius: BorderRadius.circular(context.wbSize.radius12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              flex: 2,
              child: DSImage.network(
                imgUrl ?? "",
                // width: 150,
                // fit: BoxFit.fill,
                // height: 110,
              ),
            ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius:
                          BorderRadius.circular(context.wbSize.radius4),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: DSImage.network(
                          headimg ?? "",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: context.wbSize.s6,
                    ),
                    Expanded(
                      flex: 3,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Flexible(
                                child: Text(
                                  name ?? "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.t12,
                                ),
                              ),
                              SizedBox(
                                width: context.wbSize.s6,
                              ),
                              Text(
                                position ?? "",
                                style: context.t12,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  merchantName ?? "",
                                  style: context.t11.copyWith(fontSize: 10),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: context.wbSize.s6),
                      width: 1,
                      height: context.wbSize.copyWith(s2: 43).s2 - 10,
                      color: context.color_858c96,
                    ),
                    Expanded(
                      flex: 1,
                      child: Icon(
                        Icons.phone_enabled,
                        color: context.color_primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
