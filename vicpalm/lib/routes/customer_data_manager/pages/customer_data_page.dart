import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

///
@GetXRouteGetPage(name: CustomerDataPageKeys.customerData)
class CustomerDataPage extends GetView<dynamic> {
  /// 设置控制器
  // final _settingController = Get.find<SettingController>();

  var list = [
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

  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("客户数据",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
              ))),

      body: CustomScrollView(
    slivers: <Widget>[
    // 如果不是Sliver家族的Widget，需要使用SliverToBoxAdapter做层包裹
    SliverToBoxAdapter(
      child: Container(
      height: 120,
      color: Colors.green,
      child: Text('HeaderView',style: TextStyle(color: Colors.red,fontSize: 20),),
    ),
    ),
    // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
    SliverFixedExtentList(
    delegate: SliverChildBuilderDelegate(_buildListItem, childCount: 18),
    itemExtent: 48.0
    ),

    SliverToBoxAdapter(
    child: Container(
    height: 120,
    color: Colors.green,
    child: Text('FotterView',style: TextStyle(color: Colors.red,fontSize: 20),),
    ),
    ),

    ],
    ),


      // Column(
      //   children: [
      //     Expanded(
      //         child: ListView.separated(
      //             padding: const EdgeInsets.only(top: 10),
      //             itemCount: list.length,
      //             separatorBuilder: (context, index) {
      //               return Container(
      //                 color: const Color(0xfff5f5f5),
      //                 height:10,
      //               );
      //             },
      //             itemBuilder: (context, index) {
      //               /*加载到底部时且集合数量小于100的话，获取更多数据*/
      //               if (index == list.length - 1 && list.length < 100) {
      //                 _getMoreData(index);
      //               }
      //
      //               return index == 8
      //                   ? Padding(
      //                 padding: const EdgeInsets.only(left: 12.0, right: 12.0),
      //                 child: Container(
      //                   // margin: EdgeInsets.only(top: 50),
      //                   // width: MediaQuery.of(context).size.width - 100,
      //                   height: 40,
      //                   child: ElevatedButton(
      //                       onPressed: () =>
      //                           Navigator.pop(context, "我是返回值"),
      //
      //                       style: ButtonStyle(
      //                         backgroundColor: MaterialStateProperty.all(
      //                             Colors.blue), //背景颜色
      //                         foregroundColor: MaterialStateProperty.all(
      //                             Colors.black), //字体颜色
      //                         overlayColor: MaterialStateProperty.all(
      //                             const Color(0xffffffff)), // 高亮色
      //                         shadowColor: MaterialStateProperty.all(
      //                             const Color(0xffffffff)), //阴影颜色
      //                         elevation:
      //                         MaterialStateProperty.all(0), //阴影值
      //                         textStyle: MaterialStateProperty.all(
      //                             const TextStyle(fontSize: 12)), //字体
      //                         side: MaterialStateProperty.all(const BorderSide(
      //                             width: 1,
      //                             color: Color(0xffCAD0DB))), //边框
      //                         shape: MaterialStateProperty.all(
      //                             const StadiumBorder(
      //                                 side: BorderSide(
      //                                   //设置 界面效果
      //                                   style: BorderStyle.solid,
      //                                   color: Color(0xffFF7F24),
      //                                 ))), //圆角弧度
      //                       ),
      //                       child: Text(list[index],
      //                           style: const TextStyle(
      //                               color: Colors.white, fontSize: 14.0))
      //                   ),
      //                 ),
      //               )
      //                   : InkWell(
      //                 onTap: () => tapAction(index, context),
      //
      //                 child: Container(
      //                   color: Colors.white,
      //                   height: 48,
      //                   child: Padding(
      //                     padding:
      //                     const EdgeInsets.only(left: 12, right: 12),
      //                     child: Row(
      //                       mainAxisAlignment:
      //                       MainAxisAlignment.spaceBetween,
      //                       children: [
      //                         Text(list[index].toString(),
      //                             style: const TextStyle(
      //                               color: Colors.black, //设置字体颜色
      //                               fontSize: 14, //设置字体大小
      //                             )),
      //                         const Icon(
      //                           Icons.arrow_forward_ios,
      //                           color: Color(0xffcdcdcd),
      //                           size: 12.0,
      //                           semanticLabel:
      //                           'Text to announce in accessibility modes',
      //                         ),
      //                       ],
      //                     ),
      //                   ),
      //                 ),
      //               );
      //               //Text("${index}");
      //             })),
      //
      //   ],
      // ),
      // ),
    );
  }

  // 列表项
  Widget _buildListItem(BuildContext context, int index){
    return ListTile(
        title: Text('list tile index $index')
    );
  }



}