import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetListExample,
)
class ListExample extends StatefulWidget {
  @override
  _ListExampleState createState() => _ListExampleState();
}

///
class _ListExampleState extends State<ListExample>
    with TickerProviderStateMixin {
  ///
  late TabController _tabController;

  ///
  int _currentIndex = 0;

  List<Widget> _tabBarViewList = [
    const ListExampleTab(type: DSListType.listView),
    const ListExampleTab(type: DSListType.gridView),
    const ListExampleTab(type: DSListType.waterfallFlowView),
    const ListExampleTab(chat: true),
  ];

  @override
  void initState() {
    _tabController = TabController(length: _tabBarViewList.length, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(titleText: 'List 列表'),
      body: TabBarView(
        controller: _tabController,
        physics: const NeverScrollableScrollPhysics(),
        children: _tabBarViewList,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.black,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            label: '列表',
            icon: Icon(Icons.view_list),
          ),
          BottomNavigationBarItem(
            label: '宫格',
            icon: Icon(Icons.grid_on),
          ),
          BottomNavigationBarItem(
            label: '瀑布流',
            icon: Icon(Icons.waterfall_chart),
          ),
          BottomNavigationBarItem(
            label: '聊天',
            icon: Icon(Icons.chat),
          ),
        ],
        onTap: _handleBottomNavigationBarTap,
      ),
    );
  }

  ///
  void _handleBottomNavigationBarTap(int index) {
    _tabController.animateTo(index);
    setState(() {
      _currentIndex = index;
    });
  }
}

///
class ListItemInfoModel {
  ///
  int? value;

  ///
  ListItemInfoModel({
    this.value,
  });

  ///
  ListItemInfoModel.fromJson(Map<String, dynamic> json) {
    value = json['value'] as int;
  }

  ///
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['value'] = value;
    return data;
  }
}

///
class ListExampleTab extends StatefulWidget {
  ///
  const ListExampleTab({
    this.type,
    this.frameRendering = false,
    this.chat = false,
  });

  ///
  final DSListType? type;

  ///
  final bool frameRendering;

  ///
  final bool chat;

  @override
  _ListExampleTabState createState() => _ListExampleTabState();
}

///
class _ListExampleTabState extends State<ListExampleTab>
    with AutomaticKeepAliveClientMixin {
  String get cacheKey {
    late String _cacheKey;
    if (widget.type != null) {
      switch (widget.type!) {
        case DSListType.listView:
          _cacheKey = 'designWidgetListExample${DSListType.listView}';
          break;
        case DSListType.gridView:
          _cacheKey = 'designWidgetListExample${DSListType.gridView}';
          break;
        case DSListType.waterfallFlowView:
          _cacheKey = 'designWidgetListExample${DSListType.waterfallFlowView}';
          break;
      }
    }
    if (widget.chat) {
      _cacheKey = 'designWidgetListExample_chat';
    }
    return _cacheKey;
  }

  ///
  int get pageCount => 5;

  ///
  int get limit {
    late int _limit;
    if (widget.type != null) {
      switch (widget.type!) {
        case DSListType.listView:
          _limit = 20;
          break;
        case DSListType.gridView:
          _limit = 50;
          break;
        case DSListType.waterfallFlowView:
          _limit = 50;
          break;
      }
    }
    if (widget.chat) {
      _limit = 25;
    }
    return _limit;
  }

  ///
  Future<DSListRequestNetworkResult<ListItemInfoModel>> _getData(
      int page) async {
    final List<ListItemInfoModel> data = [];
    List.generate(
      limit,
      (index) => data.add(
        ListItemInfoModel(value: index + (page - 1) * limit),
      ),
    );
    await Future<void>.delayed(const Duration(seconds: 1));
    return DSListRequestNetworkResult<ListItemInfoModel>(
      // success: false,
      noMore: page >= pageCount,
      data: data,
    );
  }

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didUpdateWidget(ListExampleTab oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    late Widget _listWidget;
    if (widget.type != null) {
      switch (widget.type!) {
        case DSListType.listView:
          _listWidget = DSList<ListItemInfoModel>.list(
            firstRefresh: true,
            frameRenderingPlaceholderBuilder: _placeholderBuilder,
            cacheKey: cacheKey,
            dataFromJson: (json) => ListItemInfoModel.fromJson(json),
            dataToJson: (model) => model.toJson(),
            requestNetworkData: _getData,
            itemBuilder: _itemBuilder,
          );
          break;
        case DSListType.gridView:
          _listWidget = DSList<ListItemInfoModel>.grid(
            firstRefresh: true,
            frameRenderingPlaceholderBuilder: _placeholderBuilder,
            cacheKey: cacheKey,
            dataFromJson: (json) => ListItemInfoModel.fromJson(json),
            dataToJson: (model) => model.toJson(),
            requestNetworkData: _getData,
            itemBuilder: _itemBuilder,
            gridCrossAxisCount: 2,
          );
          break;
        case DSListType.waterfallFlowView:
          _listWidget = DSList<ListItemInfoModel>.waterfallFlow(
            firstRefresh: true,
            frameRenderingPlaceholderBuilder: _placeholderBuilder,
            cacheKey: cacheKey,
            dataFromJson: (json) => ListItemInfoModel.fromJson(json),
            dataToJson: (model) => model.toJson(),
            requestNetworkData: _getData,
            itemBuilder: _itemBuilder,
            waterfallFlowCrossAxisCount: 2,
            waterfallFlowMainAxisSpacing: 20,
          );
          break;
      }
    }
    if (widget.chat) {
      _listWidget = DSList<ListItemInfoModel>.list(
        firstRefresh: true,
        frameRenderingPlaceholderBuilder: _placeholderBuilder,
        cacheKey: cacheKey,
        dataFromJson: (json) => ListItemInfoModel.fromJson(json),
        dataToJson: (model) => model.toJson(),
        requestNetworkData: _getData,
        itemBuilder: _itemBuilder,
        reverse: true,
      );
    }
    return _listWidget;
  }

  double getWaterFallFlowHeightAtIndex(int index) => index % 2 == 0 ? 100 : 150;

  Widget _itemBuilder(ListItemInfoModel? item, int index) {
    late Widget _listItemWidget;
    if (widget.type != null) {
      switch (widget.type!) {
        case DSListType.listView:
          _listItemWidget = _listItemBuilder(item, index);
          break;
        case DSListType.gridView:
          _listItemWidget = _gridItemBuilder(item, index);
          break;
        case DSListType.waterfallFlowView:
          _listItemWidget = _waterfallFlowItemBuilder(item, index);
          break;
      }
    }
    if (widget.chat) {
      _listItemWidget = _listItemBuilder(item, index);
    }
    return _listItemWidget;
  }

  Widget _listItemBuilder(ListItemInfoModel? item, int index) {
    return Row(
      children: [
        DSImage.network(
          "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?$index}",
          width: 100,
          height: 100,
        ),
        DSImage.network(
          "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?0$index}",
          width: 100,
          height: 100,
        ),
        DSText(
          data: 'index: ${index}, value: ${item?.value.toString() ?? '#'}',
        ),
      ],
    );
  }

  Widget _gridItemBuilder(ListItemInfoModel? item, int index) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            DSImage.network(
              "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?0$index}",
              width: 100,
              height: 100,
            ),
            DSText(
              data: 'index: ${index}, value: ${item?.value.toString() ?? '#'}',
            ),
          ],
        ),
      ],
    );
  }

  Widget _waterfallFlowItemBuilder(ListItemInfoModel? item, int index) {
    return Row(
      children: [
        DSImage.network(
          "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?$index}",
          width: 100,
          height: getWaterFallFlowHeightAtIndex(index),
        ),
      ],
    );
  }

  Widget _placeholderBuilder(ListItemInfoModel? item, int index) {
    late Widget _listItemWidget;
    if (widget.type != null) {
      switch (widget.type!) {
        case DSListType.listView:
          _listItemWidget = _listPlaceholderBuilder(item, index);
          break;
        case DSListType.gridView:
          _listItemWidget = _gridPlaceholderBuilder(item, index);
          break;
        case DSListType.waterfallFlowView:
          _listItemWidget = _waterfallFlowPlaceholderBuilder(item, index);
          break;
      }
    }
    if (widget.chat) {
      _listItemWidget = _listPlaceholderBuilder(item, index);
    }
    return _listItemWidget;
  }

  Widget _listPlaceholderBuilder(ListItemInfoModel? item, int index) {
    if (item != null && index != item.value) {
      print(
          'data error: ' + 'index: ${index}, value: ${item.value.toString()}');
    }
    return Row(
      children: [
        Container(
          width: 100,
          height: 100,
          color: Colors.grey[100],
        ),
        Container(
          width: 100,
          height: 100,
          color: Colors.grey[100],
        ),
        DSText(
          data: 'index: ${index}, value: ${item?.value.toString() ?? '#'}',
        ),
      ],
    );
  }

  Widget _gridPlaceholderBuilder(ListItemInfoModel? item, int index) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 100,
              height: 100,
              color: Colors.grey[100],
            ),
            DSText(
              data: 'index: ${index}, value: ${item?.value.toString() ?? '#'}',
            ),
          ],
        ),
      ],
    );
  }

  Widget _waterfallFlowPlaceholderBuilder(ListItemInfoModel? item, int index) {
    return Row(
      children: [
        Container(
          width: 100,
          height: getWaterFallFlowHeightAtIndex(index),
          color: Colors.grey[100],
        ),
      ],
    );
  }
}
