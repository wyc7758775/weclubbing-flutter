import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/layout/layout.dart';
import 'package:weclubbing/design_widgets/layout/layout_item.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetLayoutExample)
class LayoutExample extends GetView<dynamic> {
  Widget title(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child:
          Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSView(
              styles: DSViewStyles(
                  height: 40,
                  alignItems: DSViewStylesAlignItems.center,
                  flexDirection: DSViewStylesFlexDirection.row),
              children: [
                DSTextView(
                    text: "基础用法",
                    styles: DSTextViewStyles(color: Color(0xff999999)))
              ],
            ),
            Layout(
              styles: DSViewStyles(height: 40, marginBottom: 10),
              children: [
                LayoutItem(
                  span: 8,
                  styles: DSViewStyles(
                      height: 40,
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center,
                      backgroundColor: Colors.blue),
                  child: DSTextView(
                    text: "span:8",
                    styles: DSTextViewStyles(
                        color: Colors.white,
                        textAlign: DSTextViewTextAlign.center),
                  ),
                ),
                LayoutItem(
                  span: 8,
                  styles: DSViewStyles(
                      height: 40,
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center,
                      backgroundColor: Colors.blue[300]),
                  child: DSTextView(
                    text: "span:8",
                    styles: DSTextViewStyles(
                        color: Colors.white,
                        textAlign: DSTextViewTextAlign.center),
                  ),
                ),
                LayoutItem(
                  span: 8,
                  styles: DSViewStyles(
                      height: 40,
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center,
                      backgroundColor: Colors.blue),
                  child: DSTextView(
                    text: "span:8",
                    styles: DSTextViewStyles(
                        color: Colors.white,
                        textAlign: DSTextViewTextAlign.center),
                  ),
                )
              ],
            ),
            Layout(
              styles: DSViewStyles(height: 40, marginBottom: 10),
              children: [
                LayoutItem(
                  span: 4,
                  styles: DSViewStyles(
                      height: 40,
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center,
                      backgroundColor: Colors.blue),
                  child: DSTextView(
                    text: "span:4",
                    styles: DSTextViewStyles(
                        color: Colors.white,
                        textAlign: DSTextViewTextAlign.center),
                  ),
                ),
                LayoutItem(
                  span: 10,
                  offset: 4,
                  styles: DSViewStyles(
                      height: 40,
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center,
                      backgroundColor: Colors.blue[300]),
                  child: DSTextView(
                    text: "offset:4,span:10",
                    styles: DSTextViewStyles(
                        color: Colors.white,
                        textAlign: DSTextViewTextAlign.center),
                  ),
                ),
              ],
            ),
            Layout(
              styles: DSViewStyles(height: 40, marginBottom: 40),
              children: [
                LayoutItem(
                  span: 12,
                  offset: 12,
                  styles: DSViewStyles(
                      height: 40,
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center,
                      backgroundColor: Colors.blue),
                  child: DSTextView(
                    text: "offset:4,span:10",
                    styles: DSTextViewStyles(
                        color: Colors.white,
                        textAlign: DSTextViewTextAlign.center),
                  ),
                ),
              ],
            ),
            DSView(
              styles: DSViewStyles(
                  height: 40,
                  flexDirection: DSViewStylesFlexDirection.row,
                  alignItems: DSViewStylesAlignItems.center),
              children: [
                DSTextView(
                  text: "在列元素之间增加间距",
                  styles: DSTextViewStyles(color: Color(0xff999999)),
                )
              ],
            ),
            Layout(
              gutter: 20,
              styles: DSViewStyles(height: 40, marginBottom: 20),
              children: [
                LayoutItem(
                  span: 8,
                  styles: DSViewStyles(
                      height: 40,
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center,
                      backgroundColor: Colors.blue),
                  child: DSTextView(
                    text: "span:8",
                    styles: DSTextViewStyles(
                        color: Colors.white,
                        textAlign: DSTextViewTextAlign.center),
                  ),
                ),
                LayoutItem(
                  span: 8,
                  styles: DSViewStyles(
                      height: 40,
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center,
                      backgroundColor: Colors.blue),
                  child: DSTextView(
                    text: "span:8",
                    styles: DSTextViewStyles(
                        color: Colors.white,
                        textAlign: DSTextViewTextAlign.center),
                  ),
                ),
                LayoutItem(
                  span: 8,
                  styles: DSViewStyles(
                      height: 40,
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center,
                      backgroundColor: Colors.blue),
                  child: DSTextView(
                    text: "span:8",
                    styles: DSTextViewStyles(
                        color: Colors.white,
                        textAlign: DSTextViewTextAlign.center),
                  ),
                ),
              ],
            ),
            DSView(
              styles: DSViewStyles(
                  height: 40,
                  flexDirection: DSViewStylesFlexDirection.row,
                  alignItems: DSViewStylesAlignItems.center),
              children: [
                DSTextView(
                  text: "对齐方式",
                  styles: DSTextViewStyles(color: Color(0xff999999)),
                )
              ],
            ),
            Layout(
                styles: DSViewStyles(
                    height: 40,
                    marginBottom: 10,
                    justifyContent: DSViewStylesJustifyContent.center),
                children: [
                  LayoutItem(
                    span: 6,
                    styles: DSViewStyles(
                        height: 40,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.blue),
                    child: DSTextView(
                      text: "span:6",
                      styles: DSTextViewStyles(
                          color: Colors.white,
                          textAlign: DSTextViewTextAlign.center),
                    ),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: DSViewStyles(
                        height: 40,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.blue[300]),
                    child: DSTextView(
                      text: "span:6",
                      styles: DSTextViewStyles(
                          color: Colors.white,
                          textAlign: DSTextViewTextAlign.center),
                    ),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: DSViewStyles(
                        height: 40,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.blue),
                    child: DSTextView(
                      text: "span:6",
                      styles: DSTextViewStyles(
                          color: Colors.white,
                          textAlign: DSTextViewTextAlign.center),
                    ),
                  ),
                ]),
            Layout(
                styles: DSViewStyles(
                    height: 40,
                    marginBottom: 10,
                    justifyContent: DSViewStylesJustifyContent.flexEnd),
                children: [
                  LayoutItem(
                    span: 6,
                    styles: DSViewStyles(
                        height: 40,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.blue),
                    child: DSTextView(
                      text: "span:6",
                      styles: DSTextViewStyles(
                          color: Colors.white,
                          textAlign: DSTextViewTextAlign.center),
                    ),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: DSViewStyles(
                        height: 40,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.blue[300]),
                    child: DSTextView(
                      text: "span:6",
                      styles: DSTextViewStyles(
                          color: Colors.white,
                          textAlign: DSTextViewTextAlign.center),
                    ),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: DSViewStyles(
                        height: 40,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.blue),
                    child: DSTextView(
                      text: "span:6",
                      styles: DSTextViewStyles(
                          color: Colors.white,
                          textAlign: DSTextViewTextAlign.center),
                    ),
                  ),
                ]),
            Layout(
                styles: DSViewStyles(
                    height: 40,
                    marginBottom: 10,
                    justifyContent: DSViewStylesJustifyContent.spaceBetween),
                children: [
                  LayoutItem(
                    span: 6,
                    styles: DSViewStyles(
                        height: 40,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.blue),
                    child: DSTextView(
                      text: "span:6",
                      styles: DSTextViewStyles(
                          color: Colors.white,
                          textAlign: DSTextViewTextAlign.center),
                    ),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: DSViewStyles(
                        height: 40,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.blue[300]),
                    child: DSTextView(
                      text: "span:6",
                      styles: DSTextViewStyles(
                          color: Colors.white,
                          textAlign: DSTextViewTextAlign.center),
                    ),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: DSViewStyles(
                        height: 40,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.blue),
                    child: DSTextView(
                      text: "span:6",
                      styles: DSTextViewStyles(
                          color: Colors.white,
                          textAlign: DSTextViewTextAlign.center),
                    ),
                  ),
                ]),
            Layout(
                styles: DSViewStyles(
                    height: 40,
                    marginBottom: 10,
                    justifyContent: DSViewStylesJustifyContent.spaceAround),
                children: [
                  LayoutItem(
                    span: 6,
                    styles: DSViewStyles(
                        height: 40,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.blue),
                    child: DSTextView(
                      text: "span:6",
                      styles: DSTextViewStyles(
                          color: Colors.white,
                          textAlign: DSTextViewTextAlign.center),
                    ),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: DSViewStyles(
                        height: 40,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.blue[300]),
                    child: DSTextView(
                      text: "span:6",
                      styles: DSTextViewStyles(
                          color: Colors.white,
                          textAlign: DSTextViewTextAlign.center),
                    ),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: DSViewStyles(
                        height: 40,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.blue),
                    child: DSTextView(
                      text: "span:6",
                      styles: DSTextViewStyles(
                          color: Colors.white,
                          textAlign: DSTextViewTextAlign.center),
                    ),
                  ),
                ]),
            InkWell(
              child: Text("aa"),
              onTap: () {
                showModalBottomSheet<dynamic>(context: context,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(topRight: Radius.circular(10),topLeft: Radius.circular(10))
                    ),
                    builder: (context){
                  return Container(
                    height: 100,
                  );
                });
              },
            )
          ],
        ),
      ),
    );
  }
}
