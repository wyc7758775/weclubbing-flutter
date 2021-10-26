import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promoter_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

@GetXRouteGetPage(name: UserPageKeys.promoter)

///
class BecomePromoter extends StatelessWidget {
  ///
  final controller = Get.put(PormoterController());

  ///我的姓名的控制器
  TextEditingController nameController = TextEditingController();

  ///邀请码的控制器
  TextEditingController passController = TextEditingController();

  BecomePromoter({Key? key}) : super(key: key);

  ///
  // const CorporateRanKings({Key? key}) : super(key: key);

  ///
  void initState() {}

  ///
  void dispose() {
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "推广员申请",
      action: [
        TextButton(
            onPressed: () {}, child: const Icon(Icons.add_a_photo_outlined)),
      ],
      body: SingleChildScrollView(
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 10),
                height: 45,
                color: Colors.white,
                child: Row(
                  children: [
                    const SizedBox(
                      width: 80,
                      height: 45,
                      child: Center(
                        child: DSText(
                          data: "我的姓名",
                          style: TextStyle(color: Colors.black, fontSize: 14),
                        ),
                      ),
                    ),
                    SizedBox(
                      //color: Colors.blueGrey,
                      width: 280,
                      child: TextField(
                        controller: nameController,
                        decoration: const InputDecoration(
                            // contentPadding: EdgeInsets.only(top: 17),
                            border: InputBorder.none,
                            hintText: "填写的我姓名",
                            hintStyle: TextStyle(
                              color: Colors.black26,
                              fontSize: 14,
                            )),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 2),
                height: 45,
                color: Colors.white,
                child: Row(
                  children: [
                    const SizedBox(
                      width: 80,
                      height: 45,
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.only(right: 10),
                          child: Text(
                            "邀请码",
                            style: TextStyle(color: Colors.black, fontSize: 14),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      //color: Colors.blueGrey,
                      width: 280,
                      child: TextField(
                        controller: passController,
                        decoration: const InputDecoration(
                            // contentPadding: EdgeInsets.only(top: 17),
                            border: InputBorder.none,
                            hintText: "请填邀请码",
                            hintStyle: TextStyle(
                              color: Colors.black26,
                              fontSize: 14,
                            )),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 400),
                height: 45,
                width: 350,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  color: Color.fromARGB(255, 47, 109, 255),
                ),
                child: TextButton(
                  onPressed: () {
                    controller.become(code: passController.text);
                    //print("++++++++++++++";${controller.become(code: passController.text)});
                  },
                  child: const Text(
                    "提交申请",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),

              Container(
                child: Row(
                  children: [
                    Container(
                      height: 50,
                      width: 200,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(25)),
                        color: Color.fromARGB(250, 19, 28, 67),
                      ),
                      child: Row(
                        children: [
                          Container(
                            margin: EdgeInsets.only(left: 5),
                            height: 45,
                            width: 45,
                            decoration: const BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(30)),
                              color: Colors.blue,
                            ),
                          ),
                          Expanded(
                              child: Container(
                            margin: EdgeInsets.fromLTRB(3, 0, 0, 0),
                            height: 20,
                            child: Text(
                              "阿斯蒂大三阿萨阿斯蒂asdas assadasdasdasdasdssdadasdsadasdasdasdsadasdasdasd",
                              style: TextStyle(
                                  color: Colors.white,
                                  overflow: TextOverflow.ellipsis),
                            ),
                          )),
                          TextButton(
                            onPressed: () {},
                            child: Container(
                              margin: EdgeInsets.only(right: 5),
                              height: 25,
                              width: 45,
                              decoration: const BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(24)),
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color.fromRGBO(225, 141, 69, 1),
                                    Color.fromRGBO(225, 65, 49, 5),
                                  ],
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  "关注",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    // fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 45,
                      width: 45,
                      margin: EdgeInsets.only(left: 50),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                        color: Colors.deepOrangeAccent,
                      ),
                      child: TextButton(
                        child: Icon(
                          Icons.corporate_fare,
                          color: Colors.white,
                        ),
                        onPressed: () {},
                      ),
                    ),
                    Container(
                      height: 45,
                      width: 45,
                      margin: EdgeInsets.only(left: 20),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                        color: Colors.deepOrangeAccent,
                      ),
                      child: TextButton(
                        onPressed: () {},
                        child: Icon(
                          Icons.close,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ), //视频tab
              Container(
                margin: const EdgeInsets.only(top: 10),
                height: 80,
                width: 260,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    color: Colors.black12),
                child: Row(
                  children: [
                    Container(
                      margin: EdgeInsets.only(left: 5),
                      height: 75,
                      width: 75,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: Colors.black,
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 5),
                      width: 145,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        // color: Colors.white,
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Row(
                              children: [
                                Text(
                                  "北大荒花生油5L",
                                  style: TextStyle(
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Row(
                              children: [
                                Text(
                                  "￥145.00",
                                  style: TextStyle(
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Container(
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 5),
                                      child: Text(
                                        "到店商品",
                                        style: TextStyle(color: Colors.blue),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    Container(
                      //color: Colors.white,
                      margin: EdgeInsets.only(top: 50),
                      child: Icon(
                        Icons.shopping_cart,
                        color: Colors.blue,
                      ),
                    )
                  ],
                ),
              ),
              Container(
                child: TextButton(
                  onPressed: () {},
                  child: Container(
                    margin: EdgeInsets.only(right: 5),
                    height: 25,
                    width: 45,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(24)),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color.fromRGBO(225, 141, 69, 1),
                          Color.fromRGBO(225, 65, 49, 5),
                        ],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "已关注",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          // fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
