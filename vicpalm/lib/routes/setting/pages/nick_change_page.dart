import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
@GetXRouteGetPage(name: SettingPageKeys.nickName)
class NickChangePage extends GetView<dynamic> {

  // NickChangePage({Key? key,required this.dic}) : super(key: key);
  // final Map<String, String> dic ;

  Map<String, dynamic> dic = Get.parameters;
  static const list = ['','确认'];
 static final GlobalKey tfKey = GlobalKey();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("修改昵称",style: TextStyle(
          color: Colors.black,//设置字体颜色
          fontSize: 20,//设置字体大小
        )),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios,color: Colors.black,),
          onPressed:() => Navigator.pop(context, "我是返回值"),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),
      body:
      // Center(
      //   child:
      Column(

        children: [
          Expanded(
            // padding:EdgeInsets.only(top: 0) ,
            // width: MediaQuery.of(context).size.width,
            // height: 46*10,

              child:
              ListView.separated(

                  padding: EdgeInsets.only(top: 50),
                  itemCount: list.length,
                  separatorBuilder: (context, index) {
                    return Container(
                      color: Colors.white,
                      height: index==0?40:0.5,
                    );
                  },
                  itemBuilder: (context, index) {
                    /*加载到底部时且集合数量小于100的话，获取更多数据*/
                    if (index == list.length - 1 && list.length < 100) {
                      _getMoreData(index);
                    }


                    return index == 1
                        ? Padding(
                      padding: EdgeInsets.only(left: 12.0, right: 12.0),
                      child: Container(
                        // margin: EdgeInsets.only(top: 50),
                        width: MediaQuery.of(context).size.width - 24,
                        height: 40,
                        child: ElevatedButton(
                          // color: Colors.blue,
                            onPressed: () =>
                                Navigator.pop(context, "我是返回值"),
                            child: Text(list[index],
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 14.0)),
                            // shape: const RoundedRectangleBorder(
                            //     side: BorderSide.none,
                            //     borderRadius:
                            //     BorderRadius.all(Radius.circular(20))),
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(Colors.blue),                //背景颜色
                              foregroundColor: MaterialStateProperty.all(Colors.black),                //字体颜色
                              overlayColor: MaterialStateProperty.all(Color(0xffffffff)),                   // 高亮色
                              shadowColor: MaterialStateProperty.all( Color(0xffffffff)),                  //阴影颜色
                              elevation: MaterialStateProperty.all(0),                                     //阴影值
                              textStyle: MaterialStateProperty.all(TextStyle(fontSize: 12)),                //字体
                              side: MaterialStateProperty.all(BorderSide(width: 1,color: Color(0xffCAD0DB))),//边框
                              shape: MaterialStateProperty.all(
                                  const StadiumBorder(
                                      side: BorderSide(
                                        //设置 界面效果
                                        style: BorderStyle.solid,
                                        color: Color(0xffFF7F24),
                                      )
                                  )
                              ),//圆角弧度
                            )
                        ),
                      ),
                    )
                        : Container(
                        color: Colors.white,
                        height: index==0?100:46,
                        child:
                        Padding(padding: EdgeInsets.only(left: 12,right: 12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment:CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 10),
                              Container(
                                key: tfKey ,
                                height:60,
                                child: TextField(
                                    onChanged: (String text) => {print(text),tapAction(index, context)},
                                    // key: tfKey ,
                                    maxLength:12,
                                    decoration: InputDecoration(
                                      hintText: this.dic["name"] as String,
                                      border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(5.0),
                                          borderSide: BorderSide()),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(color: Colors.grey),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(color: Colors.grey),
                                        )
                                    ),

                                ),
                              ),
                              SizedBox(height: 3),
                              Text("可输12个字符长度".toString(),
                                  style: TextStyle(
                                    color: Colors.grey,//设置字体颜色
                                    fontSize: 12,//设置字体大小
                                  ),textAlign:TextAlign.left),


                            ],
                          ),
                        ),



                      );
                    //Text("${index}");
                  })

          ),

        ],
      ),
      // ),
    );
  }

  void _getMoreData(int index) {

  }

  void tapAction(int index,BuildContext context) {

    print(index);


    RenderBox? renderBox = tfKey.currentContext!.findRenderObject() as RenderBox;
    var offset =  renderBox.localToGlobal(Offset.zero);
    print(offset);

  }

}


