import 'package:com_weclubbing_vicpalm/routes/card/pages/test/modal_fit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(platform: TargetPlatform.iOS),
      title: 'BottomSheet Modals',
      // builder: (context, Widget? child) => child!,
      onGenerateRoute: (RouteSettings settings) {
        return MaterialWithModalsPageRoute<dynamic>(
          builder: (_) => const test(),
        );
      },
      debugShowCheckedModeBanner: false,
      // home: test(),
    );
  }
}

class test extends StatefulWidget {
  const test({Key? key}) : super(key: key);

  @override
  _testState createState() => _testState();
}

class _testState extends State<test> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        primary: true,
        child: SafeArea(
          bottom: false,
          child: InkWell(
            onTap: () {
              showBottomSheet<dynamic>(
                  context: context,
                  builder: (BuildContext context) {
                    return Container(
                      width: 100,
                      height: 100,
                      color: Colors.red,
                    );
                  });
            },
            child: ListTile(
                title: Text('Cupertino Small Modal forced to expand'),
                onTap: () => showCupertinoModalBottomSheet<dynamic>(
                      expand: true,
                      context: context,
                      backgroundColor: Colors.transparent,
                      builder: (context) => ModalFit(),
                    )),
          ),
        ),
      ),
    );
  }
}
