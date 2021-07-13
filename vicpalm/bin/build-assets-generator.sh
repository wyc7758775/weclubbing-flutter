#!/usr/bin/env bash

dart pub global activate flutter_gen && dart pub global activate iconfont_builder && fluttergen -c pubspec.yaml && iconfont_builder --from assets/fonts --to lib/widgets/iconfont/iconfont_icons.dart --focus true