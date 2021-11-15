import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promoter_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

@GetXRouteGetPage(name: UserPageKeys.promoter)

///
class BecomePromoter extends StatelessWidget {
  ///
  final controller = Get.put(PormoterController());

  ///投诉内容控制器
  TextEditingController passController = TextEditingController();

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
                    contentPadding: EdgeInsets.only(left: 8, top: 8, right: 8),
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
                },
              ),
            ),
            SafeArea(
              left: true,
              right: true,
              bottom: true,
              child: Container(
                margin: EdgeInsets.only(top: 50),
                height: 45,
                width: 350,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  color: Color.fromARGB(255, 47, 109, 255),
                ),
                child: TextButton(
                  onPressed: () {
                    if (passController.text == "") {
                      DSToast.show(text: "投诉原因不能为空！");
                    } else {
                      controller.comPlaint(
                          dataId: "1",
                          complaintContent: passController.text,
                          complaintAttachment: controller.albumUrlUploadList);
                      Future.delayed(Duration(seconds: 1), () {
                        Navigator.of(context).pop();

                        Get.back<dynamic>();
                      });

                      //Get.back<dynamic>();
                    }
                    ;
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
