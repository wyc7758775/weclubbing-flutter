import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

//定义枚举类型
enum MemberType {
  Merchant, CareerPartner,SharesPartner,Customer
}
///
class MemberCell extends StatelessWidget {
  final MemberType memberType ;
  final int cell_index ;

  MemberCell({Key? key, required this.memberType, required this.cell_index})
      : super(key: key);


  ///
  List<String> cellItemListMerchant = [
    '总营业额(元)',
    '订单(个)',
    '客户量(人)',

  ];
  ///
  List<String> cellItemListCareerPartner = [
    '总营业额(元)',
    '订单(个)',
    '客户量(人)',

  ];
  ///
  List<String> cellItemListSharesPartner = [
    '总营业额(元)',
    '订单(个)',
    '客户量(人)',

  ];
  ///
  List<String> cellItemListCustomer = [
    '总营业额(元)',
    '订单(个)',
    '客户量(人)',

  ];

  @override
  Widget build(BuildContext context) {
    return layoutCell(context,this.memberType,this.cell_index);
  }

  ///绘制cell
  Widget layoutCell(BuildContext context,MemberType cellType,int cell_index){
    return Container(

      width: MediaQuery.of(context).size.width-24,
      height: 180,
      decoration: BoxDecoration(
          color: Colors.white, // 底色
          border: Border.all(
            color: const Color(0xfff0f0f0), //边框颜色
            width: 0.5, //边框宽度
          ), // 边色与边宽度
          borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
          //borderRadius: BorderRadius.only(
          //  topRight: Radius.circular(10),
          // bottomRight: Radius.circular(10)) //单独加某一边圆角
          boxShadow: const [BoxShadow(
            color: Color(0xfff0f0f0), //阴影颜色
            blurRadius: 2, //阴影范围
            spreadRadius: 12, //阴影浓度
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
                  child: Container(alignment: Alignment.center,width: 48,height: 20,decoration: BoxDecoration(
                      color:Color(0xff2E6DFF) , // 底色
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
                  DSText(data: "TOP",style:TextStyle(color: Color(0xffffffff),fontSize: 12),textAlign: TextAlign.center)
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
                        maxWidth: MediaQuery.of(context).size.width-48-48-8*3-40-90,
                      ),child: DSText(data: "天天咖啡店天天咖啡店天天咖啡店天天咖啡店",overflow: TextOverflow.ellipsis,maxLines: 1,style:TextStyle(color: Color(0xff27292B),fontSize: 14),textAlign: TextAlign.left)),
                      SizedBox(width: 8,),
                      Container(width: 90,child: DSText(data: "13898765432",style:TextStyle(color: Color(0xff27292B),fontSize: 13),textAlign: TextAlign.left)),
                    ],),),
                    Container(width: 40,child: DSText(data: "详情 >",style:TextStyle(color: Color(0xffDADEE2),fontSize: 12),textAlign: TextAlign.right))
                  ],),
                SizedBox(height: 4,),
                Container(decoration: BoxDecoration(
                    color: Color(0xff2E6DFF), // 底色
                    border: Border.all(
                      color: const Color(0xfff0f0f0), //边框颜色
                      width: 0.5, //边框宽度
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
                ),alignment: Alignment.center,width:72,height:20 ,child: DSText(data: "事业合伙人",style:TextStyle(color: Color(0xffffffff),fontSize: 12),textAlign: TextAlign.left))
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
                  width: 100,
                  height: 50,
                  child: layoutItem(
                      context, 0, cellItemListMerchant[0], this.cell_index.toString())),
              Container(
                  width: 100,
                  height: 50,
                  child: layoutItem(
                      context, 0, cellItemListMerchant[1], this.cell_index.toString())),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                  width: 100,
                  height: 50,
                  child: layoutItem(
                      context, 0, cellItemListMerchant[2], this.cell_index.toString())),
              Container(
                  width: 100,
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
