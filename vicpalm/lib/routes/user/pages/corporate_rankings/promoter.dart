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
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w400),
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
            ],
          ),
        ),
      ),
    );
  }
}
