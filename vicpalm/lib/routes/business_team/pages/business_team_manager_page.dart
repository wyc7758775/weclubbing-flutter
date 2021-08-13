
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/bindings/business_team_manager_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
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


///
@GetXRouteGetPage(name: BusinessTeamManagerPageKeys.businessTeamManager,binding: BusinessTeamManagerBinding)
class BusinessTeamManagerPage extends GetView<dynamic> with WidgetsBindingObserver {
  /// 设置控制器
  int pageIndex = 1;
  int into = 1;
  bool searchAction = false;

  final _subbranchController = SubbranchController();
  Map<String, dynamic> dic = Get.parameters;
  final searchStr = "".obs;
  final keyboardShow = false.obs;



  final dsSearch = DSSearch(placeholder: "请输入关键字",title: "654321",value: "123456", showIcon: true,showClear: true,onChange:(v){},);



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
        searchValue: searchStr.value.toString()

    );
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {


    ///
    _subbranchController.getData();



    ///键盘监听
    WidgetsBinding.instance!.addObserver(this);
    WidgetsBinding.instance!.addPostFrameCallback((_) {

      if(MediaQuery.of(context).viewInsets.bottom==0){
        //关闭键盘
        print("关闭键盘");
        into=into+1;
        keyboardShow(false);
      }else{
        //显示键盘
        print("显示键盘");
        into=into+1;
        keyboardShow(true);

      }

      if (searchAction==true&&keyboardShow.value==false){
        getDataFromService();
      }

      searchAction=true;
      print("title"+dsSearch.title.toString()+"value"+dsSearch.value.toString()+"placeholder"+dsSearch.placeholder.toString());

    });


    return Scaffold(

      backgroundColor: const Color(0xfff8f8f8),
      appBar:  DSNavBar(

          title:
          DSSearch(placeholder: "请输入关键字",value: searchStr.value,showIcon: true,showClear: false,onChange:(v){
            searchStr(v);
          },

          ),

          actions: <Widget>[
            InkWell(
              onFocusChange: (v){


              },
              onTap: () {
                searchAction= keyboardShow.value==false?true:false;
                FocusManager.instance.primaryFocus!.unfocus();
                if (searchAction==true){
                  getDataFromService();
                }

              },
              child:
              Obx((){return
                Text(keyboardShow.value==false&&into!=1?"搜索":"取消",
                    style: TextStyle(
                      color: Color(0xff27292B), //设置字体颜色
                      fontSize: 14, //设置字体大小
                    ));}),
            ),
            const SizedBox(
              width: 10,
            )
          ]
      ),

      body:
      keyboardShow.value==false&&into!=1? GestureDetector(
        onTap: (){
          searchAction=false;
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
                  style: TextStyle(color: Color(0xff27292B), fontSize: 12),
                  textAlign: TextAlign.left),
              SizedBox(height:12),
              Wrap(
                runSpacing: 20,
                spacing: 10,
                direction: Axis.horizontal,
                alignment: WrapAlignment.start,
                runAlignment:WrapAlignment.start,
                children: layoutItemList(context),

              )],
          ),
        ),
      ):
      Obx((){return Column(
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
                    padding: const EdgeInsets.only(left: 12,right: 12,top: 10),
                    itemCount: _subbranchController.searchSubbranchList.length > 0
                        ? _subbranchController.searchSubbranchList.length
                        : 0,
                    separatorBuilder: (context, index) {
                      return Container(
                        color: const Color(0xfff5f5f5),
                        height: 10,
                      );
                    },
                    itemBuilder: (context, index) {
                      /*加载到底部时且集合数量小于100的话，获取更多数据*/
                      // if (index == list.length - 1 && list.length < 100) {
                      //   _getMoreData(index);
                      // }

                      return SubbranchCell(cell_index: index,subbranchModel: _subbranchController
                          .searchSubbranchList.length >
                          0
                          ? _subbranchController.searchSubbranchList[index]
                          : SubbranchListList(),);
                    }),
              )),

        ],
      );}),
      // ),
    );
  }

  List<Widget> layoutItemList(BuildContext context) {
    List<Widget> l = [];
    for (int i = 0; i < 30; i++) {
      Widget c =
      ClipRRect(
          borderRadius: BorderRadius.circular(24.0), //弧度
          child:
          GestureDetector(
            onTap: (){
              searchAction=true;
              searchStr("666666");
              FocusManager.instance.primaryFocus!.unfocus();
            },
            child: Container(
              padding: EdgeInsets.only(top: 2),
              constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width / 3,
                  minWidth: 30,
                  minHeight: 20,maxHeight: 20
              ),

              color: Color(0xfff0f0f0),
              child:DSText(
                  data: i > 10 ? "TMGBD"+i.toString() : i % 2 == 0 ? "历史记录叽叽喳喳" : i.toString(),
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




}
