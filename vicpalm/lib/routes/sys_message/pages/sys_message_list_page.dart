import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/bindings/sys_message_list_page_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';

import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/button/button.dart';
import 'package:weclubbing_design/widgets/datetime_picker/datetime_picker.dart';
import 'package:weclubbing_design/widgets/loader/loader.dart';
import 'package:weclubbing_design/widgets/popover/popover.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
export 'package:com_weclubbing_vicpalm/routes/sys_message/bindings/sys_message_list_page_binding.dart';
<<<<<<< HEAD
export 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
=======
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/member_card_list_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
>>>>>>> 587d07641ee18935b3443502b10be4c457993eae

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
                backgroundColor: Colors.white,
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
                            Icons.settings, size: 24, color: Colors.white,),
                          width: 40,
                          height: 40,
                          // padding: EdgeInsets.only(left: 10),
                          decoration: BoxDecoration(
                            color: Colors.red, // 底色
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
                  height: 40,
                  width: MediaQuery
                      .of(context)
                      .size
                      .width - 20,
                  child: Row(children: [
                    Container(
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
                                    color: const Color(0xfff0f0f0), //边框颜色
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
                                color: Colors.white,
                              )),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 10, right: 10),
                      height: 24,
                      child: Row(children: [
                        Image.asset('assets/images/icon_search.png',
                            width: 12, height: 12),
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
                  ]
                  ),
                  ),
                Expanded(
                  child: DSLoader.withRefresher(
                    emptyWidget: Container(color: Colors.red,),
                        request: () async {
                          // await _promoteController.incomeRequest();
                          return const DSLoaderEvent.done();
                        },
<<<<<<< HEAD
                        onRefresh: () async {

                        },
                        builder: (BuildContext context) {
                          return DSList<dynamic>.list(
                            requestNetworkData: (int pageIndex) async {
                              // if (page == 1) {
                              //   mapDataList.clear();
                              // }
                              List<dynamic> result = <dynamic>[];
                              // if (keyWordController.text.isNotEmpty) {
                              //   result = await controller.getProjectMapAround(
                              //       key: keyWordController.text, city: city.value);
                              // } else {
                              //   result = await controller.getProjectMapAround(
                              //       lat: lat.value,
                              //       city: city.value,
                              //       lng: lng.value,
                              //       limit: 10,
                              //       key: tabIndex.value == 99 ? " " : titles[tabIndex.value]);
                              // }

                              // mapDataList.addAll(result);
=======
                        // key: tfKey ,
                        // maxLength:12,
                        textAlignVertical: TextAlignVertical.center,
                        decoration: const InputDecoration(
                            hintText: "搜索公司名寻找会员卡",
                            counterText: "",
                            // border: OutlineInputBorder(
                            //     borderRadius:
                            //         BorderRadius.circular(5.0),
                            //     borderSide:  BorderSide()),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.transparent),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.transparent),
                            )),
                      ),
                    )),
              ],
            ),
            body: Obx(() {
              return EasyRefresh(
                onRefresh: () async {
                  pageIndex = 1;
                  getDataFromService();
                },
                onLoad: () async {
                  pageIndex = pageIndex + 1;
                  getDataFromService();
                },
                child: ListView.separated(
                    padding:
                        const EdgeInsets.only(left: 12, right: 12, top: 10),
                    itemCount: _memberCardListController.memberCardList.length,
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
                          Get.toNamed<dynamic>(
                              MemberCardManagerKeys.memberCardDetailsManager,
                              arguments: _memberCardListController
                                  .memberCardList[index]);
                        },
                        child: MemberCardListCell(
                          index: index,
                          model:
                              _memberCardListController.memberCardList[index],
                        ),
                      ); //layoutCell(context,index);
                    }),
              );
            }),
          )),
    );

    // );
  }
>>>>>>> 587d07641ee18935b3443502b10be4c457993eae

                              return DSListRequestNetworkResult<dynamic>(
                                data: result,
                              );
                            },
                            itemBuilder: (dynamic item, int index) {
                              // final item = mapDataList[index];
                              // if (index == 0 && _mapController != null) {
                              //   final temp = item.location.toString().split(",");
                              //   Future.delayed(const Duration(milliseconds: 300), () {
                              //     lat(double.parse(temp[1]));
                              //     lng(double.parse(temp[0]));
                              //     isMove = true;
                              //     _mapController!.moveCamera(
                              //         CameraUpdate.newLatLngZoom(LatLng(lat.value, lng.value), 14));
                              //   });
                              // }
                              return DSTouchable(
                                onPress: () {
                                  Get.back(result: item);
                                },
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(color: DSColors.color_F8),
                                    ),
                                    color: DSColors.white,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            "2",
                                            style: TextStyle(color: DSColors.black, fontSize: 14),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        "1",
                                        style: TextStyle(color: DSColors.black9, fontSize: 12),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                )


                  ],
                )
            )
        ));
  }

}
