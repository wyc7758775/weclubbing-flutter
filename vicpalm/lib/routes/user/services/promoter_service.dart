import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

///
mixin PromoterService {
  final _userInfo = UserController();

  ///
  Future<ResultInfo?> bePromoter({String? ownerCode}) async {
    print(_userInfo.userInfo.myPromoter);
    print("1111111111111111111111111111111111111111111111111111");
    final _result = await HttpControl().post<ResultInfo>(
      '/remote/biz/promoter/relation/user',
      data: {
        'ownerCode': ownerCode,
      },
      loading: false,
    );
    return _result;
  }
}
