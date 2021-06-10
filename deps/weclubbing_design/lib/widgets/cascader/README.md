# cascaded级联

## 代码演示

### 基础用法

```dart
DSCascaded.show(
  title: "请选择",
  placeholder: "请选择地区",
  options: [
    DSCascadedOption(name: "选项1", placeholder: "提示1", items: [
      DSCascadedOption(name: "选项1-1", placeholder: "提示1-1", items: [
        DSCascadedOption(
          name: "选项1-1-1",
          placeholder: "提示1-1-1",
        ),
        DSCascadedOption(
          name: "选项1-1-2",
          placeholder: "提示1-1-2",
        ),
        DSCascadedOption(
          name: "选项1-1-3",
          placeholder: "提示1-1-3",
        ),
        DSCascadedOption(
          name: "选项1-1-4",
          placeholder: "提示1-1-4",
        ),
      ]),
      DSCascadedOption(
        name: "选项1-2",
        placeholder: "提示1-2",
      ),
      DSCascadedOption(
        name: "选项1-3",
        placeholder: "提示1-3",
      ),
      DSCascadedOption(
        name: "选项1-4",
        placeholder: "提示1-4",
      ),
    ]),
    DSCascadedOption(
      name: "选项2",
      placeholder: "提示2",
    ),
    DSCascadedOption(
      name: "选项3",
      placeholder: "提示3",
    ),
  ],
);
```

### 自定义颜色
```dart
DSCascaded.show(
  title: "请选择",
  placeholder: "请选择地区",
  isAsync: true,
  change: ({List<int>? values, Function(List<DSCascadedOption>)? optionGetter}){
    if(optionGetter != null){
      getNewData(optionGetter);
    }
  },
  options: [
    DSCascadedOption(
      name: "选项1",
      placeholder: "提示1",
    ),
    DSCascadedOption(
      name: "选项2",
      placeholder: "提示2",
    ),
    DSCascadedOption(
      name: "选项3",
      placeholder: "提示3",
    ),
  ],
);
```

### 异步加载选项
```dart
DSCascaded.show(
  values: values,
  title: "请选择",
  placeholder: "请选择地区",
  options: [
    DSCascadedOption(name: "选项1", placeholder: "提示1", items: [
      DSCascadedOption(name: "选项1-1", placeholder: "提示1-1", items: [
        DSCascadedOption(
          name: "选项1-1-1",
          placeholder: "提示1-1-1",
        ),
        DSCascadedOption(
          name: "选项1-1-2",
          placeholder: "提示1-1-2",
        ),
        DSCascadedOption(
          name: "选项1-1-3",
          placeholder: "提示1-1-3",
        ),
        DSCascadedOption(
          name: "选项1-1-4",
          placeholder: "提示1-1-4",
        ),
      ]),
      DSCascadedOption(
        name: "选项1-2",
        placeholder: "提示1-2",
      ),
      DSCascadedOption(
        name: "选项1-3",
        placeholder: "提示1-3",
      ),
      DSCascadedOption(
        name: "选项1-4",
        placeholder: "提示1-4",
      ),
    ]),
    DSCascadedOption(
      name: "选项2",
      placeholder: "提示2",
    ),
    DSCascadedOption(
      name: "选项3",
      placeholder: "提示3",
    ),
  ],
);
```

### 自定义字段名

```dart
DSCascaded.show(
  title: "请选择",
  placeholder: "请选择地区",
  options: [
    DSCascadedOption(name: "选项1", placeholder: "提示1", items: [
      DSCascadedOption(name: "选项1-1", placeholder: "提示1-1", items: [
        DSCascadedOption(
          name: "选项1-1-1",
          placeholder: "提示1-1-1",
        ),
        DSCascadedOption(
          name: "选项1-1-2",
          placeholder: "提示1-1-2",
        ),
        DSCascadedOption(
          name: "选项1-1-3",
          placeholder: "提示1-1-3",
        ),
        DSCascadedOption(
          name: "选项1-1-4",
          placeholder: "提示1-1-4",
        ),
      ]),
      DSCascadedOption(
        name: "选项1-2",
        placeholder: "提示1-2",
      ),
      DSCascadedOption(
        name: "选项1-3",
        placeholder: "提示1-3",
      ),
      DSCascadedOption(
        name: "选项1-4",
        placeholder: "提示1-4",
      ),
    ]),
    DSCascadedOption(
      name: "选项2",
      placeholder: "提示2",
    ),
    DSCascadedOption(
      name: "选项3",
      placeholder: "提示3",
    ),
  ],
);
```

## API

### cascader内置方法show的属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| title | 标题 | String | - |
| values | 已选值 | List<int> | - | 
| placeholder | 第一个提示语 | String | - |
| options | 所有选项 | List<DSCascadedOption> | - |
| closeable | 是否显示关闭按钮 | bool | - |
| isAsync | 是否异步调用数据 | bool | `` |
| change | 值改变,若是异步，optionGetter回传新的 List<DSCascadedOption | Function({List<int> values, Function(List<DSCascadedOption>) optionGetter}) | - |
| finish | 完成回调 | Function({List<int> values, List<DSCascadedOption> options}) | - |

### cascader内置方法show的属性样式列表

| 参数 | 说明 | 类型 |
| --- | --- | --- |
| styles | 自定义样式 | DSCascadedStyles |


### cascader内置方法
| 方法名 | 说明 | 
| --- | --- |
| show | 基础用法 | 

### 级联选项类型

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- | 
| name | 标题 | String | - |
| code | 值 | String | - |
| placeholder | 提示文案 | String | - | 
| select | 选中项索引 | int | - |
| items | 子项 | List<DSCascadedOption> | - |