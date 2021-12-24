import 'package:com_weclubbing_vicpalm/routes/card/bindings/card_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/card_details_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

@GetXRouteGetPage(
  name: CardPageKeys.cardQrCode,
  binding: CardDetailsBinding,
)

/// 名片二维码
class BusinessCardQrCode extends StatefulWidget {
  ///
  const BusinessCardQrCode({Key? key}) : super(key: key);

  @override
  _BusinessCardQrCodeState createState() => _BusinessCardQrCodeState();
}

class _BusinessCardQrCodeState extends State<BusinessCardQrCode> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: '我的名片二维码',
      body: Container(),
    );
  }
}
