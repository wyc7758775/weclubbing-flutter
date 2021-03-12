import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/icon/icon.dart';
import 'package:weclubbing/design_widgets/icon/icons.dart';

///评分
class DSRate extends StatefulWidget {
  ///评分
  DSRate(
      {Key? key,
      this.max = 5,
      this.rate = 0,
      this.selectedImage,
      this.unSelectedImage,
      this.selectedColor = Colors.red,
      this.unSelectedColor = Colors.grey,
      this.size = 20,
      this.disable = true,
      this.readOnly = false,
      this.spacing = 5,
      this.allowHalf = false,
      this.styles,
      this.onChange})
      : assert(rate <= max),
        super(key: key);

  ///最大数量
  int max;

  /// 分数
  double rate;

  ///选中图标
  Widget? selectedImage;

  ///未选中图标
  Widget? unSelectedImage;

  ///选中颜色
  Color selectedColor;

  ///未选颜色
  Color unSelectedColor;

  ///大小
  double size;

  ///禁用
  bool disable;

  ///只读
  bool readOnly;

  ///间距
  double spacing;

  ///是否半星
  bool allowHalf;

  ///样式
  DSViewStyles? styles;

  ///监听分数改变
  Function(double?)? onChange;

  @override
  _DSRateState createState() => _DSRateState();
}

class _DSRateState extends State<DSRate> {
  DSViewStyles get _containerStyles =>
      DSViewStyles(display: DSViewStylesDisplay.stack).merge(widget.styles);

  DSViewStyles get _rowStyle => DSViewStyles(
      display: DSViewStylesDisplay.flex,
      flexWrap: DSViewStylesFlexWrap.wrap,
      flexDirection: DSViewStylesFlexDirection.row);

  double totalLength = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    totalLength = widget.size * widget.max + widget.spacing * (widget.max - 1);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onHorizontalDragUpdate: _startDrag,
          child: DSView(
            styles: _rowStyle,
            children: getUnselectImage(),
          ),
        ),
        GestureDetector(
          onHorizontalDragUpdate: _startDrag,
          child: DSView(
            styles: _rowStyle,
            children: getSelectImage(),
          ),
        )
      ],
    );
  }

  List<Widget> getUnselectImage() {
    final Widget unSelectImage = widget.unSelectedImage ??
        DSIcon(
          DSIcons.starO,
          size: widget.size,
          color: widget.disable ? widget.unSelectedColor : Colors.grey,
        );
    final List<Widget> unSelectList = [];
    for (var index = 0; index < widget.max; index++) {
      unSelectList.add(GestureDetector(
        onTapDown: (pos) {
          changeRate(index, pos.localPosition);
        },
        child: DSView(
          styles: DSViewStyles(marginRight: widget.spacing),
          children: [unSelectImage],
        ),
      ));
    }
    return unSelectList;
  }

  List<Widget> getSelectImage() {
    int solidCount = widget.rate.floor();
    double surplusCount = widget.rate - solidCount;

    final Widget selectedImage = widget.selectedImage ??
        DSIcon(
          DSIcons.star,
          size: widget.size,
          color: widget.disable ? widget.selectedColor : Colors.grey,
        );

    final List<Widget> selectedList = [];
    for (int i = 0; i < solidCount; i++) {
      selectedList.add(GestureDetector(
        onTapDown: (pos){
          changeRate(i,pos.localPosition);
        },
        child: DSView(
          styles: DSViewStyles(marginRight: widget.spacing),
          children: [selectedImage],
        ),
      ));
    }

    if (surplusCount > 0) {
      final Widget surplusStar = GestureDetector(
        onTap: (){
        },
        onTapDown: (pos){
          changeRate(widget.rate.floor(), pos.localPosition);
        },
        child: DSView(
          children:[ClipRect(
            clipper: MyRectClipper(width: surplusCount * widget.size),
            child: DSView(
              styles: DSViewStyles(marginRight: widget.spacing),
              children: [selectedImage],
            ),
          )]
        ),
      );

      selectedList.add(surplusStar);
    }
    return selectedList;
  }

  void changeRate(int index,Offset loc){
    if(!widget.disable || widget.readOnly){
      return;
    }
    double count = 1;
    if (widget.allowHalf) {
      if (loc.dx < widget.size / 2) {
        count = 0.5;
      } else {
        count = 1;
      }
    }
    widget.rate = double.parse((index + count).toString());
    if (widget.onChange != null) {
      widget.onChange!(widget.rate);
    }
    setState(() {});
  }

  void _startDrag(DragUpdateDetails pos){
    if(!widget.disable || widget.readOnly){
      return;
    }
    if(pos.localPosition.dx > totalLength){
      return;
    }
    widget.rate = pos.localPosition.dx / totalLength * widget.max;
    if(widget.allowHalf){
      widget.rate = widget.rate.floor() + ((widget.rate - widget.rate.floor() > 0.5) ? 1 : 0.5);
    }else{
      widget.rate = widget.rate.floor() + 1;
    }
    if (widget.onChange != null) {
      widget.onChange!(widget.rate);
    }
    setState(() {

    });
  }

}

///裁剪
class MyRectClipper extends CustomClipper<Rect> {
  final double width;

  ///裁剪
  MyRectClipper({this.width = 0});

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(0, 0, width, size.height);
  }

  @override
  bool shouldReclip(MyRectClipper oldClipper) {
    return width != oldClipper.width;
  }
}
