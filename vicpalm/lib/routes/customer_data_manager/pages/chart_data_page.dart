import 'package:flutter/widgets.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:flutter/material.dart';
class ChartDataPage extends StatelessWidget {
  ChartDataPage({Key? key,required this.buttonTitle}) : super(key: key);

  final List<String> buttonTitle;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 10),
      child: Column(
        children: [
          Wrap(
            children: layoutItem(context, buttonTitle),
          ),
          Container(

            color: Colors.lightGreen,


          )
        ],
      ),
    );


  }

List<Widget> layoutItem(BuildContext context,List<String> buttonTitle1){
    List<Widget> l = [];
    for (int i = 0; i < buttonTitle1.length; i++){
      var c = GestureDetector(
        child: Container(
          color: Colors.white,
          height: 50,
          width: (MediaQuery.of(context).size.width-24)/2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(

                alignment: Alignment.center,
                height: 15,
                child: DSText(
                    data: buttonTitle1[i],
                    maxLines: 1,
                    style: TextStyle(color: Color(0xff2E6DFF), fontSize: 12),
                    textAlign: TextAlign.left),
              ),
              SizedBox(height: 7,),
              Container(width: 30,height: 3,decoration: BoxDecoration(
                  color: Color(0xff2E6DFF), // 底色
                  borderRadius: BorderRadius.circular(1.5), // 圆角也可控件一边圆角大小
              ))
            ],
          ),
        ),
      );
      l.add(c);
    }
    return l;
}


}
