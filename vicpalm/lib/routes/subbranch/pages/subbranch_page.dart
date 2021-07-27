import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/pages/subbranch_cell_page.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/search/search.dart';

///
@GetXRouteGetPage(name: SubbranchPageKeys.subbranchPage)
class SubbranchPage extends GetView<dynamic> {
  /// 设置控制器
  // final _settingController = Get.find<SettingController>();
///
  List<String> list = [
    '基本信息',
    '密码修改',
    '支付密码',
    '认证中心',
    '使用手册',
    '隐私政策',
    '清除缓存',
    '版本说明',
    '退出登录'
  ];

  ///
  List<String> cellItemList = [
    '总营业额(元)',
    '订单(个)',
    '客户量(人)',

  ];

  void _getMoreData(int index) {
    //   Future.delayed(Duration(milliseconds: 300)).then((e) {
    //     setState(() {
    //       /*往集合里添加10条数据*/
    //       indexs.addAll(List.generate(10, (i) {
    //         return index + i;
    //       }));
    //     });
    //   });
    // }
  }

  void tapAction(int index, BuildContext context) {
    // Get.toNamed<dynamic>(SettingPageKeys.versionDsc);
    print(index);
    DSPopoverActions(
      children: <Widget>[
        DSPopoverAction(
          icon: Icons.add,
          text: '新增',
          onPress: onPress,
        ),
        DSPopoverAction(
          icon: Icons.edit,
          text: '修改',
          onPress: onPress,
        ),
        DSPopoverAction(
          icon: Icons.delete,
          text: '删除',
          onPress: onPress,
        ),
        DSPopoverAction(
          icon: Icons.add,
          text: '新增',
          onPress: onPress,
        ),
        DSPopoverAction(
          icon: Icons.edit,
          text: '修改',
          onPress: onPress,
        ),
        DSPopoverAction(
          icon: Icons.delete,
          text: '删除',
          onPress: onPress,
        ),
      ],
    );
    print(context);
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {


    return Scaffold(

      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(

          title: Text("商家雷达",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),

      body: Column(
        children: [
          GestureDetector(
            onTap: (){Get.toNamed<dynamic>(SubbranchPageKeys.subbranchSearchPage);},
            child: Container(

              // color: Colors.white,
              margin: EdgeInsets.only(top: 5),
              padding: EdgeInsets.only(left: 10),
              width: MediaQuery.of(context).size.width-32,
              height: 32,
              decoration: BoxDecoration(



                  color: Colors.white, // 底色
                  border: Border.all(
                    color: const Color(0xfff0f0f0), //边框颜色
                    width: 0.5, //边框宽度
                  ), // 边色与边宽度
                  borderRadius: BorderRadius.circular(16), // 圆角也可控件一边圆角大小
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
              child: Row(
                children: [
                  Image.asset('assets/images/icon_search@3x.png',width: 16,height: 16),
                  SizedBox(width: 10,),
                  const Text("请输入关键字",
                      style: TextStyle(
                          color: Color(0xffabb1bb), //设置字体颜色
                          fontSize: CustomTheme.fontSize12,
                          fontFamily: CustomTheme.fontFamily//设置字体大小ß
                      ))
                ],
              ),
            ),
          ),
          SizedBox(
            height: 5,
          ),
          Container(
            height: 40,
            width: MediaQuery.of(context).size.width - 20,
            child: Row(
              children: [
                Container(
                  width:100,
                  child: Stack(

                    alignment: AlignmentDirectional.centerStart,
                    children: [DSPopoverButton(
                      popoverBuilder: (context) {
                        void onPress() {}

                        return Container(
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
                          child: DSPopoverActions(
                            children: <Widget>[
                              DSPopoverAction(
                                // icon: Icons.add,
                                text: '总营业额',
                                onPress: onPress,
                              ),
                              DSPopoverAction(
                                // icon: Icons.edit,
                            buttonThemeData:DSButtonThemeData(buttonNormalTypeBackgroundColor:Color(0xfff0f0f0)),
                            text: '总客户量',
                            onPress: onPress,
                          )
                        ],
                      ),
                    );
              },
              child: DSText(data: "营业总额"),
            ),
                      Positioned(right: 10,child: Icon(Icons.arrow_drop_down,color: Colors.white,)),
                    ],
                  ),
                ),

               Container(
                 padding: EdgeInsets.only(left: 10,right: 10),
                 height: 24,
               child: Row(children: [
                 Image.asset('assets/images/icon_search@3x.png',width: 12,height: 12),
                 SizedBox(width: 10,),
                 GestureDetector(child:DSText(data: "2021-01-01",style:TextStyle(color: Color(0xff858C96),fontSize: 12) ,),onTap: (){
    DSDatetimePicker.show(
    visibleItemCount: 6,
    type: DSDatetimePickerType.date,
    onConfirm: (str) =>
    {
    print(str)
    });
    } ,),
                 SizedBox(width: 10,),
                 GestureDetector(child:DSText(data: "~",style:TextStyle(color: Color(0xff858C96),fontSize: 12) ,) ,),
                 SizedBox(width: 10,),
                 GestureDetector(child:DSText(data: "2021-01-01",style:TextStyle(color: Color(0xff858C96),fontSize: 12) ,),onTap: (){
    DSDatetimePicker.show(
    visibleItemCount: 6,
    type: DSDatetimePickerType.date,
    onConfirm: (str) =>
    {
    print(str)
    });
    } ,),
               ]),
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
               ),
              ]),
          ),
          Expanded(
              child: ListView.separated(
                  padding: const EdgeInsets.only(left: 12,right: 12),
                  itemCount: list.length,
                  separatorBuilder: (context, index) {
                    return Container(
                      color: const Color(0xfff5f5f5),
                      height: 10,
                    );
                  },
                  itemBuilder: (context, index) {
                    /*加载到底部时且集合数量小于100的话，获取更多数据*/
                    if (index == list.length - 1 && list.length < 100) {
                      _getMoreData(index);
                    }

                    return SubbranchCell(cell_index: index);//layoutCell(context,index);
                  })
          ),

        ],
      ),
      // ),
    );
  }

  void onPress() {}

  // ///绘制cell
  // Widget layoutCell(BuildContext context,int index){
  //   return Container(
  //
  //     width: MediaQuery.of(context).size.width-24,
  //     height: 180,
  //       decoration: BoxDecoration(
  //           color: Colors.white, // 底色
  //           border: Border.all(
  //             color: const Color(0xfff0f0f0), //边框颜色
  //             width: 0.5, //边框宽度
  //           ), // 边色与边宽度
  //           borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
  //           //borderRadius: BorderRadius.only(
  //           //  topRight: Radius.circular(10),
  //           // bottomRight: Radius.circular(10)) //单独加某一边圆角
  //           boxShadow: const [BoxShadow(
  //             color: Color(0xfff0f0f0), //阴影颜色
  //             blurRadius: 2, //阴影范围
  //             spreadRadius: 12, //阴影浓度
  //           ),
  //           ]
  //       ),
  //     child: Column(
  //       children: [
  //         ///头像一行
  //         Container(
  //           height: 60,
  //           padding: EdgeInsets.only(right: 12),
  //           child: Row(children: [
  //             Container(width: 60,padding: EdgeInsets.only(left: 12,top: 12),child: Stack(children: [
  //               Positioned(
  //                   bottom: 0,
  //                   child: Image.asset('assets/images/ic_launcher_ios.jpg',width: 48,height: 48,)),
  //               // SizedBox(width: 10,),
  //                Positioned(
  //                 bottom: 0,
  //                 child: Container(alignment: Alignment.center,width: index>2?0:48,height: index>2?0:20,decoration: BoxDecoration(
  //                     color:index==0?Color(0xff2E6DFF):Color(0xff5ABDFF) , // 底色
  //                     border: Border.all(
  //                       color: index==0?Color(0xff2E6DFF):Color(0xff5ABDFF), //边框颜色
  //                       width: 0, //边框宽度
  //                     ), // 边色与边宽度
  //                     borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
  //                     //borderRadius: BorderRadius.only(
  //                     //  topRight: Radius.circular(10),
  //                     // bottomRight: Radius.circular(10)) //单独加某一边圆角
  //                     boxShadow: const [BoxShadow(
  //                       color: Color(0xfff0f0f0), //阴影颜色
  //                       blurRadius: 0, //阴影范围
  //                       spreadRadius: 0, //阴影浓度
  //                     ),
  //                     ]
  //                 ),child:
  //                 DSText(data: index>2?"":"TOP"+(index+1).toString(),style:TextStyle(color: Color(0xffffffff),fontSize: 12),textAlign: TextAlign.center)
  //                 ),
  //               ) ,
  //
  //             ],),),
  //             SizedBox(width: 8,),
  //             ///标题，电话，地址
  //             Expanded(child: Container(padding: EdgeInsets.only(top: 12),color: Colors.white,child:Column(mainAxisAlignment: MainAxisAlignment.end,crossAxisAlignment: CrossAxisAlignment.start,children: [
  //               Row(
  //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                 crossAxisAlignment: CrossAxisAlignment.center,
  //                 children: [
  //
  //                 Container(child: Row(children: [
  //                   Container(constraints: BoxConstraints(
  //                     maxWidth: MediaQuery.of(context).size.width-48-48-8*3-40-90,
  //                   ),child: DSText(data: "天天咖啡店天天咖啡店天天咖啡店天天咖啡店",overflow: TextOverflow.ellipsis,maxLines: 1,style:TextStyle(color: Color(0xff27292B),fontSize: 14),textAlign: TextAlign.left)),
  //                   SizedBox(width: 8,),
  //                   Container(width: 90,child: DSText(data: "13898765432",style:TextStyle(color: Color(0xff27292B),fontSize: 13),textAlign: TextAlign.left)),
  //                 ],),),
  //                 Container(width: 40,child: Row(
  //                     mainAxisAlignment: MainAxisAlignment.end,
  //                     children: [DSText(data: "详情",style:TextStyle(color: Color(0xffDADEE2),fontSize: 12),textAlign: TextAlign.right),Icon(Icons.arrow_forward_ios,color:Color(0xffDADEE2) ,size:12 ,)])
  //                 )
  //               ],),
  //               SizedBox(height: 4,),
  //               Container(height:18 ,child: DSText(data: "广西南宁良庆区广西南宁良庆区广西南宁良庆区广西南宁良庆区广西南宁良庆区广西南宁良庆区",style:TextStyle(color: Color(0xff858C96),fontSize: 13),textAlign: TextAlign.left))
  //             ],),))
  //           ],
  //           ),
  //         ),
  //
  //         // ///数据
  //         // ///
  //         // GridView.extent(
  //         //     maxCrossAxisExtent: 150.0,
  //         //     padding: const EdgeInsets.all(4.0),
  //         //     mainAxisSpacing: 4.0,
  //         //     crossAxisSpacing: 4.0,
  //         //     children: [Image.asset('assets/images/ic_launcher_ios.jpg',width: 48,height: 48,)]
  //         // ),
  //         SizedBox(height: 13,),
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceAround,
  //           children: [
  //             Container(
  //                 width: 100,
  //                 height: 50,
  //                 child: layoutItem(
  //                     context, index, cellItemList[0], index.toString())),
  //             Container(
  //                 width: 100,
  //                 height: 50,
  //                 child: layoutItem(
  //                     context, index, cellItemList[1], index.toString())),
  //           ],
  //         ),
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceAround,
  //           children: [
  //             Container(
  //                 width: 100,
  //                 height: 50,
  //                 child: layoutItem(
  //                     context, index, cellItemList[2], index.toString())),
  //             Container(
  //                 width: 100,
  //                 height: 50,
  //                 child: layoutItem(
  //                     context, index, "", "")),
  //           ],
  //         )
  //       ],
  //     ),
  //   );
  // }
  //
  //
  // Widget layoutItem(BuildContext context,int index,String title,String subStr){
  //   return Column(children: [
  //      DSText(
  //               data: title,
  //               maxLines: 1,
  //               style: TextStyle(color: Color(0xff858C96), fontSize: 13),
  //               textAlign: TextAlign.left),
  //       SizedBox(height: 5,),
  //       DSText(
  //               data: subStr,
  //               maxLines: 1,
  //               style: TextStyle(color: Color(0xff27292B), fontSize: 14),
  //               textAlign: TextAlign.left),
  //     ],);
  // }



}
