## 文件对应界面

> 只截取部分不理理解的文件

- user_tab_page: 由于一开始设定的问题，这个界面是主入口
- user_wrap: 主要界面的容器
- user_wrap_switch_merchant_list：切换下拉弹框出来的列表
- user_shoping_tab_page: 原本购物模式下面的工作台，现已被抛弃
- user_grid_contoller: 符合gird标准的路由入口

## 如果添加跳转的路由

如果是符合griditem的是就进入user_grid_contoller 控制器中, -> 搜索对应的模块，找到对应的按钮 -> 在item的onPress 方法中添加 _navRoutersPress，在里面传路由key或者params -> 跳到_navRoutersPress 方法中进行相应的判断

## 当前模块使用到的api

1. /remote/personal/info/detail
2. /remote/merchant/info/audit
3. /remote/userCollect/page
4. /remote/userCollect/collect
5. /remote/radar/merchant/getManagementSas
....

> 没啥意思，不记录了
