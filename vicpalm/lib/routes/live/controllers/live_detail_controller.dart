import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_detail_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/c_service.dart';

class LiveDetailController extends GetxController with CService {
  Future<LiveDetailEntity> getdetails({
    String? limit,
    String? chatroomId,
    String? index,
  }) async {
    final temp = await getDetails(limit: '', chatroomId: '', index: '');
    return temp;
  }
}
