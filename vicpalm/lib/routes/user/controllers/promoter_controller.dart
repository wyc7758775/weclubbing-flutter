import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promoter_service.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

///
class PormoterController extends GetxController
    with AddressService, PromoterService {
  ///
  PormoterController();

  Future<ResultInfo?> become({required String code}) async {
    var _result = await bePromoter(ownerCode: code);
    if (_result != null && _result.result!) {
      DSToast.show(text: _result.message);
    }
  }
}
