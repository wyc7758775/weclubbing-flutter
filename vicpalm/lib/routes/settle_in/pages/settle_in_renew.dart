import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
export 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

///
@GetXRouteGetPage(
    name: SettlePageKeys.settleInRenew,
    binding: SettleInBinding,
    middlewares: [MustSignIn])

///续费模块
class SettleInRenew extends StatefulWidget {
  ///
  const SettleInRenew({Key? key}) : super(key: key);

  @override
  _SettleInRenewState createState() => _SettleInRenewState();
}

class _SettleInRenewState extends State<SettleInRenew> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "续费",
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                    child: Column(
                      children: [],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
