import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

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
  Future<ResultInfo?> complaint({
    String? complaintType,
    String? complaintLevel,
    String? dataId,

    ///商家code
    String? complaintContent,
    String? complaintAttachment,
  }) async {
    final _result = await HttpControl().post<ResultInfo>(
      '/remote/biz/service/complaint/handling/add',
      data: {
        'complaintType': "live",
        'complaintLevel': "1",
        'dataId': dataId,
        'complaintContent': complaintContent,
        'complaintAttachment': complaintAttachment,
      },
      loading: false,
    );
    return _result;
  }
}
