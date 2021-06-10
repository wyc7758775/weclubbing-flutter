part of 'widget.dart';

/// 加载提示的Widget
class DSOverlayLoadingWidget extends StatelessWidget {
  ///
  const DSOverlayLoadingWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      decoration: const BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.all(
          Radius.circular(8),
        ),
      ),
      // child: const DSLoading(
      //   size: 36,
      //   color: Colors.white,
      // ),
    );
  }
}
