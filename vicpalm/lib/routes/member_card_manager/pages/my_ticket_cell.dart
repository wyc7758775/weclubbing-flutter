import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_header.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

class MyTicketCell extends StatelessWidget {
  final int index;
  final int cellStatus;
  final IndexCallback onTapItem;
  final CouponList couponListModel;
  final double cellHeight;
  final bool selectType;

  ///是否已选择
  final bool selected;

  ///勾选的优惠券
  final IndexCallback selectCouponAction;

  ///去使用优惠券
  final IndexCallback useCouponAction;

  const MyTicketCell(
      {Key? key,
      required this.onTapItem,
      required this.cellStatus,
      required this.selected,
      required this.index,
      required this.couponListModel,
      required this.cellHeight,
      required this.selectType,
      required this.selectCouponAction,
      required this.useCouponAction})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    String rules =
        "1、可与其他类型券叠加使用；可循环使用； \n2、部分商品不参与优惠券活动； \n3、同类券不可叠加使用； \n4、恶意购买或利用程序漏洞等行为，我司有权取消优惠资格。";
    if (couponListModel != null &&
        couponListModel.useRules != null &&
        couponListModel.useRules!.length > 0) {
      rules = "";
      for (int i = 0; i < couponListModel.useRules!.length; i++) {
        if (i != 0) {
          rules = rules + "\n";
        }
        rules = rules +
            (1 + i).toString() +
            "、" +
            couponListModel.useRules![i].toString();
      }
    }

    return Container(
      color: Color(0xffF6F6F6),
      width: MediaQuery.of(context).size.width,
      height: cellHeight,
      child: Stack(
        children: [
          // Container(color: Colors.red,)
          Positioned(
              child: Container(
                decoration: BoxDecoration(
                    color: Color(0xfffcfcfc), // 底色
                    // color: Colors.red, // 底色
                    // border: Border.all(
                    //   color: const Color(0xff2F95FB), //边框颜色
                    //   width: 0.5, //边框宽度
                    // ), // 边色与边宽度
                    // borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12)) //单独加某一边圆角
                    // boxShadow: const [BoxShadow(
                    //   color: Color(0xfff0f0f0), //阴影颜色
                    //   blurRadius: 2, //阴影范围
                    //   spreadRadius: 12, //阴影浓度
                    // ),
                    // ]
                    ),
                padding: EdgeInsets.only(left: 16, top: 30),
                // color: Color(0xfffcfcfc),
                //
                child: DSText(
                    data: rules,
                    overflow: TextOverflow.clip,
                    maxLines: 9,
                    style: TextStyle(
                      color: cellStatus != 1
                          ? Color(0xffffffff)
                          : Color(0xff808080), //设置字体颜色
                      fontSize: 11, //设置字体大小
                    )),
              ),
              top: 128,
              left: 16,
              right: 16,
              bottom: 10),
          Positioned(
            top: 10,
            left: 16,
            right: 16,
            height: 128,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: EdgeInsets.only(top: 24, bottom: 0),
                color:
                    cellStatus != 1 ? Colors.grey.withAlpha(50) : Colors.white,
                child: Stack(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Positioned(
                      left: 12,
                      right: 12,
                      child: Container(
                        height: 87 - 24,
                        // color: Colors.blue,
                        child: Stack(
                          children: [
                            Positioned(
                              top: 0,
                              left: 0,
                              right: 0,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  DSText(
                                      data: couponListModel != null &&
                                              couponListModel.couponName != null
                                          ? couponListModel.couponName
                                          : "",
                                      overflow: TextOverflow.clip,
                                      maxLines: 1,
                                      style: TextStyle(
                                        color: cellStatus != 1
                                            ? Color(0xffffffff)
                                            : Color(0xff37424D),
                                        //设置字体颜色
                                        fontSize: 16, //设置字体大小
                                      )),
                                  Row(
                                    children: [
                                      DSText(
                                          data: "￥",
                                          overflow: TextOverflow.clip,
                                          maxLines: 1,
                                          style: TextStyle(
                                            color: cellStatus != 1
                                                ? Color(0xffffffff)
                                                : Color(0xff2F95FB),
                                            //设置字体颜色
                                            fontSize: 11, //设置字体大小
                                          )),
                                      DSText(
                                          data: couponListModel != null &&
                                                  couponListModel
                                                          .cashAmountYuan !=
                                                      null
                                              ? couponListModel.cashAmountYuan
                                                  .toString()
                                              : "",
                                          overflow: TextOverflow.clip,
                                          maxLines: 1,
                                          style: TextStyle(
                                            color: cellStatus != 1
                                                ? Color(0xffffffff)
                                                : Color(0xff2F95FB),
                                            //设置字体颜色
                                            fontSize: 28, //设置字体大小
                                          ))
                                    ],
                                  )
                                ],
                              ),
                            ),
                            Positioned(
                              top: 35,
                              left: 0,
                              right: 0,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  DSText(
                                      data: couponListModel.stime
                                              .toString()
                                              .substring(0, 10) +
                                          " " +
                                          couponListModel.stime
                                              .toString()
                                              .substring(11, 19) +
                                          " ~ " +
                                          couponListModel.etime
                                              .toString()
                                              .substring(0, 10) +
                                          " " +
                                          couponListModel.etime
                                              .toString()
                                              .substring(11, 19),
                                      overflow: TextOverflow.clip,
                                      maxLines: 1,
                                      style: TextStyle(
                                        color: cellStatus != 1
                                            ? Color(0xffffffff)
                                            : Color(0xff37424D),
                                        //设置字体颜色
                                        fontSize: 10, //设置字体大小
                                      )),
                                  DSText(
                                      data: couponListModel.typeCodeName,
                                      overflow: TextOverflow.clip,
                                      maxLines: 1,
                                      style: TextStyle(
                                        color: cellStatus != 1
                                            ? Color(0xffffffff)
                                            : Color(0xffA0A0A0),
                                        //设置字体颜色
                                        fontSize: 10, //设置字体大小
                                      ))
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      child: Opacity(
                        opacity: 1,
                        child: Container(
                          alignment: Alignment.center,
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                              color: Color(0xffF6F6F6),
                              // 底色
                              // border: Border.all(
                              //   color: const Color(0xff2F95FB), //边框颜色
                              //   width: 0.5, //边框宽度
                              // ), // 边色与边宽度
                              // borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
                              borderRadius: BorderRadius.circular(10) //单独加某一边圆角
                              // boxShadow: const [BoxShadow(
                              //   color: Color(0xfff0f0f0), //阴影颜色
                              //   blurRadius: 2, //阴影范围
                              //   spreadRadius: 12, //阴影浓度
                              // ),
                              // ]
                              ),
                        ),
                      ),
                      bottom: 30,
                      left: -12,
                    ),
                    Positioned(
                      child: Opacity(
                        opacity: 1,
                        child: Container(
                          alignment: Alignment.center,
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                              color: Color(0xffF6F6F6),
                              // 底色
                              // border: Border.all(
                              //   color: const Color(0xff2F95FB), //边框颜色
                              //   width: 0.5, //边框宽度
                              // ), // 边色与边宽度
                              // borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
                              borderRadius: BorderRadius.circular(10) //单独加某一边圆角
                              // boxShadow: const [BoxShadow(
                              //   color: Color(0xfff0f0f0), //阴影颜色
                              //   blurRadius: 2, //阴影范围
                              //   spreadRadius: 12, //阴影浓度
                              // ),
                              // ]
                              ),
                        ),
                      ),
                      bottom: 30,
                      right: -12,
                    ),
// Row(children: [
                    // Container(width: 10,height: 10,color: Color(0xffeeeeee),),
                    Positioned(
                        left: 16,
                        right: 16,
                        bottom: 40,
                        child: Container(
                          height: 1,
                          width: MediaQuery.of(context).size.width - 40,
                          color: Color(0xffEEEEEE),
                        )),
                    // Container(width: 10,height: 10,color: Color(0xffeeeeee),),
// ]),
                    Positioned(
                      left: cellStatus != 1 ? 0 : 12,
                      right: cellStatus != 1 ? 0 : 12,
                      bottom: 0,
                      child: Container(
                        padding: EdgeInsets.only(
                            left: cellStatus != 1 ? 12 : 0,
                            right: cellStatus != 1 ? 12 : 0),
                        color: Colors.white,
                        height: 40,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                this.onTapItem(this.index);
                              },
                              child: Row(
                                children: [
                                  DSText(
                                      data: "使用规则",
                                      overflow: TextOverflow.clip,
                                      maxLines: 1,
                                      style: TextStyle(
                                        color: cellStatus != 1
                                            ? Colors.grey
                                            : Color(0xff808080), //设置字体颜色
                                        fontSize: 11, //设置字体大小
                                      )),
                                  Icon(
                                    Icons.arrow_drop_down,
                                    color: Color(0xff808080),
                                    size: 14.0,
                                  )
                                ],
                              ),
                            ),
                            selectType == true
                                ? GestureDetector(
                                    onTap: () {
                                      ///选择优惠券

                                      if (selectCouponAction != null) {
                                        if (selected == true) {
                                          selectCouponAction(CouponList());
                                        } else {
                                          selectCouponAction(couponListModel);
                                        }
                                      }
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white, // 底色
                                        border: Border.all(
                                          color: selected == true
                                              ? Colors.red
                                              : Color(0xff2F95FB), //边框颜色
                                          width: 0.5, //边框宽度
                                        ), // 边色与边宽度
                                        borderRadius: BorderRadius.circular(
                                            12), // 圆角也可控件一边圆角大小
                                      ),
                                      width: 24,
                                      height: 24,
                                      alignment: Alignment.center,
                                      child: DSText(
                                          data: "",
                                          overflow: TextOverflow.clip,
                                          maxLines: 1,
                                          style: TextStyle(
                                            color: cellStatus != 1
                                                ? Color(0xffffffff)
                                                : Color(0xff2F95FB), //设置字体颜色
                                            fontSize: 12, //设置字体大小
                                          )),
                                    ),
                                  )
                                : GestureDetector(
                                    onTap: () {
                                      ///去使用
                                      if (useCouponAction != null) {
                                        useCouponAction(couponListModel);
                                      }
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white, // 底色
                                        border: Border.all(
                                          color: cellStatus != 1
                                              ? Colors.grey
                                              : Color(0xff2F95FB), //边框颜色
                                          width: 0.5, //边框宽度
                                        ), // 边色与边宽度
                                        borderRadius: BorderRadius.circular(
                                            12), // 圆角也可控件一边圆角大小
                                      ),
                                      width: 56,
                                      height: 24,
                                      alignment: Alignment.center,
                                      child: DSText(
                                          data: "去使用",
                                          overflow: TextOverflow.clip,
                                          maxLines: 1,
                                          style: TextStyle(
                                            color: cellStatus != 1
                                                ? Colors.grey
                                                : Color(0xff2F95FB), //设置字体颜色
                                            fontSize: 12, //设置字体大小
                                          )),
                                    ),
                                  )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Positioned(
          //   child: Opacity(
          //     opacity: 0.4,
          //     child: Image.asset(
          //       "assets/images/hb1.png",
          //       fit: BoxFit.fill,
          //     ),
          //   ),
          //   top: 10,
          //   left: 16,
          //   right: 16,
          //   bottom: 10,
          // ),

          selectType == true
              ? Positioned(
                  child: Container(
                    alignment: Alignment.center,
                    width: 38,
                    height: 16,
                    decoration: BoxDecoration(
                        color: Color(0xff2f95fb),
                        // 底色
                        // border: Border.all(
                        //   color: const Color(0xff2F95FB), //边框颜色
                        //   width: 0.5, //边框宽度
                        // ), // 边色与边宽度
                        // borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8),
                            bottomRight: Radius.circular(8)) //单独加某一边圆角
                        // boxShadow: const [BoxShadow(
                        //   color: Color(0xfff0f0f0), //阴影颜色
                        //   blurRadius: 2, //阴影范围
                        //   spreadRadius: 12, //阴影浓度
                        // ),
                        // ]
                        ),
                    // color: Color(0xfffcfcfc),
                    child: DSText(
                        data: "推荐",
                        overflow: TextOverflow.clip,
                        maxLines: 9,
                        style: TextStyle(
                          color: cellStatus != 1
                              ? Color(0xffffffff)
                              : Color(0xffF6F6F6), //设置字体颜色
                          fontSize: 11, //设置字体大小
                        )),
                  ),
                  top: 10,
                  left: 16,
                )
              : SizedBox(),

          cellStatus == 1
              ? SizedBox()
              : Positioned(
                  child: Opacity(
                    opacity: 0.3,
                    child: Container(
                        alignment: Alignment.center,
                        width: MediaQuery.of(context).size.width - 32,
                        height: 128,
                        decoration: BoxDecoration(
                            color: Colors.grey, // 底色
                            // border: Border.all(
                            //   color: const Color(0xff2F95FB), //边框颜色
                            //   width: 0.5, //边框宽度
                            // ), // 边色与边宽度
                            // borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
                            borderRadius: BorderRadius.circular(12) //单独加某一边圆角
                            // boxShadow: const [BoxShadow(
                            //   color: Color(0xfff0f0f0), //阴影颜色
                            //   blurRadius: 2, //阴影范围
                            //   spreadRadius: 12, //阴影浓度
                            // ),
                            // ]
                            ),
                        // color: Color(0xfffcfcfc),
                        child: Stack(
                          children: [],
                        )),
                  ),
                  top: 10,
                  left: 16,
                ),
          cellStatus == 1
              ? SizedBox()
              : Positioned(
                  child: Opacity(
                    opacity: 1,
                    child: Container(
                        alignment: Alignment.center,
                        width: MediaQuery.of(context).size.width - 32,
                        height: 128,
                        decoration: BoxDecoration(
                            color: Colors.transparent,
                            // 底色
                            // border: Border.all(
                            //   color: const Color(0xff2F95FB), //边框颜色
                            //   width: 0.5, //边框宽度
                            // ), // 边色与边宽度
                            // borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
                            borderRadius: BorderRadius.circular(12) //单独加某一边圆角
                            // boxShadow: const [BoxShadow(
                            //   color: Color(0xfff0f0f0), //阴影颜色
                            //   blurRadius: 2, //阴影范围
                            //   spreadRadius: 12, //阴影浓度
                            // ),
                            // ]
                            ),
                        // color: Color(0xfffcfcfc),
                        child: Stack(
                          children: [
                            Positioned(
                              right: 40,
                              bottom: 10,
                              child: Container(
                                width: 104,
                                height: 104,
                                alignment: Alignment.center,
                                // decoration: BoxDecoration(
                                //     color: Colors.grey.withAlpha(20), // 底色
                                //     border: Border.all(
                                //       color: const Color(0xff000000), //边框颜色
                                //       width: 0, //边框宽度
                                //     ),
                                //     borderRadius: BorderRadius.circular(52)// 边色与边宽度
                                // ),
                                child: Image.asset(
                                  cellStatus == 2
                                      ? 'assets/images/membercard/已失效印章.png'
                                      : "assets/images/membercard/已失效印章.png",
                                  width: 104,
                                  height: 104,
                                )

                                // DSText(
                                //   data: cellStatus==2?"已使用":"已失效",
                                //   overflow: TextOverflow.clip,
                                //   maxLines: 1,
                                //   style: TextStyle(
                                //     color: Color(0xffffffff), //设置字体颜色
                                //     fontSize: 14, //设置字体大小
                                //   ))

                                ,
                              ),
                            ),
                            Positioned(
                              child: Opacity(
                                opacity: 1,
                                child: Container(
                                  alignment: Alignment.center,
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                      color: Color(0xffF6F6F6),
                                      // 底色
                                      // border: Border.all(
                                      //   color: const Color(0xff2F95FB), //边框颜色
                                      //   width: 0.5, //边框宽度
                                      // ), // 边色与边宽度
                                      // borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
                                      borderRadius:
                                          BorderRadius.circular(10) //单独加某一边圆角
                                      // boxShadow: const [BoxShadow(
                                      //   color: Color(0xfff0f0f0), //阴影颜色
                                      //   blurRadius: 2, //阴影范围
                                      //   spreadRadius: 12, //阴影浓度
                                      // ),
                                      // ]
                                      ),
                                ),
                              ),
                              top: 78,
                              left: -12,
                            ),
                            Positioned(
                              child: Opacity(
                                opacity: 1,
                                child: Container(
                                  alignment: Alignment.center,
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                      color: Color(0xffF6F6F6),
                                      // 底色
                                      // border: Border.all(
                                      //   color: const Color(0xff2F95FB), //边框颜色
                                      //   width: 0.5, //边框宽度
                                      // ), // 边色与边宽度
                                      // borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
                                      borderRadius:
                                          BorderRadius.circular(10) //单独加某一边圆角
                                      // boxShadow: const [BoxShadow(
                                      //   color: Color(0xfff0f0f0), //阴影颜色
                                      //   blurRadius: 2, //阴影范围
                                      //   spreadRadius: 12, //阴影浓度
                                      // ),
                                      // ]
                                      ),
                                ),
                              ),
                              top: 78,
                              right: -12,
                            )
                          ],
                        )),
                  ),
                  top: 10,
                  left: 16,
                )
        ],
      ),
    );
  }
}
