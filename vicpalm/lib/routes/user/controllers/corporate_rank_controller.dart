import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/corporate/corporate_rank_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/corporate_service.dart';

class CorporateController extends GetxController
    with AddressService, CorporateService {
  CorporateController();

  Future<List<CorporateRankResponseEntity>> getcorporateranklist(
      {int? index, String? orderBy, int? limit}) async {
    final temp = await getCorporateList(
      index: index,
      orderBy: orderBy,
      limit: limit,
    );
    return temp;
  }
}
