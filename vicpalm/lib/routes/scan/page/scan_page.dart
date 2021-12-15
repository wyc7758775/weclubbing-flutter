import 'dart:io';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/scan/bindings/scan_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/scan/constants/page_keys.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/scan/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/scan/bindings/scan_bindings.dart';

/// create by 韦斌 on 2021/11/25 16:41
/// 说明: 扫一扫
@GetXRouteGetPage(
  name: ScanPageKeys.scanPage,
  binding: ScanBinding,
)
class ScanPage extends StatefulWidget {
  /// 扫一扫
  const ScanPage({
    Key? key,
  }) : super(key: key);

  @override
  _ScanPageState createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  /// key
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

  /// 结果
  Barcode? result;

  /// 控制器
  QRViewController? controller;

  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller!.pauseCamera();
    } else if (Platform.isIOS) {
      controller!.resumeCamera();
    }
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "扫一扫",
      // appBarColor: Colors.transparent,
      showAppBar: false,
      body: Stack(
        children: [
          QRView(
            key: qrKey,
            onQRViewCreated: _onQRViewCreated,
            overlay: QrScannerOverlayShape(
              borderColor: Colors.red,
              borderWidth: 10,
              borderRadius: 10,
              borderLength: 30,
              // cutOutBottomOffset: 100,
              // cutOutSize: scanArea,
            ),
            onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
          ),
          Positioned(
            bottom: MediaQuery.of(context).padding.bottom,
            left: 0,
            right: 0,
            top: 0,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  title: const Text("扫一扫"),
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(bottom: 50),
                      // alignment: Alignment.bottomCenter,
                      child: Text(
                        "扫一扫用户二维码、邀请码、券码等",
                        style: TextStyle(
                          color: context.color_ffffff,
                        ),
                      ),
                    ),
                    if (result != null)
                      Column(
                        children: [
                          Text(
                            'Type: ${describeEnum(result!.format)}',
                            style: context.t14.color_ffffff(context),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Data: ${result!.code}',
                            style: context.t14.color_ffffff(context),
                          ),
                        ],
                      ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        DSTouchable(
                          onPress: () async {
                            await controller?.toggleFlash();
                            setState(() {});
                          },
                          child: Container(
                            padding: EdgeInsets.all(context.wbSize.s12),
                            decoration: BoxDecoration(
                              color: context.color_000000.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Icon(
                              Icons.flashlight_on,
                              color: context.color_ffffff,
                              size: 30,
                            ),
                          ),
                        ),
                        DSTouchable(
                          onPress: () async {
                            await controller?.flipCamera();
                            setState(() {});
                          },
                          child: Container(
                            padding: EdgeInsets.all(context.wbSize.s12),
                            decoration: BoxDecoration(
                              color: context.color_000000.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Icon(
                              Icons.cameraswitch,
                              color: context.color_ffffff,
                              size: 30,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    setState(() {
      this.controller = controller;
    });
    controller.scannedDataStream.listen((scanData) {
      // Get.back<Barcode>(result: scanData);

      setState(() {
        result = scanData;
      });
    });
  }

  void _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
    if (!p) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('没有权限')),
      );
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
