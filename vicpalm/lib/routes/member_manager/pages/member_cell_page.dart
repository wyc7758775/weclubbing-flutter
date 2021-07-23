import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

//定义枚举类型
enum MemberType {
  Merchant, CareerPartner,SharesPartner,Agent,Customer
}

///
class MemberCell extends StatelessWidget {
  ///
  final MemberType memberType;

  ///
  final int cell_index;

  ///
  final double borderRadius;

  ///
  MemberCell(
      {Key? key,
      required this.memberType,
      required this.cell_index,
      required this.borderRadius})
      : super(key: key);

  ///
  List<String> cellItemListMerchant = [
    '总营业额(元)',
    '订单(个)',
    '客户量(人)',

  ];
  ///
  List<String> cellItemListCareerPartner = [
    '总销量(单)',
    '商品分享数(次)',
    '客户总量(人)',
    '总销售金额(元)',
    '直播分享数(次)'

  ];
  ///
  List<String> cellItemListSharesPartner = [
    '总销量(单)',
    '商品分享数(次)',
    '总销售金额(元)',
    '直播分享数(次)'
  ];

  ///
  List<String> cellItemListAgent = [
    '总销量(单)',
    '货源代理总数(个)',
  ];
  ///
  List<String> cellItemListCustomer = [
    '总消费金额(元)',
    '带来收益(元)',
    '分享获客量(人)',
    '订单(个)',
    '分享(次)'

  ];

  @override
  Widget build(BuildContext context) {
    return layoutCell(context,memberType,cell_index,borderRadius);
  }

  ///绘制cell
  Widget layoutCell(BuildContext context,MemberType cellType,int cellIndex,double cellBorderRadius){
    return Container(

      width: MediaQuery.of(context).size.width-24,
      height: cellType==MemberType.Agent?130:180,
      decoration: BoxDecoration(
          color: Colors.white, // 底色
          border: Border.all(
            color: const Color(0xfff0f0f0), //边框颜色
            width: 0.5, //边框宽度
          ), // 边色与边宽度
          borderRadius: BorderRadius.circular(cellBorderRadius), // 圆角也可控件一边圆角大小
          //borderRadius: BorderRadius.only(
          //  topRight: Radius.circular(10),
          // bottomRight: Radius.circular(10)) //单独加某一边圆角
          boxShadow: const [BoxShadow(
            color: Color(0xfff0f0f0), //阴影颜色
            blurRadius: 0, //阴影范围
            spreadRadius: 0, //阴影浓度
          ),
          ]
      ),
      child: Column(
        children: [
          ///头像一行
          Container(
            height: 60,
            padding: EdgeInsets.only(right: 12),
            child: Row(children: [
              Container(width: 60,padding: EdgeInsets.only(left: 12,top: 12),child: Stack(children: [
                Positioned(
                    bottom: 0,
                    child: Image.asset('assets/images/ic_launcher_ios.jpg',width: 48,height: 48,)),
                // SizedBox(width: 10,),
                Positioned(

                  bottom: 0,
                  child: Container(alignment: Alignment.center,width: cellIndex>2?0:48,height: cellIndex>2?0:20,decoration: BoxDecoration(
                      color:cell_index>0?Color(0xff5ABDFF):Color(0xff2E6DFF) , // 底色
                      border: Border.all(
                        color: Color(0xff2E6DFF), //边框颜色
                        width: 0, //边框宽度
                      ), // 边色与边宽度
                      borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
                      //borderRadius: BorderRadius.only(
                      //  topRight: Radius.circular(10),
                      // bottomRight: Radius.circular(10)) //单独加某一边圆角
                      boxShadow: const [BoxShadow(
                        color: Color(0xfff0f0f0), //阴影颜色
                        blurRadius: 0, //阴影范围
                        spreadRadius: 0, //阴影浓度
                      ),
                      ]
                  ),child:
                  DSText(data: "TOP"+(cellIndex+1).toString(),style:TextStyle(color: Color(0xffffffff),fontSize: 12),textAlign: TextAlign.center)
                  ),
                ) ,

              ],),),
              SizedBox(width: 8,),
              ///标题，电话，地址
              Expanded(child: Container(padding: EdgeInsets.only(top: 12),color: Colors.white,child:Column(mainAxisAlignment: MainAxisAlignment.end,crossAxisAlignment: CrossAxisAlignment.start,children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    Container(child: Row(children: [
                      Container(constraints: BoxConstraints(
                        maxWidth: cellType==MemberType.Customer?MediaQuery.of(context).size.width-48-48-8*2-40:MediaQuery.of(context).size.width-48-48-8*3-40-90,
                      ),child: DSText(data: "天天咖啡店天天咖啡店天天咖啡店天天咖啡店",overflow: TextOverflow.ellipsis,maxLines: 1,style:TextStyle(color: Color(0xff27292B),fontSize: 14),textAlign: TextAlign.left)),
                      SizedBox(width: cellType==MemberType.Customer?0:8,),
                      Container(width: cellType==MemberType.Customer?0:90,height:cellType==MemberType.Customer?0:18,child: DSText(data: "13898765432",style:TextStyle(color: Color(0xff27292B),fontSize: 13),textAlign: TextAlign.left)),
                    ],),),
                    Container(width: 40,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [DSText(data: "详情",style:TextStyle(color: Color(0xffDADEE2),fontSize: 12),textAlign: TextAlign.right),Icon(Icons.arrow_forward_ios,color:Color(0xffDADEE2) ,size:12 ,)])
                    )
                  ],),
                SizedBox(height: 4,),
                Container(decoration: BoxDecoration(
                    color: cellType==MemberType.Customer?Colors.white:cellType==MemberType.Agent?Color(0xff2E6DFF):cellType==MemberType.SharesPartner?Color(0xff5ABDFF):Color(0xff2E6DFF), // 底色
                    border: Border.all(
                      color: const Color(0xffffffff), //边框颜色
                      width: cellType==MemberType.Customer?0:0.5, //边框宽度
                    ), // 边色与边宽度
                    borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
                    //borderRadius: BorderRadius.only(
                    //  topRight: Radius.circular(10),
                    // bottomRight: Radius.circular(10)) //单独加某一边圆角
                    boxShadow: const [BoxShadow(
                      color: Color(0xffffffff), //阴影颜色
                      blurRadius: 0, //阴影范围
                      spreadRadius: 0, //阴影浓度
                    ),
                    ]
                ),alignment: cellType==MemberType.Customer?Alignment.centerLeft:Alignment.center,width:cellType==MemberType.Customer?100:cellType==MemberType.Agent?48:72,height:20 ,child: DSText(data: cellType==MemberType.Customer?"手机号码***":cellType==MemberType.Agent?"代理商":cellType==MemberType.SharesPartner?"共享合伙人":"事业合伙人",style:TextStyle(color: cellType==MemberType.Customer?Color(0xff27292B):Color(0xffffffff),fontSize: cellType==MemberType.Customer?13:12),textAlign: TextAlign.left))
              ],),))
            ],
            ),
          ),

          // ///数据
          // ///
          // GridView.extent(
          //     maxCrossAxisExtent: 150.0,
          //     padding: const EdgeInsets.all(4.0),
          //     mainAxisSpacing: 4.0,
          //     crossAxisSpacing: 4.0,
          //     children: [Image.asset('assets/images/ic_launcher_ios.jpg',width: 48,height: 48,)]
          // ),
          SizedBox(height: 13,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                  width: (cellType==MemberType.Agent||cellType==MemberType.SharesPartner||cellType==MemberType.Merchant)?(MediaQuery.of(context).size.width-44)/2:(MediaQuery.of(context).size.width-44)/3,
                  height: 50,
                  child: layoutItem(
                      context, 0, cellType==MemberType.Agent?cellItemListAgent[0]:cellType==MemberType.Merchant?cellItemListMerchant[0]:cellType==MemberType.CareerPartner?cellItemListCareerPartner[0]:cellType==MemberType.SharesPartner?cellItemListSharesPartner[0]:cellItemListCustomer[0], this.cell_index.toString())),
              Container(
                  width: (cellType==MemberType.Agent||cellType==MemberType.SharesPartner||cellType==MemberType.Merchant)?(MediaQuery.of(context).size.width-44)/2:(MediaQuery.of(context).size.width-44)/3,
                  height: 50,
                  child: layoutItem(
                      context, 0, cellType==MemberType.Agent?cellItemListAgent[1]:cellType==MemberType.Merchant?cellItemListMerchant[1]:cellType==MemberType.CareerPartner?cellItemListCareerPartner[1]:cellType==MemberType.SharesPartner?cellItemListSharesPartner[1]:cellItemListCustomer[1], this.cell_index.toString())),
              if (cellType==MemberType.Agent||cellType==MemberType.SharesPartner||cellType==MemberType.Merchant) Container(width: 0,height: 0,) else Container(
                  width: (MediaQuery.of(context).size.width-44)/3,
                  height: 50,
                  child: layoutItem(
                      context, 0, cellType==MemberType.CareerPartner?cellItemListCareerPartner[2]:cellItemListCustomer[2], this.cell_index.toString())),
            ],
          ),
          if (cellType==MemberType.Agent) Container(width: 0,height: 0,) else Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                  width: (cellType==MemberType.SharesPartner||cellType==MemberType.Merchant)?(MediaQuery.of(context).size.width-44)/2:(MediaQuery.of(context).size.width-44)/3,
                  height: 50,
                  child: layoutItem(
                      context, 0, cellType==MemberType.CareerPartner?cellItemListCareerPartner[3]:cellType==MemberType.Customer?cellItemListCustomer[3]:cellType==MemberType.Merchant?cellItemListMerchant[2]:cellItemListSharesPartner[2], this.cell_index.toString())),
              Container(
                  width: (cellType==MemberType.SharesPartner||cellType==MemberType.Merchant)?(MediaQuery.of(context).size.width-44)/2:(MediaQuery.of(context).size.width-44)/3,
                  height: 50,
                  child: layoutItem(
                      context, 0, cellType==MemberType.CareerPartner?cellItemListCareerPartner[4]:cellType==MemberType.Customer?cellItemListCustomer[4]:cellType==MemberType.SharesPartner?cellItemListSharesPartner[3]:"", cellType==MemberType.Merchant?"":this.cell_index.toString())),
              if (cellType==MemberType.SharesPartner||cellType==MemberType.Merchant) Container(width: 0,height: 0,) else Container(
                  width: (MediaQuery.of(context).size.width-44)/3,
                  height: 50,
                  child: layoutItem(
                      context, 0, "", "")),
            ],
          )
        ],
      ),
    );
  }

  Widget layoutItem(BuildContext context,int index,String title,String subStr){
    return Column(children: [
      DSText(
          data: title,
          maxLines: 1,
          style: TextStyle(color: Color(0xff858C96), fontSize: 13),
          textAlign: TextAlign.left),
      SizedBox(height: 5,),
      DSText(
          data: subStr,
          maxLines: 1,
          style: TextStyle(color: Color(0xff27292B), fontSize: 14),
          textAlign: TextAlign.left),
    ],);
  }


}
