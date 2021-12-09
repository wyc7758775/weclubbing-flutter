import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/daily_poster/daily_poster_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/business_service.dart';
import 'package:weclubbing_design/widgets/list/list.dart';

/// 控制器
class BusinessDaliyPosterController extends GetxController
    with BusinessCardService {
  /// 初始化
  BusinessDaliyPosterController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  ///
  Future<DSListRequestNetworkResult<DailyPosterListEntity>> getDailyPosterApi(
      int index) async {
    List<DailyPosterListEntity>? _result;
    try {
      _result = await getDailyPoster();
    } catch (error) {
      Logger().debug('getDailyPosterApi', error: error);
    }

    return DSListRequestNetworkResult<DailyPosterListEntity>(
      data: _result,
      noMore: true,
    );
  }

  ///
  void navDetail() {
    Get.toNamed<dynamic>(CardPageKeys.dailyPosterDetail);
  }
}
