import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promoter_service.dart';

class PormoterController extends GetxController
    with AddressService, PromoterService {
  PormoterController();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  Future<void> become({required String code}) async {
    await bePromoter(ownerCode: code);
  }
}
