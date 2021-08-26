part of 'aliyun_oss_uploader.dart';

/// item 状态中间变量
final _itemTemp =
    Provider<AliyunOssUploadItemModel>((ref) => throw UnimplementedError());

///
class AliyunOssUploadItemModelItem extends HookConsumerWidget {
  ///
  const AliyunOssUploadItemModelItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final parent = AliyunOssUploaderScope.of(context).parent;
    final item = ref.watch(_itemTemp);

    return Container();
  }
}
