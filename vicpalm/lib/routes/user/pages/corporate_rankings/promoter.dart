import 'dart:convert';

import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promoter_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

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
      titleLabel: "投诉",
      body: SingleChildScrollView(
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Column(
            children: [
              text(title: "投诉原因"),
              Container(
                height: 175,
                margin: const EdgeInsets.fromLTRB(8, 8, 8, 20),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black26, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: passController,
                  maxLength: 200,
                  maxLines: 7,
                  decoration: const InputDecoration(
                      contentPadding:
                          EdgeInsets.only(left: 8, top: 8, right: 8),
                      border: InputBorder.none,
                      hintText: "请填写投诉原因",
                      hintStyle: TextStyle(
                        color: Colors.black26,
                        fontSize: 14,
                      )),
                ),
              ),
              text(title: "图片证据"),
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 18),
                child: DSFilePicker(
                  fileType: FileType.image,
                  cellWidth: 110,
                  max: 6,
                  pickerType: PickerType.all,
                  fileList: controller.albumUrlList,
                  callBack: (value) {
                    controller.albumUrlUploadList = value;
                    for (var temp in value) {
                      if (temp.url != null) {
                        controller.albumUrlList.add(temp.url ?? "");
                      }
                    }

                    // _editCardController.albumUrlList = value;
                    // print('print 19:45: ${value}');
                  },
                ),
              ),
              SafeArea(
                bottom: true,
                child: Container(
                  //margin: const EdgeInsets.only(bottom: 30),
                  height: 45,
                  width: 350,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25)),
                    color: Color.fromARGB(255, 47, 109, 255),
                  ),
                  child: TextButton(
                    onPressed: () async {
                      var a = <String>[];
                      for (var temp in controller.albumUrlUploadList) {
                        if (temp.url != 0) {
                          a.add(temp.url ?? "");
                        }
                      }
                      var b = <String, String>{
                        "complaintAttachment": json.encode(a),
                      };
                      final result = await controller.comPlaint(
                          dataId: "1",
                          complaintContent: passController.text,
                          complaintAttachment:
                              b["complaintAttachment"].toString());
                      if (result?.result ?? false) {
                        passController.text = "";
                        controller.albumUrlList.clear();
                      }
                    },
                    child: const Text(
                      "提交",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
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

  ///
  Widget text({required String title}) {
    return Container(
      margin: const EdgeInsets.fromLTRB(8, 8, 8, 0),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
