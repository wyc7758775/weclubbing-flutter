import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/c_service.dart';

/// 控制器
class LivePlayController extends GetxController with CService {
  /// 初始化
  LivePlayController();

  ///  地址
  final _url = "".obs;

  ///
  String get url => _url.value;

  ///
  set url(String val) {
    _url(val);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 初始化控制器
  Future<String> getUrl({required String chatroomId, String? isTra}) async {
    return getPullUrl(
        chatroomId: chatroomId, urlType: "HTTP_FLV", isTra: isTra);
  }
}
