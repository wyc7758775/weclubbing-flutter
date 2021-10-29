<<<<<<< HEAD
import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';

@GetXRouteGetPage(name: EsignPageKeys.protocolDetail)
///协议详情
class EsignProtocolDetails extends StatelessWidget {
  ///

  EsignProtocolDetails({Key? key}) : super(key: key);

  ///
  void initState() {}

  ///
  void dispose() {
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "协议详情",
      body: SingleChildScrollView(
        child: Column(children: [
          Column(
            children: [
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 22),
                  child: const Text(
                    "《用户授权协议》",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Container(
                  margin: const EdgeInsets.only(top: 16),
                  child: Text(
                    a,
                    style: const TextStyle(fontSize: 12),
                    strutStyle: const StrutStyle(
                        forceStrutHeight: true, height: 0.7, leading: 1),
                  )),
              Container(
                  margin: const EdgeInsets.only(top: 12),
                  child: Text(
                    b,
                    style: const TextStyle(fontSize: 12),
                    strutStyle: const StrutStyle(
                        forceStrutHeight: true, height: 0.7, leading: 1),
                  )),
              Container(
                  margin: const EdgeInsets.only(top: 12),
                  child: Text(
                    c,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.bold),
                    strutStyle: const StrutStyle(
                        forceStrutHeight: true, height: 0.7, leading: 1),
                  )),
              Container(
                  margin: const EdgeInsets.only(top: 12),
                  child: Text(
                    d,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.bold),
                    strutStyle: const StrutStyle(
                        forceStrutHeight: true, height: 0.7, leading: 1),
                  )),
              Container(
                  margin: const EdgeInsets.only(top: 12),
                  child: Text(
                    e,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.bold),
                    strutStyle: const StrutStyle(
                        forceStrutHeight: true, height: 0.7, leading: 1),
                  )),
            ],
          ),
          Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              color: Color.fromARGB(
                255,
                46,
                109,
                255,
              ),
            ),
            margin: const EdgeInsets.only(bottom: 16),
            height: 44,
            width: 343,
            child: const Center(
                child: Text(
              "签约",
              style: TextStyle(color: Colors.white, fontSize: 16),
            )),
          ),
        ]),
      ),
    );
  }

  ///
  String a =
      "《用户授权协议》(以下简称“本协议”)是广西掌胜科技集团有限公司（以下简称“本公司”）掌创人生平台（以下简称“本平台”）与用户（以下简称“您”）所订立的有效合约。您通过网络页面点击确认或以其他方式选择接受本协议，即表示您与本公司已达成协议并同意接受本协议的全部约定内容。";

  ///
  String b =
      "在接受本协议之前，请您仔细阅读本协议的全部内容（特别是以粗体下划线标注的内容）。如您不同意本协议的内容，或无法准确理解本协议任何条款的含义，请不要进行确认及后续操作。一旦确认即视为您同意本协议全部内容。如果您对本协议有疑问的，请通过_400 003 2229进行询问，其将向您解释。";

  ///
  String c =
      "1、您不可撤销的授权本公司将您本人的身份信息资料提交给第三方电子签名服务商和第三方CA认证机构，由本公司协助您向第三方电子签名服务商申请由CA认证机构生成、第三方电子签名服务商代发的数字证书。如因您提供的申请数字证书的身份信息有误或冒用他人身份信息导致不利后果，由您承担因此产生的全部法律责任。";

  ///
  String d =
      "2、您同意本平台采用电子合同的方式在本平台与您签订您与本平台进行交易需订立的协议，该协议可以有一份或者多份并且每一份具有同等法律效力。您根据有关协议及本网站的相关规则在本网站确认签署的电子合同即视为您本人真实意愿并以您本人名义签署的合同，具有法律效力。您应妥善保管自己的账户密码以及手机验证码等账户信息，您通过前述方式订立的电子合同对合同各方具有法律约束力，您不得以账户密码或手机验证码等账户信息被盗用或其他理由否认已订立的合同的效力或不按照该等合同履行相关义务。";

  ///
  String e =
      "3、您同意本平台采用电子合同的方式在本平台与您签订您与本平台进行交易需订立的协议，该协议可以有一份或者多份并且每一份具有同等法律效力。您根据有关协议及本网站的相关规则在本网站确认签署的电子合同即视为您本人真实意愿并以您本人名义签署的合同，具有法律效力。您应妥善保管自己的账户密码以及手机验证码等账户信息，您通过前述方式订立的电子合同对合同各方具有法律约束力，您不得以账户密码或手机验证码等账户信息被盗用或其他理由否认已订立的合同的效力或不按照该等合同履行相关义务。";
}
=======
import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';

@GetXRouteGetPage(name: EsignPageKeys.protocolDetail)

///协议详情
class EsignProtocolDetails extends StatelessWidget {
  ///

  EsignProtocolDetails({Key? key}) : super(key: key);

  ///
  void initState() {}

  ///
  void dispose() {
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "协议详情",
      body: SingleChildScrollView(
        child: Stack(children: [
          Column(
            children: [
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 22),
                  child: const Text(
                    "《用户授权协议》",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Container(
                  margin: const EdgeInsets.only(top: 16),
                  child: Text(
                    a,
                    style: const TextStyle(fontSize: 12),
                    strutStyle: const StrutStyle(
                        forceStrutHeight: true, height: 0.7, leading: 1),
                  )),
              Container(
                  margin: const EdgeInsets.only(top: 12),
                  child: Text(
                    b,
                    style: const TextStyle(fontSize: 12),
                    strutStyle: const StrutStyle(
                        forceStrutHeight: true, height: 0.7, leading: 1),
                  )),
              Container(
                  margin: const EdgeInsets.only(top: 12),
                  child: Text(
                    c,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.bold),
                    strutStyle: const StrutStyle(
                        forceStrutHeight: true, height: 0.7, leading: 1),
                  )),
              Container(
                  margin: const EdgeInsets.only(top: 12),
                  child: Text(
                    d,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.bold),
                    strutStyle: const StrutStyle(
                        forceStrutHeight: true, height: 0.7, leading: 1),
                  )),
              Container(
                  margin: const EdgeInsets.only(top: 12),
                  child: Text(
                    e,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.bold),
                    strutStyle: const StrutStyle(
                        forceStrutHeight: true, height: 0.7, leading: 1),
                  )),
            ],
          ),
          Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              color: Color.fromARGB(
                255,
                46,
                109,
                255,
              ),
            ),
            margin: const EdgeInsets.fromLTRB(16, 500, 16, 0),
            height: 44,
            width: 343,
            child: const Center(
                child: Text(
              "签约",
              style: TextStyle(color: Colors.white, fontSize: 16),
            )),
          ),
        ]),
      ),
    );
  }

  ///
  String a =
      "《用户授权协议》(以下简称“本协议”)是广西掌胜科技集团有限公司（以下简称“本公司”）掌创人生平台（以下简称“本平台”）与用户（以下简称“您”）所订立的有效合约。您通过网络页面点击确认或以其他方式选择接受本协议，即表示您与本公司已达成协议并同意接受本协议的全部约定内容。";

  ///
  String b =
      "在接受本协议之前，请您仔细阅读本协议的全部内容（特别是以粗体下划线标注的内容）。如您不同意本协议的内容，或无法准确理解本协议任何条款的含义，请不要进行确认及后续操作。一旦确认即视为您同意本协议全部内容。如果您对本协议有疑问的，请通过_400 003 2229进行询问，其将向您解释。";

  ///
  String c =
      "1、您不可撤销的授权本公司将您本人的身份信息资料提交给第三方电子签名服务商和第三方CA认证机构，由本公司协助您向第三方电子签名服务商申请由CA认证机构生成、第三方电子签名服务商代发的数字证书。如因您提供的申请数字证书的身份信息有误或冒用他人身份信息导致不利后果，由您承担因此产生的全部法律责任。";

  ///
  String d =
      "2、您同意本平台采用电子合同的方式在本平台与您签订您与本平台进行交易需订立的协议，该协议可以有一份或者多份并且每一份具有同等法律效力。您根据有关协议及本网站的相关规则在本网站确认签署的电子合同即视为您本人真实意愿并以您本人名义签署的合同，具有法律效力。您应妥善保管自己的账户密码以及手机验证码等账户信息，您通过前述方式订立的电子合同对合同各方具有法律约束力，您不得以账户密码或手机验证码等账户信息被盗用或其他理由否认已订立的合同的效力或不按照该等合同履行相关义务。";

  ///
  String e =
      "3、您同意本平台采用电子合同的方式在本平台与您签订您与本平台进行交易需订立的协议，该协议可以有一份或者多份并且每一份具有同等法律效力。您根据有关协议及本网站的相关规则在本网站确认签署的电子合同即视为您本人真实意愿并以您本人名义签署的合同，具有法律效力。您应妥善保管自己的账户密码以及手机验证码等账户信息，您通过前述方式订立的电子合同对合同各方具有法律约束力，您不得以账户密码或手机验证码等账户信息被盗用或其他理由否认已订立的合同的效力或不按照该等合同履行相关义务。";
}
>>>>>>> bfef2b282de15bd4a46d3e4511ee51df5bc00b3a
