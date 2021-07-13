import 'package:flutter/material.dart';

/// 我的名片-直播item
class LiveItemPage extends StatefulWidget {
  /// 构造函数
  const LiveItemPage({Key? key}) : super(key: key);

  @override
  _LiveItemPageState createState() => _LiveItemPageState();
}

class _LiveItemPageState extends State<LiveItemPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      height: 92,
      padding: const EdgeInsets.symmetric(
        horizontal: 5,
      ),
      // color: Colors.red,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.all(
                  Radius.circular(40),
                ),
                child: Image.network(
                  "http://pic1.win4000.com/pic/c/cf/cdc983699c.jpg",
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
              ),
              // Container(
              //   height: 40,
              //   width: 40,
              //   padding: EdgeInsets.all(10),
              //   margin: EdgeInsets.all(10),
              //   decoration: BoxDecoration(
              //     image: DecorationImage(
              //       image: NetworkImage(
              //           'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg'),
              //       fit: BoxFit.cover,
              //     ),
              //     border: Border.all(
              //       color: Color(0xFFF75171),
              //       width: 2,
              //     ),
              //     shape: BoxShape.circle,
              //   ),
              // ),

              Container(
                width: 30,
                height: 14,
                margin: const EdgeInsets.only(
                  top: 33,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Color(0xFFF75171),
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: const Text(
                  "直播",
                  style: TextStyle(
                    fontSize: 7,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          // SizedBox(
          //   height: 7,
          // ),
          const Text(
            '最多最多最多最多最多最多最多最多最多最多最多最多',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }
}
