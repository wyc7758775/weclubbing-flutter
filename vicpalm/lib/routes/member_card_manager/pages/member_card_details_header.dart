import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';


//注意 typedef 需要放在class外面
typedef IndexCallback = void Function(dynamic value);


class MemberCardDetailsHeader extends StatelessWidget {
  final int index;
  final IndexCallback onTapItem;
  const MemberCardDetailsHeader({Key? key,required this.index,required this.onTapItem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width-24,
      height: 170,
      child: Expanded(
        child: Stack(
          children: [

            Positioned(child: Image.asset(this.index==0?"assets/images/hb1.png":this.index==1?"assets/images/hb2.png":this.index==2?"assets/images/hb3.png":this.index==3?"assets/images/hb4.png":this.index==4?"assets/images/hb5.png":"assets/images/hb6.png",fit: BoxFit.fill,),top: 0,left: 0,right: 0,bottom: 0,),
            Positioned(child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 12,),
                ClipRRect(borderRadius: BorderRadius.circular(24),child: Image.asset("assets/images/ic_launcher_ios.jpg",width: 48,height: 48,)),
                SizedBox(width: 10,),

                Container(
                  // color: Colors.red,
                  constraints:BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width-24-24-48-10,
                    maxHeight:48,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    DSText(data: "广西掌胜科技集团有限公司（南宁 市分公司）",overflow:TextOverflow.clip,maxLines: 5,style: TextStyle(
                      color: Color(0xffffffff), //设置字体颜色
                      fontSize: 12, //设置字体大小
                    )),
                    Container(color: Colors.white,height: 1,width: 100,),
                    DSText(data: "升级VIP2还需成长值",overflow:TextOverflow.clip,maxLines: 5,style: TextStyle(
                      color: Color(0xffffffff), //设置字体颜色
                      fontSize: 11, //设置字体大小
                    ))
                  ],)

                  ,
                ),


              ],
            ),top: 16,left: 0,bottom: 0,right: 0,),
            Positioned(child: Container(height: 70,width: 100,
            padding: EdgeInsets.only(left: 12,right: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    buildItem(context, 111, "积分"),
                    Container(
                      width: 1,
                      height: 48,
                      color: Colors.white,
                    ),
                    buildItem(context, 111, "成长值"),
                    Container(
                      width: 1,
                      height: 48,
                      color: Colors.white,
                    ),
                    buildItem(context, 111, "预充值"),
                  ],
                ),
              ),
              left: 0,
              right: 0,
              bottom: 0,
            )
          ],
        ),
      ),

    );
  }

  Widget buildItem(BuildContext context,int value,String title){
    return GestureDetector(
      onTap: (){
        this.onTapItem(title);
      },
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DSText(data: "1232",overflow:TextOverflow.clip,maxLines: 5,style: TextStyle(
              color: Color(0xffffffff), //设置字体颜色
              fontSize: 16, //设置字体大小
            )),
            DSText(data: title,overflow:TextOverflow.clip,maxLines: 5,style: TextStyle(
              color: Color(0xffffffff), //设置字体颜色
              fontSize: 12, //设置字体大小
            ))
          ],
        ),
      ),
    );
  }

  Widget buildCommontCell(BuildContext context,int value,String title){
    return Container(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          DSText(data: "1232",overflow:TextOverflow.clip,maxLines: 5,style: TextStyle(
            color: Color(0xffffffff), //设置字体颜色
            fontSize: 16, //设置字体大小
          )),
          Icon(Icons.arrow_forward_ios)
        ],
      ),
    );
  }



}
