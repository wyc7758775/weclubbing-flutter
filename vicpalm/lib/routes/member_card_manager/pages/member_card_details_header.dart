import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

//注意 typedef 需要放在class外面
typedef IndexCallback = void Function(dynamic value);
//注意 typedef 需要放在class外面
typedef PublicCallback = void Function(dynamic value);

class MemberCardDetailsHeader extends StatelessWidget {
  final int index;
  final IndexCallback onTapItem;
  final MemberCardDetailsEntity model;
  const MemberCardDetailsHeader(
      {Key? key,
      required this.index,
      required this.onTapItem,
      required this.model})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
        // Obx((){return
        Container(
      width: MediaQuery.of(context).size.width - 24,
      height: 180,
      child: Expanded(
        child: Stack(
          children: [
            Positioned(
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    (model != null && model.mainImg != null)
                        ? model.mainImg.toString()
                        : "https://img2.baidu.com/it/u=2409411937,2226225497&fm=253&fmt=auto&app=120&f=JPEG?w=650&h=383",
                    fit: BoxFit.fill,
                  )),
              top: 0,
              left: 0,
              right: 0,
              bottom: 0,
            ),
            Positioned(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 12,
                  ),
                  ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: (model != null && model.headImg != null)
                          ? Image.network(
                              model.headImg.toString(),
                              width: 48,
                              height: 48,
                            )
                          : Image.asset(
                              "assets/images/ic_launcher_ios.jpg",
                              width: 48,
                              height: 48,
                            )),
                  SizedBox(
                    width: 10,
                  ),
                  Container(
                    // color: Colors.red,
                    constraints: BoxConstraints(
                      maxWidth:
                          MediaQuery.of(context).size.width - 24 - 24 - 48 - 10,
                      maxHeight: 60,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              constraints: BoxConstraints(
                                  maxWidth: MediaQuery.of(context).size.width -
                                      24 -
                                      24 -
                                      48 -
                                      10 -
                                      40),
                              child: Text(
                                  (model != null && model.name != null)
                                      ? model.name.toString()
                                      : "",
                                  overflow: TextOverflow.clip,
                                  maxLines: 3,
                                  style: TextStyle(
                                    color: model.remarks == "blue"
                                        ? Color(0xffffffff)
                                        : model.remarks == "blackGold"
                                            ? Color(0xffEDDBB9)
                                            : model.remarks == "lavender"
                                                ? Color(0xffffffff)
                                                : model.remarks == "golden"
                                                    ? Color(0xff333333)
                                                    : model.remarks == "black"
                                                        ? Color(0xffffffff)
                                                        : Color(
                                                            0xffffff), //设置字体颜色
                                    //设置字体颜色
                                    fontSize: 12, //设置字体大小
                                  )),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Column(
                              children: [
                                SizedBox(
                                  height: 3,
                                ),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Container(
                                    constraints: BoxConstraints(
                                        maxWidth: 35, minWidth: 24),
                                    alignment: Alignment.center,
                                    color: Color(0xff343434),
                                    // width:30,
                                    height: 12,
                                    child: Text(
                                        (model != null &&
                                                model.vipLevelInfo != null &&
                                                model.vipLevelInfo!.name !=
                                                    null)
                                            ? model.vipLevelInfo!.name
                                                .toString()
                                            : "",
                                        overflow: TextOverflow.clip,
                                        maxLines: 5,
                                        style: TextStyle(
                                          color: Color(0xffF2CC85), //设置字体颜色
                                          fontSize: 8, //设置字体大小
                                        )),
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                        Stack(
                          children: [
                            Row(
                              children: [
                                // percent = Math.floor(percent * 100) / 100
                                // if (percent > 1) {
                                // percent = 1;
                                // }
                                // percent *= 10

                                (model != null &&
                                        model.growthValue != null &&
                                        model.vipLevelInfo != null &&
                                        model.vipLevelInfo!.initVal != null &&
                                        model.vipLevelInfo != null &&
                                        model.vipLevelInfo!.finalVal != null)
                                    ? Container(
                                        color: (model != null &&
                                                    model.remarks != null
                                                ? (model.remarks == "blue"
                                                    ? Color(0xffffffff)
                                                    : model.remarks ==
                                                            "blackGold"
                                                        ? Color(0xffEDDBB9)
                                                        : model.remarks ==
                                                                "lavender"
                                                            ? Color(0xffffffff)
                                                            : model.remarks ==
                                                                    "golden"
                                                                ? Color(
                                                                    0xff37424D)
                                                                : model.remarks ==
                                                                        "black"
                                                                    ? Color(
                                                                        0xffffffff)
                                                                    : Color(
                                                                        0xffffff))
                                                : Color(0xffffff) //设置字体颜色
                                            //设置字体颜色
                                            )
                                            .withAlpha(100),
                                        height: 2,
                                        width: 128 *
                                            (((model.growthValue! -
                                                            (model.vipLevelInfo!.initVal
                                                                as int)) /
                                                        ((model.vipLevelInfo!.finalVal
                                                                as int) -
                                                            (model.vipLevelInfo!.initVal
                                                                as int)) *
                                                        100 /
                                                        100) >=
                                                    1
                                                ? 1
                                                : ((model.growthValue! -
                                                        (model.vipLevelInfo!.initVal
                                                            as int)) /
                                                    ((model.vipLevelInfo!.finalVal
                                                            as int) -
                                                        (model.vipLevelInfo!
                                                            .initVal as int)) *
                                                    100 /
                                                    100)),
                                      )
                                    : SizedBox(),
                                ClipRRect(
                                    borderRadius: BorderRadius.circular(1.5),
                                    child: Container(
                                      color: Colors.white.withAlpha(100),
                                      height: 3,
                                      width: 3,
                                    )),
                              ],
                            ),
                            Container(
                              color: (model != null && model.remarks != null
                                      ? (model.remarks == "blue"
                                          ? Color(0xffffffff)
                                          : model.remarks == "blackGold"
                                              ? Color(0xffEDDBB9)
                                              : model.remarks == "lavender"
                                                  ? Color(0xffffffff)
                                                  : model.remarks == "golden"
                                                      ? Color(0xff37424D)
                                                      : model.remarks == "black"
                                                          ? Color(0xffffffff)
                                                          : Color(0xffffff))
                                      : Color(0xffffff) //设置字体颜色
                                  //设置字体颜色
                                  )
                                  .withAlpha(30),
                              height: 2,
                              width: 128 + 2,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                                (model != null &&
                                        model.nextVipLevelInfo != null)
                                    ? "升级VIP" +
                                        model.nextVipLevelInfo!.serialNum
                                            .toString() +
                                        "还需"
                                    : "升级VIP还需",
                                overflow: TextOverflow.clip,
                                maxLines: 5,
                                style: TextStyle(
                                  color: model != null && model.remarks != null
                                      ? (model.remarks == "blue"
                                          ? Color(0xffffffff)
                                          : model.remarks == "blackGold"
                                              ? Color(0xffEDDBB9)
                                              : model.remarks == "lavender"
                                                  ? Color(0xffffffff)
                                                  : model.remarks == "golden"
                                                      ? Color(0xff37424D)
                                                      : model.remarks == "black"
                                                          ? Color(0xffffffff)
                                                          : Color(0xffffff))
                                      : Color(0xffffff), //设置字体颜色
                                  //设置字体颜色

                                  fontSize: 11, //设置字体大小
                                )),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                color: (model != null && model.remarks != null
                                        ? (model.remarks == "blue"
                                            ? Color(0xffffffff)
                                            : model.remarks == "blackGold"
                                                ? Color(0xffEDDBB9)
                                                : model.remarks == "lavender"
                                                    ? Color(0xffffffff)
                                                    : model.remarks == "golden"
                                                        ? Color(0xff37424D)
                                                        : model.remarks ==
                                                                "black"
                                                            ? Color(0xffffffff)
                                                            : Color(0xffffff))
                                        : Color(0xffffff) //设置字体颜色
                                    //设置字体颜色
                                    )
                                    .withAlpha(30),
                                alignment: Alignment.center,
                                child: Text(
                                    (model != null &&
                                            model.growthValue != null &&
                                            model.nextVipLevelInfo != null &&
                                            model.nextVipLevelInfo!.initVal !=
                                                null)
                                        ? (model.nextVipLevelInfo!.initVal! -
                                                (model.growthValue as int))
                                            .toString()
                                        : "",
                                    overflow: TextOverflow.clip,
                                    maxLines: 5,
                                    style: TextStyle(
                                      color: model != null &&
                                              model.remarks != null
                                          ? (model.remarks == "blue"
                                              ? Color(0xffffffff)
                                              : model.remarks == "blackGold"
                                                  ? Color(0xffEDDBB9)
                                                  : model.remarks == "lavender"
                                                      ? Color(0xffffffff)
                                                      : model.remarks ==
                                                              "golden"
                                                          ? Color(0xff37424D)
                                                          : model.remarks ==
                                                                  "black"
                                                              ? Color(
                                                                  0xffffffff)
                                                              : Color(0xffffff))
                                          : Color(0xffffff), //设置字体颜色
                                      //设置字体颜色
                                      fontSize: 11, //设置字体大小
                                    )),
                              ),
                            ),
                            Text("成长值",
                                overflow: TextOverflow.clip,
                                maxLines: 5,
                                style: TextStyle(
                                  color: model != null && model.remarks != null
                                      ? (model.remarks == "blue"
                                          ? Color(0xffffffff)
                                          : model.remarks == "blackGold"
                                              ? Color(0xffEDDBB9)
                                              : model.remarks == "lavender"
                                                  ? Color(0xffffffff)
                                                  : model.remarks == "golden"
                                                      ? Color(0xff37424D)
                                                      : model.remarks == "black"
                                                          ? Color(0xffffffff)
                                                          : Color(0xffffff))
                                      : Color(0xffffff), //设置字体颜色
                                  //设置字体颜色
                                  fontSize: 11, //设置字体大小
                                ))
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              top: 16,
              left: 0,
              bottom: 0,
              right: 0,
            ),
            Positioned(
              child:
                  //
                  Container(
                height: 70, width: 80,
                // color: Colors.red,
                padding: EdgeInsets.only(left: 12, right: 12),
                child:
                    // Obx((){return
                    Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    // Obx((){return
                    buildItem(
                        context,
                        model != null && model.integral != null
                            ? model.integral as int
                            : 0,
                        "积分"),
                    // }),
                    Container(
                      width: 1,
                      height: 48,
                      color: model != null && model.remarks != null
                          ? (model.remarks == "blue"
                              ? Color(0xffffffff)
                              : model.remarks == "blackGold"
                                  ? Color(0xffEDDBB9)
                                  : model.remarks == "lavender"
                                      ? Color(0xffffffff)
                                      : model.remarks == "golden"
                                          ? Color(0xff37424D)
                                          : model.remarks == "black"
                                              ? Color(0xffffffff)
                                              : Color(0xffffff))
                          : Color(0xffffff), //设置字体颜色
                      //设置字体颜色
                    ),
                    // Obx((){return
                    buildItem(
                        context,
                        model != null && model.growthValue != null
                            ? model.growthValue as int
                            : 0,
                        "成长值"),
                    // }),
                    Container(
                      width: 1,
                      height: 48,
                      color: model != null && model.remarks != null
                          ? (model.remarks == "blue"
                              ? Color(0xffffffff)
                              : model.remarks == "blackGold"
                                  ? Color(0xffEDDBB9)
                                  : model.remarks == "lavender"
                                      ? Color(0xffffffff)
                                      : model.remarks == "golden"
                                          ? Color(0xff37424D)
                                          : model.remarks == "black"
                                              ? Color(0xffffffff)
                                              : Color(0xffffff))
                          : Color(0xffffff), //设置字体颜色
                      //设置字体颜色
                    ),
                    // Obx((){return
                    // buildItem(context, model!=null&&model.growthValue!=null?model.growthValue as int:0, "成长值"),
                    buildItem(
                        context,
                        double.parse(model != null && model.balanceYuan != null
                            ? model.balanceYuan as String
                            : "0"),
                        "预充值"),
                    // buildItem(context, model!=null&&model.balanceYuan!=null?model.balanceYuan as int:0, "预充值"),
                    // buildItem(context, 0, "预充值"),
                    // }),
                  ],
                ),
              ),
              left: 0,
              right: 0,
              bottom: 10,
            )
          ],
        ),
      ),
    );
    // });
  }

  Widget buildItem(BuildContext context, dynamic value, String title) {
    return GestureDetector(
      onTap: () {
        this.onTapItem(title);
      },
      child: Container(
        // color: Colors.blue,
        // width: (MediaQuery.of(context).size.width-40)/3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              alignment: Alignment.center,
              constraints: BoxConstraints(
                  maxWidth:
                      (MediaQuery.of(context).size.width - 12 * 4 - 2) / 3,
                  minWidth:
                      (MediaQuery.of(context).size.width - 12 * 4 - 2) / 3,
                  maxHeight: 35),
              child: Text(value.toString(),
                  overflow: TextOverflow.clip,
                  maxLines: 1,
                  style: TextStyle(
                    color: model != null && model.remarks != null
                        ? (model.remarks == "blue"
                            ? Color(0xffffffff)
                            : model.remarks == "blackGold"
                                ? Color(0xffEDDBB9)
                                : model.remarks == "lavender"
                                    ? Color(0xffffffff)
                                    : model.remarks == "golden"
                                        ? Color(0xff37424D)
                                        : model.remarks == "black"
                                            ? Color(0xffffffff)
                                            : Color(0xffffff))
                        : Color(0xffffff), //设置字体颜色
                    //设置字体颜色
                    fontSize: 16, //设置字体大小
                  )),
            ),
            Container(
              alignment: Alignment.center,
              constraints: BoxConstraints(
                  maxWidth:
                      (MediaQuery.of(context).size.width - 12 * 4 - 2) / 3,
                  minWidth:
                      (MediaQuery.of(context).size.width - 12 * 4 - 2) / 3,
                  maxHeight: 20),
              child: Text(title,
                  overflow: TextOverflow.clip,
                  maxLines: 1,
                  style: TextStyle(
                    color: model != null && model.remarks != null
                        ? (model.remarks == "blue"
                            ? Color(0xffffffff)
                            : model.remarks == "blackGold"
                                ? Color(0xffEDDBB9)
                                : model.remarks == "lavender"
                                    ? Color(0xffffffff)
                                    : model.remarks == "golden"
                                        ? Color(0xff37424D)
                                        : model.remarks == "black"
                                            ? Color(0xffffffff)
                                            : Color(0xffffff))
                        : Color(0xffffff), //设置字体颜色
                    //设置字体颜色
                    fontSize: 12, //设置字体大小
                  )),
            )
          ],
        ),
      ),
    );
  }

  Widget buildCommontCell(BuildContext context, int value, String title) {
    return Container(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text("1232",
              overflow: TextOverflow.clip,
              maxLines: 5,
              style: TextStyle(
                color: Color(0xffffffff), //设置字体颜色
                fontSize: 16, //设置字体大小
              )),
          Icon(Icons.arrow_forward_ios)
        ],
      ),
    );
  }
}
