import 'package:flutter/material.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

/// create by 韦斌 on 2021/8/19 09:53
/// 说明: 证件识别
class IdentificationPage {
  /// 识别
  static Future<void> identify({
    required BuildContext context,
    String? title = "上传",
    Function(List<AssetEntity> value)? callback,
  }) async {
    final AssetEntity? entity = await CameraPicker.pickFromCamera(
      context,
      foregroundBuilder: (CameraValue value) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 50,
              ),
              child: Text(
                title ?? "",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          body: Align(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: const Text(
                    "身份证仅用于身份验证,请放心上传",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                textItem(text: "1.请保证证件在有效期内"),
                textItem(text: "2.照片清晰可辨,信息完整无缺失"),
                textItem(text: "3.证件照片真实,无修改"),
              ],
            ),
          ),
        );
      },
    );
    final List<AssetEntity> listEntity = [];
    if (entity != null) {
      listEntity.add(entity);

      if (listEntity.isNotEmpty) {
        if (callback != null) {
          callback(listEntity);
        }
        // _liveRoomSettingsController
        //     .createOssStsUploadWithFile(listEntity);
      }
    }
  }

  ///
  static Widget textItem({
    String? text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 2,
      ),
      child: Text(
        text ?? "",
        style: const TextStyle(
          color: Colors.white,
        ),
      ),
    );
  }

  static void test() {}
}
