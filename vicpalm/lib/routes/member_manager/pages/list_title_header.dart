import 'package:flutter/material.dart';

///
class ListTitleHeader extends StatelessWidget {
  ///
  final String title;

  ///
  final String subTitle;

  ///
  final bool rightCpnHidden;

  ///
  final Function() tapAction;

  ///
  const ListTitleHeader(
      {Key? key,
      required this.title,
      required this.subTitle,
      required this.rightCpnHidden,
      required this.tapAction})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return layoutHeader(context, title, subTitle, rightCpnHidden);
  }

  ///
  Widget layoutHeader(BuildContext context, String title1, String subTitle1,
      bool rightCpnHidden1) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white, // 底色
          border: Border.all(
            color: Color(0xffffffff), //边框颜色
            width: 0, //边框宽度
          ), // 边色与边宽度
          // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(10),
              topLeft: Radius.circular(10)), //单独加某一边圆角
          boxShadow: const [
            BoxShadow(
              color: Color(0xfff0f0f0), //阴影颜色
              blurRadius: 0, //阴影范围
              spreadRadius: 0, //阴影浓度
            ),
          ]),
      padding: EdgeInsets.only(left: 12, right: 12),
      child: GestureDetector(
        onTap: tapAction,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title1,
                style: TextStyle(color: Color(0xff27292B), fontSize: 15),
                textAlign: TextAlign.left),
            rightCpnHidden1 == true
                ? Container(
                    width: 0,
                    height: 0,
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(subTitle1,
                          style:
                              TextStyle(color: Color(0xffABB1B8), fontSize: 12),
                          textAlign: TextAlign.right),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: Color(0xffABB1B8),
                        size: 12,
                      )
                    ],
                  )
          ],
        ),
      ),
    );
  }
}
