import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

DSLoaderEvent _event = DSLoaderEvent.done();

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetLoaderExample)
class LoaderExample extends StatefulWidget {
  @override
  _LoaderExampleState createState() => _LoaderExampleState();
}

///
class _LoaderExampleState extends State<LoaderExample> {
  final _loaderController = DSLoaderController();

  bool _pressResetState = false;

  @override
  Widget build(BuildContext context) {
    _event = DSLoaderEvent.done();
    return Scaffold(
      appBar: DSNavBar(titleText: 'Loader 数据加载'),
      body: Column(
        children: [
          Expanded(
            child: DSLoader(
              builder: (_) => Container(
                color: Colors.blue,
                alignment: Alignment.center,
                child: Text('加载成功'),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: DSLoader.withRefresher(
              controller: _loaderController,
              request: _request,
              builder: (_) => Column(
                children: [
                  Container(
                    color: Colors.green,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        DSButton(text: '重置', onPress: _reset),
                        DSButton(text: '空', onPress: _empty),
                        DSButton(text: '错误', onPress: _error),
                        DSButton(text: '自定义错误', onPress: _customError),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<DSLoaderEvent> _request() async {
    await Future<void>.delayed(const Duration(seconds: 1));
    if (_pressResetState) {
      _pressResetState = false;
      return _event;
    }
    return const DSLoaderEvent.done();
  }

  void _resetState() {
    _pressResetState = true;
    _loaderController.initState();
  }

  void _reset() {
    _event = DSLoaderEvent.done();
    _resetState();
  }

  void _empty() {
    _event = DSLoaderEvent.empty();
    _resetState();
  }

  void _error() {
    _event = DSLoaderEvent.error();
    _resetState();
  }

  void _customError() {
    _event = DSLoaderEvent.error(message: '自定义错误');
    _resetState();
  }
}
