import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/pages/partner_details_page.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

class MemberDetailsHeader extends StatelessWidget {
  final MemberType memberType;

  const MemberDetailsHeader({
    Key? key,
    required this.memberType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 60,
      padding: EdgeInsets.only(right: 12),
      child: Row(
        children: [
          Container(
            width: 72,
            padding: EdgeInsets.only(left: 12),
            child: Stack(
              children: [
                Positioned(
                    bottom: 12,
                    child: Image.asset(
                      'assets/images/ic_launcher_ios.jpg',
                      width: 60,
                      height: 60,
                    )),
                // SizedBox(width: 10,),
              ],
            ),
          ),
          SizedBox(
            width: 8,
          ),

          ///标题，电话，地址
          Expanded(
              child: Container(
            padding: EdgeInsets.only(top: 0),
            // color: Colors.red,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      child: Row(
                        children: [
                          Container(
                              constraints: BoxConstraints(
                                maxWidth: MediaQuery.of(context).size.width -
                                    48 -
                                    60 -
                                    8 * 3 -
                                    90,
                              ),
                              child: const DSText(
                                  data: "天天咖啡店天天咖啡店天天咖啡店天天咖啡店",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: TextStyle(
                                      color: Color(0xffffffff), fontSize: 15),
                                  textAlign: TextAlign.left)),
                          const SizedBox(
                            width: 8,
                          ),
                          Container(
                              width: 90,
                              height: 18,
                              child: const DSText(
                                  data: "13898765432",
                                  style: TextStyle(
                                      color: Color(0xffffffff), fontSize: 14),
                                  textAlign: TextAlign.left)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                Row(
                  children: [
                    Container(
                        constraints: BoxConstraints(
                          maxWidth: memberType==MemberType.Customer?(MediaQuery.of(context).size.width -
                              48 -
                              60 -
                              8 * 2):MediaQuery.of(context).size.width -
                              48 -
                              60 -
                              8 * 3 -
                              72,
                        ),
                        child: const DSText(
                            data: "天天咖啡店天天咖啡店天天咖啡店天天咖啡店",
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: TextStyle(
                                color: Color(0xffffffff), fontSize: 12),
                            textAlign: TextAlign.left)),
                    SizedBox(width: 8,),
                    Container(
                      decoration: BoxDecoration(
                          color: memberType == MemberType.CareerPartner||memberType == MemberType.Agent
                              ? Color(0xff2E6DFF)
                              : Color(0xff5ABDFF), // 底色
                          border: Border.all(
                            color: const Color(0xffffffff), //边框颜色
                            width: 0.5, //边框宽度
                          ), // 边色与边宽度
                          borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
                          //borderRadius: BorderRadius.only(
                          //  topRight: Radius.circular(10),
                          // bottomRight: Radius.circular(10)) //单独加某一边圆角
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0xffffffff), //阴影颜色
                              blurRadius: 0, //阴影范围
                              spreadRadius: 0, //阴影浓度
                            ),
                          ]),
                      alignment: Alignment.center,
                      width: memberType==MemberType.Customer?0:memberType==MemberType.Agent?48:72,
                      height: memberType==MemberType.Customer?0:20,
                      child: DSText(
                          data: memberType == MemberType.CareerPartner
                              ? "事业合伙人"
                              :memberType==MemberType.Agent?"代理商":memberType==MemberType.SharesPartner?"共享合伙人":"",
                          style: TextStyle(color: Colors.white, fontSize: 12),
                          textAlign: TextAlign.center))],
                ),
                const SizedBox(height: 4,),
                const DSText(
                    data: "最后访问事件：2020-12-24",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextStyle(
                        color: Color(0xffffffff), fontSize: 12),
                    textAlign: TextAlign.left)
              ],
            ),
          ))
        ],
      ),
    );
  }
}
