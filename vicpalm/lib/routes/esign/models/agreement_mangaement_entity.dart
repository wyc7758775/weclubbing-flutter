import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class AgreementMangaementEntity with JsonConvert<AgreementMangaementEntity> {
  List<AgreementMangaementSignList>? signList;
  List<AgreementMangaementRegionAgentList>? regionAgentList;
  List<AgreementMangaementPromoteList>? promoteList;
  List<AgreementMangaementCheckinList>? checkinList;
}

class AgreementMangaementSignList
    with JsonConvert<AgreementMangaementSignList> {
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

class AgreementMangaementRegionAgentList
    with JsonConvert<AgreementMangaementRegionAgentList> {
  int? id;
  String? fileName;
  String? fileId;
  int? signStatus;

  String? logoUrl;
  String? tip;
  int? amount;
  String? flowId;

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
  String? bankName;
  String? bankCardNumber;
  String? bankOpenName;
  String? email;
  String? countyCode;
}

class AgreementMangaementPromoteList
    with JsonConvert<AgreementMangaementPromoteList> {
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
}

class AgreementMangaementCheckinList
    with JsonConvert<AgreementMangaementCheckinList> {
  int? id;
  String? fileName;
  String? fileId;
  int? signStatus;
  String? logoUrl;
  String? tip;
  int? amount;
  String? flowId;

  String? type;
  String? templateId;

  String? contractUrl;
  int? signIde;
  int? allowSignIde;
  int? promoterStatus;
  String? inviteCode;
}
