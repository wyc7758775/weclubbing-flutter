import 'package:com_weclubbing_vicpalm/routes/member_manager/models/agent_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_clerk_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/pages/partner_details_page.dart';
import 'package:flutter/material.dart';

class MemberDetailsHeader extends StatelessWidget {
  final MemberType memberType;
  final dynamic memberModel;
  const MemberDetailsHeader(
      {Key? key, required this.memberType, required this.memberModel})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    var PName = ((memberModel != null) && memberModel is MemberListModelList)
        ? (memberModel as MemberListModelList).name!
        : ((memberModel != null) && memberModel is AgentListModelList)
            ? (memberModel as AgentListModelList).merchantName!
            : ((memberModel != null) &&
                    memberModel is CustomerMerchantListModelList)
                ? (memberModel as CustomerMerchantListModelList).customer!
                : (memberModel as CustomerClerkListModelList).customer!;
    var PPhone = ((memberModel != null) && memberModel is MemberListModelList)
        ? (memberModel as MemberListModelList).phone!
        : ((memberModel != null) && memberModel is AgentListModelList)
            ? (memberModel as AgentListModelList).phone!
            : ((memberModel != null) &&
                    memberModel is CustomerMerchantListModelList)
                ? (memberModel as CustomerMerchantListModelList).phone!
                : (memberModel as CustomerClerkListModelList).phone!;
    var PAddr = ((memberModel != null) && memberModel is MemberListModelList)
        ? (memberModel as MemberListModelList).addr!
        : ((memberModel != null) && memberModel is AgentListModelList)
            ? (memberModel as AgentListModelList).address!
            : ((memberModel != null) &&
                    memberModel is CustomerMerchantListModelList)
                ? (memberModel as CustomerMerchantListModelList).addr!
                : (memberModel as CustomerClerkListModelList).addr!;
    print("**************" + PName);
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
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(30.0), //弧度
                        child: Image.network(
                          (memberModel is MemberListModelList)
                              ? memberModel.headImg.toString()
                              : (memberModel is AgentListModelList)
                                  ? memberModel.headImg.toString()
                                  : memberModel.customerHeadimg.toString(),
                          scale: 1.0,
                          width: 60,
                          height: 60,
                        ))),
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
                              child: Text(PName,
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
                              child: Text(PPhone,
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
                          maxWidth:
                              (memberType == MemberType.CustomerMerchant ||
                                      memberType == MemberType.CustomerClerk)
                                  ? (MediaQuery.of(context).size.width -
                                      48 -
                                      60 -
                                      8 * 2)
                                  : MediaQuery.of(context).size.width -
                                      48 -
                                      60 -
                                      8 * 3 -
                                      72,
                        ),
                        child: Text(PAddr,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: TextStyle(
                                color: Color(0xffffffff), fontSize: 12),
                            textAlign: TextAlign.left)),
                    SizedBox(
                      width: 8,
                    ),
                    Container(
                        decoration: BoxDecoration(
                            color: memberType == MemberType.CareerPartner ||
                                    memberType == MemberType.Agent
                                ? Color(0xff2E6DFF)
                                : Color(0xff5ABDFF), // 底色
                            border: Border.all(
                              color: const Color(0xffffffff), //边框颜色
                              width: 0.5, //边框宽度
                            ), // 边色与边宽度
                            borderRadius:
                                BorderRadius.circular(10), // 圆角也可控件一边圆角大小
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
                        width: (memberType == MemberType.CustomerMerchant ||
                                memberType == MemberType.CustomerClerk)
                            ? 0
                            : memberType == MemberType.Agent
                                ? 48
                                : 72,
                        height: (memberType == MemberType.CustomerMerchant ||
                                memberType == MemberType.CustomerClerk)
                            ? 0
                            : 20,
                        child: Text(
                            memberType == MemberType.CareerPartner
                                ? "事业合伙人"
                                : memberType == MemberType.Agent
                                    ? "代理商"
                                    : memberType == MemberType.SharesPartner
                                        ? "共享合伙人"
                                        : "",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                            textAlign: TextAlign.center))
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                const Text("最后访问事件：2020-12-24",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextStyle(color: Color(0xffffffff), fontSize: 12),
                    textAlign: TextAlign.left)
              ],
            ),
          ))
        ],
      ),
    );
  }
}
