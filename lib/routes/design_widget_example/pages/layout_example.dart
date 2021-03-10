
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/layout/layout.dart';
import 'package:weclubbing/design_widgets/layout/layout_item.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetLayoutExample)
class LayoutExample extends GetView<dynamic>{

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
            View(
              styles: ViewStyles(
                height: 40,
                alignItems: ViewStylesAlignItems.center,
                flexDirection: ViewStylesFlexDirection.row
              ),
              children: [
                TextView(text: "基础用法",styles: TextViewStyles(color: Color(0xff999999)))
              ],
            ),
            Layout(
                styles: ViewStyles(
                    height: 40,
                  marginBottom: 10
                ),
                children: [
                  LayoutItem(
                    span: 8,
                    styles: ViewStyles(
                        height: 40,
                        justifyContent: ViewStylesJustifyContent.center,
                        alignItems: ViewStylesAlignItems.center,
                        backgroundColor: Colors.blue
                    ),
                    child: TextView(text: "span:8",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                  ),
                  LayoutItem(
                    span: 8,
                    styles: ViewStyles(
                        height: 40,
                        justifyContent: ViewStylesJustifyContent.center,
                        alignItems: ViewStylesAlignItems.center,
                        backgroundColor: Colors.blue[300]
                    ),
                    child: TextView(text: "span:8",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                  ),
                  LayoutItem(
                    span: 8,
                    styles: ViewStyles(
                        height: 40,
                        justifyContent: ViewStylesJustifyContent.center,
                        alignItems: ViewStylesAlignItems.center,
                        backgroundColor: Colors.blue
                    ),
                    child: TextView(text: "span:8",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                  ),
                ]),
            Layout(
              styles: ViewStyles(
                height: 40,
                marginBottom: 10
              ),
              children: [
                LayoutItem(
                  span: 4,
                  styles: ViewStyles(
                      height: 40,
                      justifyContent: ViewStylesJustifyContent.center,
                      alignItems: ViewStylesAlignItems.center,
                      backgroundColor: Colors.blue
                  ),
                  child: TextView(text: "span:4",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                ),
                LayoutItem(
                  span: 10,
                  offset: 4,
                  styles: ViewStyles(
                      height: 40,
                      justifyContent: ViewStylesJustifyContent.center,
                      alignItems: ViewStylesAlignItems.center,
                      backgroundColor: Colors.blue[300]
                  ),
                  child: TextView(text: "offset:4,span:10",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                ),
              ],
            ),
            Layout(
              styles: ViewStyles(
                  height: 40,
                  marginBottom: 40
              ),
              children: [
                LayoutItem(
                  span: 12,
                  offset: 12,
                  styles: ViewStyles(
                      height: 40,
                      justifyContent: ViewStylesJustifyContent.center,
                      alignItems: ViewStylesAlignItems.center,
                      backgroundColor: Colors.blue
                  ),
                  child: TextView(text: "offset:4,span:10",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                ),
              ],
            ),
            View(
              styles: ViewStyles(
                height: 40,
                flexDirection: ViewStylesFlexDirection.row,
                alignItems: ViewStylesAlignItems.center
              ),
              children: [
                TextView(text: "在列元素之间增加间距",styles: TextViewStyles(color: Color(0xff999999)),)
              ],
            ),
            Layout(
              gutter: 20,
              styles: ViewStyles(
                  height: 40,
                  marginBottom: 20
              ),
              children: [
                LayoutItem(
                  span: 8,
                  styles: ViewStyles(
                      height: 40,
                      justifyContent: ViewStylesJustifyContent.center,
                      alignItems: ViewStylesAlignItems.center,
                      backgroundColor: Colors.blue
                  ),
                  child: TextView(text: "span:8",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                ),
                LayoutItem(
                  span: 8,
                  styles: ViewStyles(
                      height: 40,
                      justifyContent: ViewStylesJustifyContent.center,
                      alignItems: ViewStylesAlignItems.center,
                      backgroundColor: Colors.blue
                  ),
                  child: TextView(text: "span:8",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                ),
                LayoutItem(
                  span: 8,
                  styles: ViewStyles(
                      height: 40,
                      justifyContent: ViewStylesJustifyContent.center,
                      alignItems: ViewStylesAlignItems.center,
                      backgroundColor: Colors.blue
                  ),
                  child: TextView(text: "span:8",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                ),
              ],
            ),
            View(
              styles: ViewStyles(
                  height: 40,
                  flexDirection: ViewStylesFlexDirection.row,
                  alignItems: ViewStylesAlignItems.center
              ),
              children: [
                TextView(text: "对齐方式",styles: TextViewStyles(color: Color(0xff999999)),)
              ],
            ),
            Layout(
              styles: ViewStyles(
                height: 40,
                marginBottom: 10,
                justifyContent: ViewStylesJustifyContent.center
              ),
              children: [
                LayoutItem(
                  span: 6,
                  styles: ViewStyles(
                      height: 40,
                      justifyContent: ViewStylesJustifyContent.center,
                      alignItems: ViewStylesAlignItems.center,
                      backgroundColor: Colors.blue
                  ),
                  child: TextView(text: "span:6",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                ),
                LayoutItem(
                  span: 6,
                  styles: ViewStyles(
                      height: 40,
                      justifyContent: ViewStylesJustifyContent.center,
                      alignItems: ViewStylesAlignItems.center,
                      backgroundColor: Colors.blue[300]
                  ),
                  child: TextView(text: "span:6",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                ),
                LayoutItem(
                  span: 6,
                  styles: ViewStyles(
                      height: 40,
                      justifyContent: ViewStylesJustifyContent.center,
                      alignItems: ViewStylesAlignItems.center,
                      backgroundColor: Colors.blue
                  ),
                  child: TextView(text: "span:6",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                ),
              ]
            ),
            Layout(
                styles: ViewStyles(
                    height: 40,
                    marginBottom: 10,
                    justifyContent: ViewStylesJustifyContent.flexEnd
                ),
                children: [
                  LayoutItem(
                    span: 6,
                    styles: ViewStyles(
                        height: 40,
                        justifyContent: ViewStylesJustifyContent.center,
                        alignItems: ViewStylesAlignItems.center,
                        backgroundColor: Colors.blue
                    ),
                    child: TextView(text: "span:6",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: ViewStyles(
                        height: 40,
                        justifyContent: ViewStylesJustifyContent.center,
                        alignItems: ViewStylesAlignItems.center,
                        backgroundColor: Colors.blue[300]
                    ),
                    child: TextView(text: "span:6",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: ViewStyles(
                        height: 40,
                        justifyContent: ViewStylesJustifyContent.center,
                        alignItems: ViewStylesAlignItems.center,
                        backgroundColor: Colors.blue
                    ),
                    child: TextView(text: "span:6",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                  ),
                ]
            ),
            Layout(
                styles: ViewStyles(
                    height: 40,
                    marginBottom: 10,
                    justifyContent: ViewStylesJustifyContent.spaceBetween
                ),
                children: [
                  LayoutItem(
                    span: 6,
                    styles: ViewStyles(
                        height: 40,
                        justifyContent: ViewStylesJustifyContent.center,
                        alignItems: ViewStylesAlignItems.center,
                        backgroundColor: Colors.blue
                    ),
                    child: TextView(text: "span:6",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: ViewStyles(
                        height: 40,
                        justifyContent: ViewStylesJustifyContent.center,
                        alignItems: ViewStylesAlignItems.center,
                        backgroundColor: Colors.blue[300]
                    ),
                    child: TextView(text: "span:6",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: ViewStyles(
                        height: 40,
                        justifyContent: ViewStylesJustifyContent.center,
                        alignItems: ViewStylesAlignItems.center,
                        backgroundColor: Colors.blue
                    ),
                    child: TextView(text: "span:6",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                  ),
                ]
            ),
            Layout(
                styles: ViewStyles(
                    height: 40,
                    marginBottom: 10,
                    justifyContent: ViewStylesJustifyContent.spaceAround
                ),
                children: [
                  LayoutItem(
                    span: 6,
                    styles: ViewStyles(
                        height: 40,
                        justifyContent: ViewStylesJustifyContent.center,
                        alignItems: ViewStylesAlignItems.center,
                        backgroundColor: Colors.blue
                    ),
                    child: TextView(text: "span:6",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: ViewStyles(
                        height: 40,
                        justifyContent: ViewStylesJustifyContent.center,
                        alignItems: ViewStylesAlignItems.center,
                        backgroundColor: Colors.blue[300]
                    ),
                    child: TextView(text: "span:6",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                  ),
                  LayoutItem(
                    span: 6,
                    styles: ViewStyles(
                        height: 40,
                        justifyContent: ViewStylesJustifyContent.center,
                        alignItems: ViewStylesAlignItems.center,
                        backgroundColor: Colors.blue
                    ),
                    child: TextView(text: "span:6",styles: TextViewStyles(color: Colors.white,textAlign: TextViewTextAlign.center),),
                  ),
                ]
            ),
            InkWell(
              child: Text("aa"),
              onTap: (){
                showBottomSheet<dynamic>(context: context, builder: (context){
                  return Container(
                    width: 100,
                    height: 100,
                    color: Colors.red,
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