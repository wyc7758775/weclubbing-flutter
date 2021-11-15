import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

void main() {
  WBAdapterBinding.ensureInitialized();
  runWBAdapterApp(const App());
}

class App extends StatelessWidget {
  const App({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const DesignPreview(),
      builder: (BuildContext context, Widget? child) {
        return WBTheme(child: child ?? const SizedBox.shrink());
      },
    );
  }
}

class DesignPreview extends StatefulWidget {
  const DesignPreview({Key? key}) : super(key: key);

  @override
  State<DesignPreview> createState() => _DesignPreviewState();
}

class _DesignPreviewState extends State<DesignPreview> {
  ///
  WBAdapter get _adapter => WBAdapter();

  ///
  final _fws = FontWeight.values;

  ///
  double _fs = 8;

  ///
  FontWeight _fw = FontWeight.w100;

  ///
  int _size = 2;

  @override
  Widget build(BuildContext context) {
    final _string = '''

适配参数：

设计宽度(width)：${_adapter.design.width}
设计高度(height)：${_adapter.design.height}
设计像素密度(devicePixelRatio)：${_adapter.design.devicePixelRatio}

设备宽度(screenWidth)：${_adapter.screenWidth}
设备高度(screenHeight)：${_adapter.screenHeight}
设备像素密度(screenDevicePixelRatio)：${_adapter.screenDevicePixelRatio}

自适应宽度(adaptScreenWidth)：${_adapter.adaptScreenWidth}
自适应高度(adaptScreenHeight)：${_adapter.adaptScreenHeight}
自适应像素密度(adaptScreenDevicePixelRatio)：${_adapter.adaptScreenDevicePixelRatio}
''';
    final _systemTextStyle = TextStyle(
      fontSize: _fs,
      fontWeight: _fw,
    );
    final _adaptTextStyle = context.typography.size1
        .copyWith(fontSize: _fs.adaptFontSize)
        .setFW(_fw);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('WBTheme Demo')),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_string),
            const SizedBox(height: 8),
            const Text('整体适配:'),
            const Text('当前适配规则：'),
            const Text('设计、设备、适配像素密度任二相等不做适配'),
            const Text('若像素密度（设计 > 设备，缩小，否则放大）'),
            const SizedBox(height: 8),
            ..._renderTextWidgets(),
            const Text('通过滚轮调整字体：'),
            const Text('系统：'),
            Container(
              color: Colors.blue,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '字号 size (${_systemTextStyle.fontSize!.toStringAsFixed(2)}) 粗细 weight (${_systemTextStyle.fontWeight.toString().replaceAll('FontWeight.w', '')})',
                      style: _systemTextStyle,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ),
            const Text('适配：'),
            Container(
              color: Colors.blue,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '字号 size (${_adaptTextStyle.fontSize!.toStringAsFixed(2)}) 粗细 weight (${_adaptTextStyle.fontWeight.toString().replaceAll('FontWeight.w', '')})',
                      style: _adaptTextStyle,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ),
            TextField(
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: '输入框',
              ),
              style: _adaptTextStyle,
            ),
            SizedBox(
              height: 6 * 40,
              child: Row(
                children: [
                  Expanded(
                    child: CupertinoPicker.builder(
                      childCount: 161,
                      itemExtent: 40,
                      onSelectedItemChanged: (index) {
                        setState(() {
                          _fs = 8 + (index * 0.2);
                        });
                      },
                      itemBuilder: (context, index) {
                        return Container(
                          height: 40,
                          alignment: Alignment.center,
                          child: Text(
                            (8 + (index * 0.2)).toStringAsFixed(2).toString(),
                          ),
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: CupertinoPicker.builder(
                      childCount: _fws.length,
                      itemExtent: 40,
                      onSelectedItemChanged: (index) {
                        setState(() {
                          _fw = _fws[index];
                        });
                      },
                      itemBuilder: (context, index) {
                        return Container(
                          height: 40,
                          alignment: Alignment.center,
                          child: Text(
                            _fws[index]
                                .toString()
                                .replaceAll('FontWeight.w', ''),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text('间距：'),
            ..._renderSizeWidgets(),
            const SizedBox(height: 8),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$_size'),
                Container(
                  color: Colors.green,
                  width: _size.toDouble(),
                  height: 20,
                ),
              ],
            ),
            SizedBox(
              height: 6 * 40,
              child: CupertinoPicker.builder(
                childCount: (MediaQuery.of(context).size.width / 2).ceil(),
                itemExtent: 40,
                onSelectedItemChanged: (index) {
                  setState(() {
                    _size = (index + 1) * 2;
                  });
                },
                itemBuilder: (context, index) {
                  return Container(
                    height: 40,
                    alignment: Alignment.center,
                    child: Text(
                      ((index + 1) * 2).toString(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  ///
  List<Widget> _renderTextWidgets() {
    final _typography = context.typography;
    final _textStyles = <String, TextStyle>{
      'size1': _typography.size1,
      'size2': _typography.size2,
      'size3': _typography.size3,
      'size4': _typography.size4,
      'size5': _typography.size5,
      'size6': _typography.size6,
      'size7': _typography.size7,
      'size8': _typography.size8,
      'size9': _typography.size9,
      'size10': _typography.size10,
      'size11': _typography.size11,
      'size12': _typography.size12,
    };
    final _widgets = <Widget>[];
    _textStyles.forEach((key, style) {
      _widgets.add(
        Container(
          color: Colors.blue,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '名称($key) 字号(${style.fontSize}) 粗细(${style.fontWeight.toString().replaceAll('FontWeight.w', '')})',
                  style: style,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
      );
      _widgets.add(const SizedBox(height: 8));
    });
    return _widgets;
  }

  ///
  List<Widget> _renderSizeWidgets() {
    final _widgets = <Widget>[];
    _widgets.add(
      Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('设备宽度(screenWidth)：${_adapter.screenWidth}'),
          Container(
            color: Colors.blue,
            width: _adapter.screenWidth.toDouble(),
            height: 20,
          ),
        ],
      ),
    );
    _widgets.add(
      Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('自适应宽度(adaptWidth)：${_adapter.adaptScreenWidth}'),
          Container(
            color: Colors.blue,
            width: _adapter.adaptScreenWidth.toDouble(),
            height: 20,
          ),
        ],
      ),
    );
    _widgets.add(
      Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('最大宽度(width)：${MediaQuery.of(context).size.width}'),
          Container(
            color: Colors.blue,
            width: _adapter.adaptScreenWidth.toDouble(),
            height: 20,
          ),
        ],
      ),
    );
    for (var e in List.generate(12, (i) => i)) {
      final _e = 2 * (e + 1);
      _widgets.add(
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('$_e'),
            Container(
              color: Colors.blue,
              width: _e.toDouble(),
              height: 20,
            ),
          ],
        ),
      );
    }
    return _widgets;
  }
}
