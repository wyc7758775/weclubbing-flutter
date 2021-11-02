import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/list_title_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/bindings/sys_message_list_page_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/pages/sys_message_list_cell.dart';
export 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';

import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/button/button.dart';
import 'package:weclubbing_design/widgets/datetime_picker/datetime_picker.dart';
import 'package:weclubbing_design/widgets/loader/loader.dart';
import 'package:weclubbing_design/widgets/popover/popover.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
export 'package:com_weclubbing_vicpalm/routes/sys_message/bindings/sys_message_list_page_binding.dart';

export 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';




@GetXRouteGetPage(
    name: SysMessagePageKeys.sysMsglistPage, binding: SysMessageListPageBinding)
class SysMessageListPage extends GetView<dynamic>
    with WidgetsBindingObserver, UserService {
  final startTime = (DateTime(2017, 1, 1).format(format: "yyyy-MM-dd") +
      " 00:00:00" as String)
      .obs;
  final endtTime =
      (DateTime.now().format(format: "yyyy-MM-dd") + " 23:59:59" as String).obs;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus!.unfocus();
        },
        child: Container(
          // decoration: BoxDecoration(
          //   color: Colors.white,
          //   image: DecorationImage(
          //     alignment: Alignment.topCenter,
          //     image: AssetImage('assets/images/bg.png'),
          //     fit: BoxFit.fitWidth,
          //   ),
          // ),
            child: Scaffold(
                backgroundColor: Color(0xfff0f0f0),
                appBar: AppBar(
                  leading: new IconButton(
                    icon: new Icon(
                      Icons.arrow_back_ios,
                      color: Colors.black,
                    ),
                    onPressed: () => {Navigator.of(context).pop('刷新')},
                  ),
                  elevation: 0,
                  backgroundColor: Colors.white,
                  centerTitle: true,
                  title:
    const Text(
    "系统通知",
    style: TextStyle(
    fontSize: 16,
    color: Colors.black,
    ),
    ),
                  actions: [
                    Container(

                        width: 40,

                        alignment: Alignment.center,
                        // color:Colors.red ,
                        child: Container(
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.settings, size: 24, color: Colors.grey,),
                          width: 40,
                          height: 40,
                          // padding: EdgeInsets.only(left: 10),
                          decoration: BoxDecoration(
                            color: Colors.white, // 底色
                            border: Border.all(
                              color: const Color(0xfff0f0f0), //边框颜色
                              width: 0.5, //边框宽度
                            ), // 边色与边宽度
                            borderRadius: BorderRadius.circular(
                                30), // 圆角也可控件一边圆角大小

                          ),

                        )),
                  ],
                ),
                body:

                Column(children: [

                  Container(
                    padding: EdgeInsets.only(left: 12,right: 12),
                    color: Colors.white,
                  height: 40,
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  child: Row(children: [
                    Container(
                      color: Colors.white,
                      width: 100,
                      child: Stack(
                        alignment: AlignmentDirectional.centerStart,
                        children: [
                          DSPopoverButton(

                            popoverBuilder: (context) {
                              void onPress() {}

                              return Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  // 底色
                                  border: Border.all(
                                    color: const Color(0xffffffff), //边框颜色
                                    width: 0.5, //边框宽度
                                  ),
                                  // 边色与边宽度
                                  borderRadius: BorderRadius.circular(12),
                                  // boxShadow: const [
                                  //   BoxShadow(
                                  //     color: Color(0xfff0f0f0), //阴影颜色
                                  //     blurRadius: 2, //阴影范围
                                  //     spreadRadius: 12, //阴影浓度
                                  //   ),
                                  // ]
                                ),
                                child: DSPopoverActions(
                                  children: <Widget>[
                                    DSPopoverAction(
                                      // icon: Icons.add,
                                      buttonThemeData: DSButtonThemeData(
                                          buttonNormalTypeBackgroundColor:
                                          Colors.white
                                      ),
                                      text: '总营业额',
                                      onPress: () {
                                        // orderValue("amount");
                                        // pageIndex = 1;
                                        // getDataFromService();
                                      },
                                    ),
                                    DSPopoverAction(
                                      // icon: Icons.edit,
                                      buttonThemeData: DSButtonThemeData(
                                          buttonNormalTypeBackgroundColor:
                                          Colors.white
                                      ),
                                      text: '总客户量',
                                      onPress: () {
                                        // orderValue("userCount");
                                        // pageIndex = 1;
                                        // getDataFromService();
                                      },
                                    )
                                  ],
                                ),
                              );
                            },
                            child: Obx(() {
                              return DSText(
                                  data:
                                      startTime.value.substring(0,0)+"条件筛选"
                                  // orderValue.value == "amount"
                                  //     ?
                                  // "营业总额"
                                // : "总客户量"
                              );
                            }),
                          ),
                          Positioned(
                              right: 10,
                              child: Icon(
                                Icons.arrow_drop_down,
                                color: Colors.grey,
                              )),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 10, right: 10),
                      height: 24,
                      child: Row(children: [
                        // Image.asset('assets/images/icon_search.png',
                        //     width: 12, height: 12),
                        // SizedBox(
                        //   width: 10,
                        // ),
                        GestureDetector(
                          child: Obx(() {
                            return Container(
                              constraints: BoxConstraints(
                                maxWidth: 80,
                              ),
                              child: DSText(
                                data: startTime.substring(0, 10),
                                style: TextStyle(
                                    color: Color(0xff858C96), fontSize: 12),
                              ),
                            );
                          }),
                          onTap: () {
                            DSDatetimePicker.show(
                                visibleItemCount: 6,
                                type: DSDatetimePickerType.date,
                                onConfirm: (str) {
                                  // String dateString = DateFormat("yyyy-MM-dd").format(str).toString()+" 00:00:00";
                                  String dateString =
                                      str.format(format: "yyyy-MM-dd") +
                                          " 00:00:00";
                                  startTime(dateString);
                                  print(
                                      "startTime" + startTime.toString());
                                  // pageIndex = 1;
                                  // getDataFromService();
                                });
                          },
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        GestureDetector(
                          child: DSText(
                            data: "~",
                            style:
                            TextStyle(color: Color(0xff858C96), fontSize: 12),
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        GestureDetector(
                          child: Obx(() {
                            return Container(
                              constraints: BoxConstraints(
                                maxWidth: 80,
                              ),
                              child: DSText(
                                data: endtTime.substring(0, 10), //"2021-01-01",
                                style: TextStyle(
                                    color: Color(0xff858C96), fontSize: 12),
                              ),
                            );
                          }),
                          onTap: () {
                            DSDatetimePicker.show(
                                visibleItemCount: 6,
                                type: DSDatetimePickerType.date,
                                onConfirm: (str) {
                                  //

                                  //引入import 'package:intl/intl.dart';
                                  // DateTime date = DateTime(2020, 9, 1);
                                  // String dateString = DateFormat("yyyy-MM-dd").format(date).toString();
                                  // print(dateString);//2020-09-01
                                  //
                                  // DateTime date = DateTime.now();
                                  // String dateString = DateFormat("yyyy-MM-dd HH:mm:ss").format(date).toString();
                                  // print(dateString);

                                  // String _time = "2020-8-15  16:00:00.00000";//注意格式否则在DateTime.parse()时会报错
                                  // var _strtimes = DateTime.parse(_time );//首先先将字符串格式的时间转为DateTime类型，因为millisecondsSinceEpoch方法转换要求为该格式
                                  // var _intendtime = _strtimes .millisecondsSinceEpoch;//方法一
                                  // var _intendtime =  DateTime.fromMillisecondsSinceEpoch(_strtimes );//方法二

                                  // String dateString = DateFormat("yyyy-MM-dd").format(str).toString()+" 23:59:59";
                                  String dateString =
                                      str.format(format: "yyyy-MM-dd") +
                                          " 23:59:59";
                                  endtTime(dateString);
                                  print("endtTime" + endtTime.toString());
                                  // pageIndex = 1;
                                  // getDataFromService();
                                });
                          },
                        ),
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
                        // boxShadow: const [
                        //   BoxShadow(
                        //     color: Color(0xfff0f0f0), //阴影颜色
                        //     blurRadius: 2, //阴影范围
                        //     spreadRadius: 12, //阴影浓度
                        //   ),
                        // ]
                      ),

                    ),
                    Container(
                      width: 60,
                      child: GestureDetector(
                        onTap: () {
                          showDialog<Null>(
                            context: context,
                            builder: (BuildContext context) {
                              return new SimpleDialog(
                                title: Container(
                                    width: MediaQuery.of(context).size.width,
                                    alignment: Alignment.center,
                                    child: new Text('选择时间')),

                                children: <Widget>[

                                  Container(
                                    height:60,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,children: [
                                      new SimpleDialogOption(
                                        child: new Text('起始日期',style: TextStyle(fontSize: 14)),
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                      ),
                                      new Text('至',style: TextStyle(fontSize: 12),),
                                      new SimpleDialogOption(
                                        child: new Text('结束日期',style: TextStyle(fontSize: 14,color: Colors.blue)),
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                      ),
                                    ],),
                                  ),
                                  Container(height: 1,color: Colors.grey ,),
                                  SizedBox(height: 10,),
                                  Container(
                                    color: Colors.white,
                                    height:40,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [
                                        new SimpleDialogOption(
                                          child: new Text('取消',style: TextStyle(fontSize: 14)),
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                        ),
                                        Container(height: 40,width: 1,color: Colors.grey ,),
                                        new SimpleDialogOption(
                                          child: new Text('确定',style: TextStyle(fontSize: 14,color: Colors.blue)),
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                        ),
                                      ],),
                                  )

                                ],
                              );
                            },
                          ).then((val) {
                            print(val);
                          });
                        },
                        child: Container(
                          color: Colors.white,
                          child: new Text('|管理',style: TextStyle(fontSize: 10),),

                        ),
                      ),
                    )
                  ]
                  ),
                  ),
                Expanded(
                  child:  ListView.separated(
                      padding: const EdgeInsets.only(left: 12, right: 12, top: 10),
                      itemCount: 10,
                      separatorBuilder: (context, index) {
                        return Container(
                          // color: const Color(0xfff5f5f5),
                          height: 10,
                        );
                      },
                      itemBuilder: (context, index) {
                        // /*加载到底部时且集合数量小于100的话，获取更多数据*/
                        // if (index == list.length - 1 && list.length < 100) {
                        //   _getMoreData(index);
                        // }

                        return GestureDetector(
                          onTap: () {
//                        Get.toNamed<dynamic>(BusinessTeamManagerPageKeys.businessTeamManager);
//                             Get.toNamed<dynamic>(
                                // MemberCardManagerKeys.memberCardDetailsManager,
                                // arguments: _memberCardListController
                                //     .memberCardList[index]);
                          },
                          child: SysMessageListCell(cell_index: index,),
                        ); //layoutCell(context,index);
                      })
                )


                  ],
                )
            )
        ));
  }








}
