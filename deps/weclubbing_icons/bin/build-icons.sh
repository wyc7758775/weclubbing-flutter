#!/usr/bin/env bash

dart pub global activate icon_font_generator && icon_font_generator --from=assets/icons --class-name=WeclubbingIcons --out-font=assets/fonts/weclubbing_icons.ttf --out-flutter=lib/gen/icons.gen.dart --package weclubbing_icons --normalize