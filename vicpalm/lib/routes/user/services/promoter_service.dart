import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

mixin PromoterService {
  final _userInfo = UserController();

  Future<String?> bePromoter({String? ownerCode}) async {
    final _result = await HttpControl().post<ResultInfo>(
      '/remote/biz/promoter/relation/user',
      data: {
        'ownerCode': ownerCode,
        'storeCode': _userInfo.userInfo.merchantCode!,
      },
      loading: false,
    );
    return _result?.message;
  }
}
