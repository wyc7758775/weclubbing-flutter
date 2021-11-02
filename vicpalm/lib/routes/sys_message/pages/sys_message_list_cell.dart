import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

class SysMessageListCell extends StatelessWidget {
  ///
  final int cell_index;

  ///
  const SysMessageListCell({Key? key, required this.cell_index})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return cell_index%2==0?layoutViews(context, cell_index):layoutViews2(context, cell_index);
  }

  Widget layoutViews(BuildContext context, int cellIndex) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
          width: MediaQuery.of(context).size.width,
          height: 100,
          // padding: EdgeInsets.only(left: 12,right: 12,top: 10),
          color: Colors.white,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.only(left: 12,right: 12,top: 10),
                  color: Colors.white, height: 40, child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
              constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width-12*4-14-4-60
      ),
                    child: const DSText(
                        data: "深井冰送的话从vs顶级皮哦",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(color: Color(0xff999999), fontSize: 14),
                        textAlign: TextAlign.left),
                  ),
                  Row(children: [
                    Container(
      constraints: BoxConstraints(
      maxWidth: 55
      ),
                      child: const DSText(
                          data: "昨天",
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(color: Colors.grey, fontSize: 10),
                          textAlign: TextAlign.right),
                    ),
                    SizedBox(width: 3,),
                    ClipRRect(borderRadius: BorderRadius.circular(2),child: Container(width: 4,height: 4,color: Colors.red)),
                    Icon(Icons.arrow_forward_ios,size: 12.0,color: Colors.grey,)
                  ],)
                ],
              )),
              SizedBox(height: 10,),
              Container(
                constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width-12*4,
                ),
                alignment: Alignment.topLeft,
                child: const DSText(
                    data: "深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(color: Color(0xff27292B), fontSize: 14),
                    textAlign: TextAlign.left),
              )
            ],
          )),
    );
  }

  Widget layoutViews2(BuildContext context, int cellIndex) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
          width: MediaQuery.of(context).size.width,
          height: 140,
          // padding: EdgeInsets.only(left: 12,right: 12,top: 10),
          color: Colors.white,
          child: Column(
            children: [
              Container(
                  padding: EdgeInsets.only(left: 12,right: 12,top: 10),
                  color: Colors.white, height: 40, child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Row(
                    children: [
                      Row(children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            "http://t13.baidu.com/it/u=3639397351,4128600754&fm=224&app=112&f=JPEG?w=500&h=500&s=BC08EE165107F2FC5819157F0300307B",
                            scale: 1.0,
                            width: 20,
                            height: 20,
                          ),
                        ),
                        SizedBox(width: 10,),
                        Container(
                          constraints: BoxConstraints(
                              maxWidth: 100
                          ),
                          child: const DSText(
                              data: "深井冰送的话从vs顶级皮哦",
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: TextStyle(color: Color(0xff999999), fontSize: 14),
                              textAlign: TextAlign.left),
                        )
                      ],),

                      SizedBox(height: 10,),
                      Container(
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width-12*4-60-20-100-10,
                        ),
                        alignment: Alignment.centerRight,
                        child: const DSText(
                            data: "泥润护肤｜护肤生活频道",
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            style: TextStyle(color: Colors.grey, fontSize: 10),
                            textAlign: TextAlign.right),
                      )
                    ],
                  ),
                  Row(children: [
                    Container(
                      constraints: BoxConstraints(
                          maxWidth: 55
                      ),
                      child: const DSText(
                          data: "昨天",
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(color: Colors.grey, fontSize: 10),
                          textAlign: TextAlign.right),
                    ),
                    SizedBox(width: 3,),
                    ClipRRect(borderRadius: BorderRadius.circular(2),child: Container(width: 4,height: 4,color: Colors.red)),
                    Icon(Icons.arrow_forward_ios,size: 12.0,color: Colors.grey,)
                  ],)
                ],
              )),
              SizedBox(height: 10,),
              Container(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width-12*4,
                ),
                alignment: Alignment.topLeft,
                child: const DSText(
                    data: "深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(color: Color(0xff27292B), fontSize: 14),
                    textAlign: TextAlign.left),
              ),
              SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.only(left: 12,right: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width-12*4-80,
                    ),
                    alignment: Alignment.centerLeft,
                    child: const DSText(
                        data: "¥800",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        style: TextStyle(color: Colors.red, fontSize: 16),
                        textAlign: TextAlign.left),
                  ),
                  Container(
                  decoration: new BoxDecoration(
                  border: new Border.all(color: Color(0xFFFF0000), width: 0.5), // 边色与边宽度
                  color: Color(0xFFffffff), // 底色
                  //        borderRadius: new BorderRadius.circular((20.0)), // 圆角度
                  borderRadius: BorderRadius.circular(4), // 也可控件一边圆角大小
                  ),
                    constraints: BoxConstraints(
                      maxWidth: 70,
                    ),
                    alignment: Alignment.center,
                    child: const DSText(
                        data: "原价商品",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        style: TextStyle(color: Colors.red, fontSize: 14),
                        textAlign: TextAlign.center),
                  )
                ],),
              )
            ],
          )
      ),
    );
  }

}
