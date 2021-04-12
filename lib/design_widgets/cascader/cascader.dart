import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 级联选项
class DSCascadedOption {
  /// 标题
  String? name;

  /// 值
  String? code;

  /// 提示文案
  String? placeholder;

  /// 是否选中
  bool? checked;

  /// 选中项索引
  int? select;

  /// 子项
  List<DSCascadedOption>? items;

  /// 构造
  DSCascadedOption({
    this.name,
    this.code,
    this.placeholder,
    this.checked,
    this.select,
    this.items,
  });
}

/// 级联选择
class DSCascaded {
  static void show({
    String? title,
    String? placeholder,
    List<DSCascadedOption>? options,
    bool? closeable,
  }) {
    DSCascadedUtil().show(placeholder: placeholder,options: options);
  }
}

/// 级联选择工具
class DSCascadedUtil {
  static final DSCascadedUtil _singleton = DSCascadedUtil._getInstance();

  /// 工厂
  factory DSCascadedUtil() {
    return _singleton;
  }

  /// 单例
  DSCascadedUtil._getInstance();

  void show(
      {String? title,
      List<int>? value,
      String? placeholder,
      bool? closeable,
      List<DSCascadedOption>? options}) {
    final Widget child = DSCascadedView(
      placeholder: placeholder,
      options: options,
      value: value,
    );

    DSPopup.show(
      child: child,
      position: DSPopupPosition.bottom,
    );
  }
}

class DSCascadedView extends StatefulWidget {
  List<int>? value;
  String? placeholder;
  List<DSCascadedOption>? options;

  ///
  DSCascadedView({
    this.value,
    this.placeholder,
    this.options,
  });

  @override
  _DSCascadedViewState createState() => _DSCascadedViewState();
}

class _DSCascadedViewState extends State<DSCascadedView> {
  int level = 0;
  List<DSCascadedOption> list = [];

  List<DSCascadedOption> showData = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    final DSCascadedOption option = DSCascadedOption();
    option.placeholder = widget.placeholder;

    list.add(option);

    showData = widget.options!;

    widget.value ??= [];

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return DSView(
      styles: DSViewStyles(
        flexDirection: DSViewStylesFlexDirection.column,
        padding: 20,
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height * 2 / 3,
      ),
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DSView(
            styles: DSViewStyles(
                height: 70, alignItems: DSViewStylesAlignItems.center,flexDirection: DSViewStylesFlexDirection.row),
            children: getTab(),
          ),
        ),
        Expanded(
          child: Container(
            child: MediaQuery.removePadding(
              removeTop: true,
              removeBottom: true,
              context: context,
              child: ListView.builder(
                itemCount: widget.options!.length,
                itemBuilder: (context, index) {

                  bool check = false;
                  if((widget.value ?? []).length > level){
                    check = widget.value![level] == index;
                  }

                  return DSTouchable(
                    onPress: (){
                      if((widget.value ?? []).length < (level + 1)){
                        widget.value!.add(index);
                      }else{
                        widget.value![level] = index;
                      }

                      setState(() {

                      });

                      if(showData[index].items != null){
                        showData = showData[index].items!;
                        setState(() {

                        });
                      }

                    },
                    child: DSView(
                      styles: DSViewStyles(
                        height: 50,
                        alignItems: DSViewStylesAlignItems.center,
                        justifyContent: DSViewStylesJustifyContent.spaceBetween
                      ),
                      children: [
                        DSTextView(text: showData[index].name,),
//                        if((widget.value?[level] ?? -1) == index)
                        if(check)
                          const DSIcon(DSIcons.success,color: Colors.red,size: 20,)
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        )
      ],
    );
  }

  List<Widget>? getTab() {
    final List<Widget> children = [];

    for (int i = 0; i < list.length; i++) {
      children.add(InkWell(
        onTap: () {
          level = i;
          setState(() {});
        },
        child: DSView(
          styles: DSViewStyles(marginRight: 30,),
          children: [
            IntrinsicWidth(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DSTextView(
                    text: list[i].name ?? list[i].placeholder,
                  ),
                  if (i == level)
                    Container(
                      height: 3,
                      color: Colors.red,
                      margin: const EdgeInsets.only(top: 15),
                    )
                ],
              ),
            )
          ],
        ),
      ));
    }

    return children;
  }
}
