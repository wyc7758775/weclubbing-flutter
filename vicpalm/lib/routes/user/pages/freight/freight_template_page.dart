import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

@GetXRouteGetPage(
    name: UserPageKeys.freightTemplatePage, binding: ProfitBinding)

///运费模板页
class FreightTemplatePage extends GetView<ProfitController> {
  late EasyRefreshController _controller;

  int pageIndex = 1;

  List dataList = <String>[].obs;

  @override
  void initState() {
    initState();
    _controller = EasyRefreshController();
  }

  @override
  void dispose() {
    _controller.dispose();
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "运费模板",
        // title: Text("运费模板",style: TextStyle(color: Colors.black),),
        appBarColor: DSColors.white,
        titleStyle: TextStyle(color: DSColors.black),
        leadingColor: DSColors.black,
        action: [
          TextButton(
            onPressed: () {
              Get.toNamed<dynamic>(
                UserPageKeys.editTemplatePage,
                arguments: {"name": "新增运费模板"},
              );
            },
            child: const Text(
              "新增模板",
              style: TextStyle(
                //color: Colors.black87,
                fontSize: 11,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          // const SizedBox(width: 5,)
        ],
        body: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Obx(() {
            return EasyRefresh(
              header: ClassicalHeader(
                infoText: '下拉刷新',
                refreshedText: '刷新完成',
                refreshText: '刷新中....',
                refreshReadyText: '刷新完毕',
                noMoreText: '',
                textColor: Colors.pink,
                bgColor: Colors.white,
              ),
              footer: ClassicalFooter(
                infoText: '上拉加载',
                loadingText: '加载中....',
                noMoreText: '',
                textColor: Colors.pink,
                bgColor: Colors.white,
              ),
              /*
              onRefresh: () async {
                // 设置两秒后关闭刷新，时间可以随便设置，根据项目需求，正常在请求成功后，也要关闭
                await Future.delayed(const Duration(seconds: 2), () {
                  // ListView.builder(
                  //     itemCount: 10,
                  //     itemBuilder: (BuildContext context, int index){
                  //       return  Container(
                  //         margin:  const EdgeInsets.only(top:10),
                  //         // width: MediaQuery.of(context).size.width,
                  //         height: 165,
                  //         color: Colors.white,
                  //         child: Column(
                  //           children: [
                  //             Container(
                  //                 color: Colors.white,
                  //                 width: MediaQuery.of(context).size.width,
                  //                 height: 20,
                  //                 margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                  //                 child:const Padding(
                  //                   padding: EdgeInsets.fromLTRB(12, 0, 0, 0),
                  //                   child:Text(
                  //                     "包邮",
                  //                     style: TextStyle(
                  //                       color: Colors.black87,
                  //                       fontSize: 14,
                  //                       fontWeight: FontWeight.w400,
                  //                     ),
                  //                   ),
                  //                 )
                  //             ),
                  //             Container(
                  //               color: Colors.white,
                  //               width: MediaQuery.of(context).size.width,
                  //               margin: const EdgeInsets.only(top:2),
                  //               // ignore: avoid_unnecessary_containers
                  //               child:  Container(
                  //                 color: Colors.white,
                  //                 height: 33,
                  //                 child: Row(
                  //                   children: [
                  //                     Padding(
                  //                       padding: const EdgeInsets.fromLTRB(5, 0, 0, 0),
                  //                       child:Container(
                  //                         height: 33,
                  //                         child: TextButton(
                  //                           onPressed: () {
                  //                           },
                  //                           child:const Text(
                  //                             "按件数计费",
                  //                             style:TextStyle (
                  //                               fontSize: 12,
                  //                               fontWeight: FontWeight.w400,
                  //                             ),
                  //                             // textAlign: TextAlign.start,
                  //                           ),
                  //                         ),
                  //                       ),
                  //
                  //                     ),
                  //
                  //                     Container(
                  //                       margin: const EdgeInsets.only(top: 2),
                  //                       width: 1.2,
                  //                       height: 12,
                  //                       color: Colors.black12,
                  //                     ),
                  //                     Expanded(
                  //                       child:  Container(
                  //                           height: 35,
                  //                           width: 100,
                  //                           margin: const EdgeInsets.only(left: 8),
                  //                           color: Colors.white,
                  //                           child:const Padding(
                  //                             padding: EdgeInsets.fromLTRB(0, 9, 0, 0),
                  //                             child:Text(
                  //                               "最后编辑日期：2021年04月09日",
                  //                               style: TextStyle(
                  //                                 color: Colors.grey,
                  //                                 fontSize: 12,
                  //                                 fontWeight: FontWeight.w400,
                  //                               ),
                  //
                  //                             ) ,)
                  //                       ),
                  //                     ),
                  //                   ],
                  //                 ),
                  //               ),
                  //             ),
                  //             // Divider(),
                  //
                  //             Container(
                  //               width: MediaQuery.of(context).size.width,
                  //               height: 15,
                  //               color: Colors.white,
                  //               margin: const EdgeInsets.only(top: 1),
                  //               child: const Padding(
                  //                 padding: EdgeInsets.fromLTRB(14, 2, 0, 0),
                  //                 child: Text(
                  //                   "包邮配送:吉林,黑龙江,上海市,江苏,浙江等34个区域包邮",
                  //                   style: TextStyle(
                  //                     color: Colors.grey,
                  //                     fontSize: 10,
                  //                     fontWeight: FontWeight.w400,
                  //                   ),
                  //                 ),
                  //               ),
                  //             ),
                  //             Container(
                  //               width: MediaQuery.of(context).size.width,
                  //               height: 15,
                  //               color: Colors.white,
                  //               margin: const EdgeInsets.only(top: 1),
                  //               child: const Padding(
                  //                 padding: EdgeInsets.fromLTRB(14, 1, 0, 0),
                  //                 child: Text(
                  //                   "卖家付费：",
                  //                   style: TextStyle(
                  //                     color: Colors.grey,
                  //                     fontSize: 10,
                  //                     fontWeight: FontWeight.w400,
                  //                   ),
                  //
                  //                 ),
                  //               ),
                  //             ),
                  //             const Divider(),
                  //             Container(
                  //               color: Colors.white,
                  //               height: 38,
                  //               //margin: EdgeInsets.only(top: 0),
                  //               child: Row(
                  //                 children: [
                  //                   Container(
                  //                     width:86,
                  //                     height: 28,
                  //                     margin: const EdgeInsets.only(left: 125),
                  //                     decoration: BoxDecoration(
                  //                       //容器内的方框
                  //                       borderRadius: const BorderRadius.all(Radius.circular(17.0)),
                  //                       border: Border.all(
                  //                         color: Colors.blue, //边框粗细
                  //                       ),
                  //                     ),
                  //                     child: FlatButton(
                  //                       color:Colors.white,
                  //                       textColor:Colors.blue,
                  //                       shape: const RoundedRectangleBorder(
                  //                           borderRadius: BorderRadius.all(Radius.circular(17))
                  //                       ),
                  //                       onPressed: () {
                  //                       },
                  //                       child: const Text(
                  //                         "使用情况",
                  //                         style: TextStyle(
                  //                           fontSize:13 ,
                  //                           fontWeight: FontWeight.w400,
                  //                         ),
                  //                       ),
                  //                     ),
                  //                   ),
                  //                   Container(
                  //                     width:86,
                  //                     height: 28,
                  //                     margin: const EdgeInsets.only(left: 10),
                  //                     decoration: BoxDecoration(
                  //                       //容器内的方框
                  //                       borderRadius: const BorderRadius.all(Radius.circular(17.0)),
                  //                       border: Border.all(
                  //                         color: Colors.grey,
                  //                         width: 1.0, //边框粗细
                  //                       ),
                  //                     ),
                  //                     child: FlatButton(
                  //                       color:Colors.white,
                  //                       textColor:Colors.grey,
                  //                       shape: const RoundedRectangleBorder(
                  //                           borderRadius: BorderRadius.all(Radius.circular(17))
                  //                       ),
                  //                       onPressed: () {
                  //                       },
                  //                       child: const Text(
                  //                         "复制新建",
                  //                         style: TextStyle(
                  //                           fontSize: 13,
                  //                           fontWeight: FontWeight.w400,
                  //                         ),
                  //                       ),
                  //                     ),
                  //                   ),
                  //                   Expanded(
                  //                       child: Container(
                  //                           color: Colors.white,
                  //                           margin: EdgeInsets.only(left: 0),
                  //                           child: PopupMenuButton<String>(
                  //                               onSelected: (String value) {
                  //
                  //                               },
                  //                               itemBuilder: (BuildContext context) => <PopupMenuItem<String>>[
                  //                                 const PopupMenuItem<String>(
                  //                                   value: '选项一的值',
                  //                                   child: Text('删除模板'),
                  //                                 ),
                  //                                 const PopupMenuItem<String>(
                  //                                   value: '选项二的值',
                  //                                   child: Text('编辑模板'),
                  //                                 )
                  //                               ],
                  //                               child: const Padding(
                  //                                 padding: EdgeInsets.only(left: 17),
                  //                                 child:Text(
                  //                                   "更多",
                  //                                   style:TextStyle(
                  //                                     fontSize: 12,
                  //                                     color: Colors.black,
                  //                                   ) ,
                  //                                 ),
                  //                               )
                  //                           )
                  //
                  //
                  //                         // child: FlatButton(
                  //                         //   color:Colors.white,
                  //                         //   textColor:Colors.grey,
                  //                         //   onPressed: () {
                  //                         //
                  //                         //   },
                  //                         //   child: const Text(
                  //                         //     "更多",
                  //                         //     style: TextStyle(
                  //                         //       color: Colors.black,
                  //                         //       fontWeight: FontWeight.w400,
                  //                         //     ),
                  //                         //   ),
                  //                         // ),
                  //                       )
                  //                   ),
                  //                 ],
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       );
                  //     });
                  print("asdas");
                  //easyRefreshController.finishRefresh(success: true);
                });
              },
              onLoad: () async {
                // 设置两秒后关闭加载，时间可以随便设置，根据项目需求，正常在请求成功后，也要关闭
                await Future.delayed(const Duration(seconds: 2), () {

                });
              },
               */
              onRefresh: refresh, //下拉刷新
              onLoad: getData, //加载更多
              child: ListView.builder(
                  itemCount: dataList.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      margin: const EdgeInsets.only(top: 10),
                      // width: MediaQuery.of(context).size.width,
                      height: 165,
                      color: Colors.white,
                      child: Column(
                        children: [
                          Container(
                              color: Colors.white,
                              width: MediaQuery.of(context).size.width,
                              height: 20,
                              margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                              child: const Padding(
                                padding: EdgeInsets.fromLTRB(12, 0, 0, 0),
                                child: Text(
                                  "包邮",
                                  style: TextStyle(
                                    color: Colors.black87,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              )),
                          Container(
                            color: Colors.white,
                            width: MediaQuery.of(context).size.width,
                            margin: const EdgeInsets.only(top: 2),
                            // ignore: avoid_unnecessary_containers
                            child: Container(
                              color: Colors.white,
                              height: 33,
                              child: Row(
                                children: [
                                  Padding(
                                    padding:
                                        const EdgeInsets.fromLTRB(5, 0, 0, 0),
                                    child: Container(
                                      height: 33,
                                      child: TextButton(
                                        onPressed: () {},
                                        child: const Text(
                                          "按件数计费",
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                          ),
                                          // textAlign: TextAlign.start,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(top: 2),
                                    width: 1.2,
                                    height: 12,
                                    color: Colors.black12,
                                  ),
                                  Expanded(
                                    child: Container(
                                        height: 35,
                                        width: 100,
                                        margin: const EdgeInsets.only(left: 8),
                                        color: Colors.white,
                                        child: const Padding(
                                          padding:
                                              EdgeInsets.fromLTRB(0, 9, 0, 0),
                                          child: Text(
                                            "最后编辑日期：2021年04月09日",
                                            style: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        )),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Divider(),

                          Container(
                            width: MediaQuery.of(context).size.width,
                            height: 15,
                            color: Colors.white,
                            margin: const EdgeInsets.only(top: 1),
                            child: const Padding(
                              padding: EdgeInsets.fromLTRB(14, 2, 0, 0),
                              child: Text(
                                "包邮配送:吉林,黑龙江,上海市,江苏,浙江等34个区域包邮",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width,
                            height: 15,
                            color: Colors.white,
                            margin: const EdgeInsets.only(top: 1),
                            child: const Padding(
                              padding: EdgeInsets.fromLTRB(14, 1, 0, 0),
                              child: Text(
                                "卖家付费：",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                          const Divider(),
                          Container(
                            color: Colors.white,
                            height: 38,
                            //margin: EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Container(
                                  width: 86,
                                  height: 28,
                                  margin: const EdgeInsets.only(left: 125),
                                  decoration: BoxDecoration(
                                    //容器内的方框
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(17.0)),
                                    border: Border.all(
                                      color: Colors.blue, //边框粗细
                                    ),
                                  ),
                                  child: FlatButton(
                                    color: Colors.white,
                                    textColor: Colors.blue,
                                    shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(17))),
                                    onPressed: () {},
                                    child: const Text(
                                      "使用情况",
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 86,
                                  height: 28,
                                  margin: const EdgeInsets.only(left: 10),
                                  decoration: BoxDecoration(
                                    //容器内的方框
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(17.0)),
                                    border: Border.all(
                                      color: Colors.grey,
                                      width: 1.0, //边框粗细
                                    ),
                                  ),
                                  child: FlatButton(
                                    color: Colors.white,
                                    textColor: Colors.grey,
                                    shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(17))),
                                    onPressed: () {},
                                    child: const Text(
                                      "复制新建",
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                    child: Container(
                                        color: Colors.white,
                                        margin: EdgeInsets.only(left: 0),
                                        child: PopupMenuButton<String>(
                                            onSelected: (String value) {},
                                            itemBuilder: (BuildContext
                                                    context) =>
                                                <PopupMenuItem<String>>[
                                                  const PopupMenuItem<String>(
                                                    value: '选项一的值',
                                                    child: Text('删除模板'),
                                                  ),
                                                  const PopupMenuItem<String>(
                                                    value: '选项二的值',
                                                    child: Text('编辑模板'),
                                                  )
                                                ],
                                            child: const Padding(
                                              padding:
                                                  EdgeInsets.only(left: 17),
                                              child: Text(
                                                "更多",
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ))

                                        // child: FlatButton(
                                        //   color:Colors.white,
                                        //   textColor:Colors.grey,
                                        //   onPressed: () {
                                        //
                                        //   },
                                        //   child: const Text(
                                        //     "更多",
                                        //     style: TextStyle(
                                        //       color: Colors.black,
                                        //       fontWeight: FontWeight.w400,
                                        //     ),
                                        //   ),
                                        // ),
                                        )),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
            );
          }),
        ));
  }

  Future<bool> refresh() async {
    await getData(isRefresh: true);
    return true;
  }

  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      pageIndex = 1;

      dataList.clear();
    } else {
      pageIndex++;
    }

    await Future<dynamic>.delayed(Duration(seconds: 2));

    for (var i = 0; i < 10; i++) {
      dataList.add(i.toString());
    }
  }
}
