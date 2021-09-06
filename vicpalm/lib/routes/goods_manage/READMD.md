## 结构

- goods_manage_list : 商品列表
- goods_manage_list_item: 商品列表的item，包含了自卖、代理甚至货源的item，三者有相似不全等的关系
- goods_manage: 界面的容器
- goods_play_type_select: 新建自卖或者一键发布代理商品的玩法选择界面
- goods_info: 商品item中中间部分商品的信息，包含商品的预览图、价格、玩法tag、商品类型tag；因为判断也不少，且可以复用到订单，故提取出来
- goods_form: 商品新增、编辑的表单界面;包含自卖商品，代理商品以及货源
- goods_options: 商品管理中item下面的主要功能按钮;暂时没有顾及到货源的item，所以命名有一点问题

## 控制器

- goods_form_controller: 表单的控制器
- goods_manage_controler: 列表的控制器
- goods_manage_item_controller: 商品item
- goods_manage_play_typeSelect_contoler: 商品玩法的控制器

## 业务逻辑

自定义sku流程：

1. 第一次进入的话，没有选择sku规格会弹出规格窗口
2. 返回上一页保存刚刚添加的，只有在生成该商品，或者从form页面返回才对保存到本地的sku清空
3. 两种规格都是多对多的关系

## todo-list

-[] 商品分类切换的逻辑
-[] 代理商品的价格区间判断
-[] 货源item的样式配置
-[] 商品发布 - sku编辑
-[] 商品发布 - 图片和视频的上传
-[] 商品发布添加即使记录当前用户输入的内容的逻辑，往后退的时候，弹出提示是否确定退后，当前编辑并当前内容进行保存
