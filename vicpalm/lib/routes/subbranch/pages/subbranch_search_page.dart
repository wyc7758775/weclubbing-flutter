import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/controller/subbranch_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/pages/subbranch_cell_page.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/search/search.dart';

export 'package:com_weclubbing_vicpalm/routes/subbranch/constants/page_keys.dart';

///
@GetXRouteGetPage(name: SubbranchPageKeys.subbranchSearchPage)
class SubbranchSearchPage extends GetView<dynamic> with WidgetsBindingObserver {
  /// 设置控制器
  int pageIndex = 1;
  int into = 1;
  bool searchAction = false;

  final _subbranchController = SubbranchController();
  Map<String, dynamic> dic = Get.parameters;
  final searchStr = "".obs;
  final keyboardShow = false.obs;

  final dsSearch = DSSearch(
    placeholder: "请输入关键字",
    title: "654321",
    value: "123456",
    showIcon: true,
    showClear: true,
    onChange: (v) {},
  );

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

  void getDataFromService() {
    // _subbranchController.addData(searchStr.value);

    print("页面传值" + dic.toString());
    String merchantCode = "664726589724102245";
    if (dic.isNotEmpty && dic["merchantCode"] != null) {
      merchantCode = dic["merchantCode"] as String;
    }

    String userId = "20060";
    if (dic.isNotEmpty && dic["userId"] != null) {
      userId = dic["userId"] as String;
    }

    _subbranchController.searchSubbranchListAction(
        merchantCode: merchantCode,
        index: pageIndex.toString(),
        limit: "10",
        orderBy: "desc",
        orderValue: "amount",
        searchValue: searchStr.value.toString());
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    ///
    _subbranchController.getData();

    ///键盘监听
    WidgetsBinding.instance!.addObserver(this);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      if (MediaQuery.of(context).viewInsets.bottom == 0) {
        //关闭键盘
        print("关闭键盘");
        into = into + 1;
        keyboardShow(false);
      } else {
        //显示键盘
        print("显示键盘");
        into = into + 1;
        keyboardShow(true);
      }

      if (searchAction == true && keyboardShow.value == false) {
        getDataFromService();
      }

      searchAction = true;
      print("title" +
          dsSearch.title.toString() +
          "value" +
          dsSearch.value.toString() +
          "placeholder" +
          dsSearch.placeholder.toString());
    });

    return Scaffold(
      backgroundColor: const Color(0xfff8f8f8),
      appBar: DSNavBar(
          title: DSSearch(
            placeholder: "请输入关键字",
            value: searchStr.value,
            showIcon: true,
            showClear: false,
            onChange: (v) {
              searchStr(v);
            },
          ),
          actions: <Widget>[
            InkWell(
              onFocusChange: (v) {},
              onTap: () {
                searchAction = keyboardShow.value == false ? true : false;
                FocusManager.instance.primaryFocus!.unfocus();
                if (searchAction == true) {
                  getDataFromService();
                }
              },
              child: Obx(() {
                return Text(
                    keyboardShow.value == false && into != 1 ? "搜索" : "取消",
                    style: TextStyle(
                      color: Color(0xff27292B), //设置字体颜色
                      fontSize: 14, //设置字体大小
                    ));
              }),
            ),
            const SizedBox(
              width: 10,
            )
          ]),

      body: keyboardShow.value == false && into != 1
          ? GestureDetector(
              onTap: () {
                searchAction = false;
                FocusManager.instance.primaryFocus!.unfocus();
              },
              child: Container(
                color: Colors.white,
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DSText(
                        data: "历史记录",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style:
                            TextStyle(color: Color(0xff27292B), fontSize: 12),
                        textAlign: TextAlign.left),
                    SizedBox(height: 12),
                    Wrap(
                      runSpacing: 20,
                      spacing: 10,
                      direction: Axis.horizontal,
                      alignment: WrapAlignment.start,
                      runAlignment: WrapAlignment.start,
                      children: layoutItemList(context),
                    )
                  ],
                ),
              ),
            )
          : Obx(() {
              return Column(
                children: [
                  Expanded(
                      child: EasyRefresh(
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
                        itemCount:
                            _subbranchController.searchSubbranchList.length > 0
                                ? _subbranchController
                                    .searchSubbranchList.length
                                : 0,
                        separatorBuilder: (context, index) {
                          return Container(
                            // color: const Color(0xfff5f5f5),
                            height: 10,
                          );
                        },
                        itemBuilder: (context, index) {
                          /*加载到底部时且集合数量小于100的话，获取更多数据*/
                          // if (index == list.length - 1 && list.length < 100) {
                          //   _getMoreData(index);
                          // }

                          return SubbranchCell(
                            cell_index: index,
                            subbranchModel: _subbranchController
                                        .searchSubbranchList.length >
                                    0
                                ? _subbranchController
                                    .searchSubbranchList[index]
                                : SubbranchListList(),
                          );
                        }),
                  )),
                ],
              );
            }),
      // ),
    );
  }

  List<Widget> layoutItemList(BuildContext context) {
    List<Widget> l = [];
    for (int i = 0; i < 30; i++) {
      Widget c = ClipRRect(
          borderRadius: BorderRadius.circular(24.0), //弧度
          child: GestureDetector(
            onTap: () {
              searchAction = true;
              searchStr("666666");
              FocusManager.instance.primaryFocus!.unfocus();
            },
            child: Container(
              padding: EdgeInsets.only(top: 2),
              constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width / 3,
                  minWidth: 30,
                  minHeight: 20,
                  maxHeight: 20),
              color: Color(0xfff0f0f0),
              child: DSText(
                  data: i > 10
                      ? "TMGBD" + i.toString()
                      : i % 2 == 0
                          ? "历史记录叽叽喳喳"
                          : i.toString(),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: TextStyle(color: Color(0xff27292B), fontSize: 12),
                  textAlign: TextAlign.center),
            ),
          ));
      l.add(c);
    }
    return l;
  }

  void onPress() {}

  // ///绘制cell
  // Widget layoutCell(BuildContext context,int index){
  //   return Container(
  //
  //     width: MediaQuery.of(context).size.width-24,
  //     height: 180,
  //     decoration: BoxDecoration(
  //         color: Colors.white, // 底色
  //         border: Border.all(
  //           color: const Color(0xfff0f0f0), //边框颜色
  //           width: 0.5, //边框宽度
  //         ), // 边色与边宽度
  //         borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
  //         //borderRadius: BorderRadius.only(
  //         //  topRight: Radius.circular(10),
  //         // bottomRight: Radius.circular(10)) //单独加某一边圆角
  //         boxShadow: const [BoxShadow(
  //           color: Color(0xfff0f0f0), //阴影颜色
  //           blurRadius: 2, //阴影范围
  //           spreadRadius: 12, //阴影浓度
  //         ),
  //         ]
  //     ),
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
  //               Positioned(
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
  //                   Container(child: Row(children: [
  //                     Container(constraints: BoxConstraints(
  //                       maxWidth: MediaQuery.of(context).size.width-48-48-8*3-40-90,
  //                     ),child: DSText(data: "天天咖啡店天天咖啡店天天咖啡店天天咖啡店",overflow: TextOverflow.ellipsis,maxLines: 1,style:TextStyle(color: Color(0xff27292B),fontSize: 14),textAlign: TextAlign.left)),
  //                     SizedBox(width: 8,),
  //                     Container(width: 90,child: DSText(data: "13898765432",style:TextStyle(color: Color(0xff27292B),fontSize: 13),textAlign: TextAlign.left)),
  //                   ],),),
  //                   Container(width: 40,child: Row(
  //                       mainAxisAlignment: MainAxisAlignment.end,
  //                       children: [DSText(data: "详情",style:TextStyle(color: Color(0xffDADEE2),fontSize: 12),textAlign: TextAlign.right),Icon(Icons.arrow_forward_ios,color:Color(0xffDADEE2) ,size:12 ,)])
  //                   )
  //                 ],),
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

  // Widget layoutItem(BuildContext context,int index,String title,String subStr){
  //   return Column(children: [
  //     DSText(
  //         data: title,
  //         maxLines: 1,
  //         style: TextStyle(color: Color(0xff858C96), fontSize: 13),
  //         textAlign: TextAlign.left),
  //     SizedBox(height: 5,),
  //     DSText(
  //         data: subStr,
  //         maxLines: 1,
  //         style: TextStyle(color: Color(0xff27292B), fontSize: 14),
  //         textAlign: TextAlign.left),
  //   ],);
  // }

}
