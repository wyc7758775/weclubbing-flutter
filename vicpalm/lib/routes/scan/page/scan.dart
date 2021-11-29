import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/scan/constants/page_keys.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

/// create by 韦斌 on 2021/11/26 09:34
/// 说明: 扫一扫
class Scan {
  /// 扫码
  static void show() {
    Barcode? result;
    Get.toNamed<dynamic>(ScanPageKeys.scanPage)!.then((dynamic value) {
      if (value != null) {
        result = value as Barcode;
      }
    });
  }
}
