import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/study_response.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 学习园地精选推荐item
class StudyCenterItem extends StatelessWidget {
  ///
  final StudyResponseDataList? dataList;

  ///
  final bool? isPlay;

  ///
  const StudyCenterItem({Key? key, this.dataList, this.isPlay = true})
      : super(key: key);

  /// 标题字体样式
  TextStyle get _titleStyle => TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: DSColors.black,
      );

  /// 内容字体样式
  TextStyle get _contentStyle =>
      TextStyle(fontSize: 12, color: DSColors.black9);

  /// 播放字体样式
  TextStyle get _playStyle => TextStyle(fontSize: 10, color: DSColors.black9);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12, left: 12, right: 12),
      decoration: BoxDecoration(
          color: DSColors.white,
          borderRadius: const BorderRadius.all(Radius.circular(5.0))),
      height: 120,
      child: Row(
        children: [
          const SizedBox(width: 5),
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(7.0),
                child: Image.network(dataList?.icon ?? '',
                    width: 100, height: 100),
              ),
              if (isPlay!)
                const Positioned(
                  right: 5,
                  top: 5,
                  child: DSIcon(icon: DSIcons.playCircleO),
                ),
            ],
          ),
          const SizedBox(width: 5),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(height: 10),
              Row(
                children: [
                  Flexible(
                    child: DSText(
                      data: dataList?.title ?? '',
                      style: _titleStyle,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 20),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Flexible(
                    child: DSText(
                      data: dataList?.context ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: _contentStyle,
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  DSText(
                      data: '播放 . ${dataList?.reading ?? ''}',
                      style: _playStyle),
                  Expanded(child: Container()),
                  const DSIcon(icon: DSIcons.shareO),
                  DSText(data: '分享', style: _playStyle),
                  const SizedBox(width: 10),
                ],
              ),
              const SizedBox(height: 10),
            ],
          )),
        ],
      ),
    );
  }
}
