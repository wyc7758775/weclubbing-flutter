import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';


class AgreementMangaementEntity with JsonConvert<AgreementMangaementEntity> {
  List<AgreementList>? signList;
  List<AgreementList>? regionAgentList;
  List<AgreementList>? promoteList;
  List<AgreementList>? checkinList;
}

class AgreementList
    with JsonConvert<AgreementList> {
  int? id;
  String? fileName;
  String? fileId;
  int? signStatus;
  String? signDate;
  String? dueDate;
  String? logoUrl;
  String? tip;
  int? amount;
  String? flowId;
  String? fileUrl;
  String? type;
  String? templateId;

  String? contractUrl;
  int? signIde;
  int? allowSignIde;
  int? promoterStatus;
  String? inviteCode;
  String? auditMemo;
  String? provinceName;
  String? cityName;
  String? countyName;

  String? countyCode;
}
