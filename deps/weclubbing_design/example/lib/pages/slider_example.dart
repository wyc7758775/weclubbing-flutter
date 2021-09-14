import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design_example/constants/page_keys.dart';

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetSliderExample)
class SliderExample extends StatefulWidget {
  @override
  _SliderExampleState createState() => _SliderExampleState();
}

///
class _SliderExampleState extends State<SliderExample> {
  double _min = 1;
  double _max = 100;
  int _divisions = 20;
  double _sliderValue = 50;

  DSSliderRangeValues _rangeValues = DSSliderRangeValues(1, 50);

  @override
  Widget build(BuildContext context) {
    final _label = _sliderValue.toInt().toString();
    final _labels = DSSliderRangeLabels(
      _rangeValues.start.toInt().toString(),
      _rangeValues.end.toInt().toString(),
    );
    return Scaffold(
      appBar: const DSNavBar(titleText: 'slider 滑块'),
      body: SingleChildScrollView(
        // padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSSlider(
              value: _sliderValue,
              min: _min,
              max: _max,
              label: _label,
              onChangeStart: _onChangeStart,
              onChanged: _onChanged,
              onChangeEnd: _onChangeEnd,
            ),
            const SizedBox(height: 20),
            DSSlider(
              value: _sliderValue,
              min: _min,
              max: _max,
              activeColor: Colors.red,
              inactiveColor: Colors.green,
              label: _label,
              onChangeStart: _onChangeStart,
              onChanged: _onChanged,
              onChangeEnd: _onChangeEnd,
            ),
            const SizedBox(height: 20),
            DSSlider(
              value: _sliderValue,
              min: _min,
              max: _max,
              divisions: _divisions,
              label: _label,
              onChangeStart: _onChangeStart,
              onChanged: _onChanged,
              onChangeEnd: _onChangeEnd,
            ),
            const SizedBox(height: 20),
            DSRangeSlider(
              values: _rangeValues,
              min: _min,
              max: _max,
              labels: _labels,
              onChangeStart: _onRangeChangeStart,
              onChanged: _onRangeChanged,
              onChangeEnd: _onRangeChangeEnd,
            ),
            const SizedBox(height: 20),
            DSRangeSlider(
              values: _rangeValues,
              min: _min,
              max: _max,
              divisions: _divisions,
              labels: _labels,
              onChangeStart: _onRangeChangeStart,
              onChanged: _onRangeChanged,
              onChangeEnd: _onRangeChangeEnd,
            ),
            // const SizedBox(height: 1000),
          ],
        ),
      ),
    );
  }

  void _onChangeStart(double value) {
    // debugPrint('onChangeStart');
    setState(() {
      _sliderValue = value;
    });
  }

  void _onChanged(double value) {
    // debugPrint('onChanged');
    setState(() {
      _sliderValue = value;
    });
  }

  void _onChangeEnd(double value) {
    // debugPrint('onChangeEnd');
    setState(() {
      _sliderValue = value;
    });
  }

  void _onRangeChangeStart(DSSliderRangeValues value) {
    // debugPrint('onRangeChangeStart');
    setState(() {
      _rangeValues = value;
    });
  }

  void _onRangeChanged(DSSliderRangeValues value) {
    // debugPrint('onRangeChanged');
    setState(() {
      _rangeValues = value;
    });
  }

  void _onRangeChangeEnd(DSSliderRangeValues value) {
    // debugPrint('onRangeChangeEnd');
    setState(() {
      _rangeValues = value;
    });
  }
}
