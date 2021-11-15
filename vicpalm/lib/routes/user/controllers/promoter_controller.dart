import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promoter_service.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

///
class PormoterController extends GetxController
    with AddressService, PromoterService {
  ///
  PormoterController();

  /// 图片相册-oss返回的资源
  final _albumUrlList = <String>[].obs;

  /// 外部获取该数值
  ///

  List<String> get albumUrlList => _albumUrlList;

  /// 外部设置数值
  set albumUrlList(List<String> value) {
    _albumUrlList(value);
  }

  /// 图片相册-临时文件上传列表
  final _albumUrlUploadList = <FileInfo>[].obs;

  ///
  List<FileInfo> get albumUrlUploadList => _albumUrlUploadList;

  ///
  set albumUrlUploadList(List<FileInfo> value) {
    _albumUrlUploadList(value);
  }

  ///成为推广人
  Future<ResultInfo?> become({required String code}) async {
    var _result = await bePromoter(ownerCode: code);
    if (_result != null && _result.result!) {
      DSToast.show(text: _result.message);
    }
  }

  ///投诉
  Future<ResultInfo?> comPlaint(
      {required String dataId,
      required String complaintContent,
      List<FileInfo>? complaintAttachment}) async {
    ;
    var a = <String>[];
    for (var temp in complaintAttachment!) {
      if (temp.url != 0) {
        a.add(temp.url ?? "");
      }
    }
    var b = <String, String>{
      "complaintAttachment": json.encode(a),
    };
    var _result = await complaint(
      dataId: dataId,
      complaintContent: complaintContent,
      complaintAttachment: b.toString(),
    );

    if (_result != null && _result.result!) {
      DSToast.show(text: _result.message);
    }
    return _result;
  }
}
