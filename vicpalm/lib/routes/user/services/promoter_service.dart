import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:logger/logger.dart';

///
mixin PromoterService {
  final _userInfo = UserController();

  /// 成为推广人
  Future<ResultInfo?> bePromoter({String? ownerCode}) async {
    final _result = await HttpControl().post<ResultInfo>(
      '/remote/biz/promoter/relation/user',
      data: {
        'ownerCode': ownerCode,
      },
      loading: false,
    );
    return _result;
  }

  /// 投诉
  Future<bool> complaint({
    String? complaintType,
    String? complaintLevel,
    String? dataId,

    ///商家code
    String? complaintContent,
    String? complaintAttachment,
  }) async {
    try {
      final _result = await ApiClient().postResult<bool>(
        path: ApiProfit.promoter,
        query: <String, String>{
          'complaintType': "live",
          'complaintLevel': "1",
          'dataId': dataId ?? "",
          'complaintContent': complaintContent ?? "",
          'complaintAttachment': complaintAttachment ?? "",
        },
        showLoading: true,
        showErrorToast: true,
      );
      if (_result.result) {
        return _result.data ?? _result.result;
      }
    } catch (e) {
      Logger().i(e.toString());
    }
    return false;
  }
}
