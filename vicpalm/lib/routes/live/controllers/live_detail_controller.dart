import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_detail_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/c_service.dart';

///
class LiveDetailController extends GetxController with CService {
  ///  关注人数
  final _count = 0.obs;

  ///  关注人数
  int get count => _count.value;

  ///  关注人数
  set count(int value) {
    _count(value);
  }

  ///  直播间id
  final _roomId = "".obs;

  ///  直播间id
  String get roomId => _roomId.value;

  ///  直播间id
  set roomId(String value) {
    _roomId(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 数量
  Future<void> getFollow({required String code}) async {
    count = await getCounts(code: code);
  }

  ///
  Future<LiveDetailEntity> getdetails({
    String? limit,
    String? chatroomId,
    String? index,
  }) async {
    final temp = await getDetails(limit: '', chatroomId: '', index: '');
    return temp;
  }
}
