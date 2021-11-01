import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

class MemberCardListCell extends StatelessWidget {
  final int index;
  final MemberCardListList model;
  const MemberCardListCell({Key? key,required this.index,required this.model}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print(model.remarks);
    return Container(
      width: MediaQuery.of(context).size.width-24,
      height: 88,
      child: Expanded(
        child: Stack(
          children: [

            Positioned(child: ClipRRect(borderRadius: BorderRadius.circular(12),child: Image.network(model.mainImg.toString(),fit: BoxFit.fill,)),top: 0,left: 0,right: 0,bottom: 0,),//Image.asset(this.index==0?"assets/images/hb1.png":this.index==1?"assets/images/hb2.png":this.index==2?"assets/images/hb3.png":this.index==3?"assets/images/hb4.png":this.index==4?"assets/images/hb5.png":"assets/images/hb6.png",fit: BoxFit.fill,),top: 0,left: 0,right: 0,bottom: 0,),
            Positioned(child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(width: 12,),
                ClipRRect(borderRadius: BorderRadius.circular(24),child:Image.network(model.headImg.toString(),width: 48,height: 48,)), //Image.asset("assets/images/ic_launcher_ios.jpg",width: 48,height: 48,)),
                SizedBox(width: 10,),
                Container(
                  constraints:BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width-24-24-48-10,
                    maxHeight:78,
                  ),
                  child: DSText(data: model.name,overflow:TextOverflow.clip,maxLines: 5,style: TextStyle(
                    color: model!=null&&model.remarks!=null?(model.remarks=="blue"?Color(0xffffffff):model.remarks=="blackGold"?Color(0xffEDDBB9):model.remarks=="lavender"?Color(0xffffffff):model.remarks=="golden"?Color(0xff37424D):model.remarks=="black"?Color(0xffffffff):Color(0xffffff)):Color(0xffffff), //设置字体颜色
                    //设置字体颜色
                    fontSize: 14, //设置字体大小

                  )),
                )
              ],
            ),top: 0,left: 0,bottom: 0,right: 0,)
          ],
        ),
      ),

    );
  }
}
