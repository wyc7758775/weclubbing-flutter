# Picker选择器

## 代码演示

###基础用法
```dart
DSPicker(
  level: 2,
  data: [
    [
      DSPickerDataItem(name: "0", value: "0"),
      DSPickerDataItem(name: "1", value: "1"),
      DSPickerDataItem(name: "2", value: "2"),
      DSPickerDataItem(name: "3", value: "3"),
    ],
    [
      DSPickerDataItem(name: "0", value: "0"),
      DSPickerDataItem(name: "1", value: "1"),
      DSPickerDataItem(name: "2", value: "2"),
      DSPickerDataItem(name: "3", value: "3"),
    ],
  ],
  title: "标题",
  // loading: true,
  showToolbar: true,
  defaultIndexes: const [1, 1],
),
```

![img.png](img.png)

### 级联用法
```dart
DSPickerCascade(
level: 3,
data: [
  DSPickerCascadeDataItem(
    name: "a",
    value: "a",
    children: [
      DSPickerCascadeDataItem(
        name: "aa",
        value: "aa",
        children: [
          DSPickerCascadeDataItem(name: "aaa", value: "aaa"),
          DSPickerCascadeDataItem(name: "aab", value: "aab"),
          DSPickerCascadeDataItem(name: "aac", value: "aac"),
        ],
      ),
      DSPickerCascadeDataItem(
        name: "ab",
        value: "ab",
        children: [
          DSPickerCascadeDataItem(name: "aba", value: "aba"),
          DSPickerCascadeDataItem(name: "abb", value: "abb"),
          DSPickerCascadeDataItem(name: "abc", value: "abc"),
        ],
      ),
      DSPickerCascadeDataItem(
        name: "ac",
        value: "ac",
        children: [
          DSPickerCascadeDataItem(name: "aca", value: "aca"),
          DSPickerCascadeDataItem(name: "acb", value: "acb"),
          DSPickerCascadeDataItem(name: "acc", value: "acc"),
        ],
      ),
    ],
  ),
  DSPickerCascadeDataItem(
    name: "b",
    value: "b",
    children: [
      DSPickerCascadeDataItem(
        name: "ba",
        value: "ba",
        children: [
          DSPickerCascadeDataItem(name: "baa", value: "10"),
          DSPickerCascadeDataItem(name: "bab", value: "bab"),
          DSPickerCascadeDataItem(name: "bac", value: "bac"),
        ],
      ),
      DSPickerCascadeDataItem(
        name: "bb",
        value: "bb",
        children: [
          DSPickerCascadeDataItem(name: "bba", value: "bba"),
          DSPickerCascadeDataItem(name: "bbb", value: "bbb"),
          DSPickerCascadeDataItem(name: "bbc", value: "bbc"),
        ],
      ),
      DSPickerCascadeDataItem(
        name: "bc",
        value: "bc",
        children: [
          DSPickerCascadeDataItem(name: "bca", value: "bca"),
          DSPickerCascadeDataItem(name: "bcb", value: "bcb"),
          DSPickerCascadeDataItem(name: "bcc", value: "bcc"),
        ],
      ),
    ],
  ),
  DSPickerCascadeDataItem(
    name: "c",
    value: "c",
    children: [
      DSPickerCascadeDataItem(
        name: "ca",
        value: "ca",
        children: [
          DSPickerCascadeDataItem(name: "cac", value: "cac"),
          DSPickerCascadeDataItem(name: "cab", value: "cab"),
          DSPickerCascadeDataItem(name: "cac", value: "cac"),
        ],
      ),
      DSPickerCascadeDataItem(
        name: "cb",
        value: "cb",
        children: [
          DSPickerCascadeDataItem(name: "cba", value: "cba"),
          DSPickerCascadeDataItem(name: "cbb", value: "cbb"),
          DSPickerCascadeDataItem(name: "cbc", value: "cbc"),
        ],
      ),
      DSPickerCascadeDataItem(
        name: "cc",
        value: "cc",
        children: [
          DSPickerCascadeDataItem(name: "cca", value: "cca"),
          DSPickerCascadeDataItem(name: "ccb", value: "ccb"),
          DSPickerCascadeDataItem(name: "ccc", value: "ccc"),
        ],
      ),
    ],
  ),
],
title: "标题",
showToolbar: true,
defaultIndexes: const [1, 1, 1],
),
```
![img_1.png](img_1.png)

## API

### Picker基础属性
| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| data | 对象数组,配置每一项显示的数据(多列) | List<List<DSPickerDataItem>> | - |
| level | 列数 | int | `1` |
| title | 顶部栏标题 | String | - |
| confirmText | 默认按钮文字 | String | `确认` |
| cancelText | 取消按钮文字 | String | `取消` |
| showToolbar | 是否显示顶部栏 | bool | `false` | 
| toolbarPosition | 顶部栏位置，可选值为bottom | DSPickerToolbarPosition | `DSPickerToolbarPosition.top` |
| loading | 是否显示加载状态 | bool | `false` | 
| itemHeight | 选项高度 | double | `44.0` | 
| visibleItemCount | 可见的选项个数 | int | `5` | 
| defaultIndexes | 默认选中的数组下标 | List<int> | - |


###Picker事件
| 事件名 | 说明 | 类型 | 回调函数 |
| --- | --- | --- | --- |
| onCancel | 点击取消按钮时触发 | DSPickerCallback | - |
| onItemChange | 选项改变时触发 | DSPickerCallback | - |
| onChange | 选项改变时触发 | DSPickerCallback | - |


### Picker样式列表
| 参数 | 说明 | 类型 |
| --- | --- | --- |
| theme | 自定义主题 | - |
| styles | 自定义样式 | - |

___

### DSPickerCascade基本属性
| 参数 | 说明 | 类型 | 默认值 | 
| --- | --- | --- | --- |
| data | 对象数组，配置每一列显示的数据(多列) | List<DSPickerCascadeDataItem> | - | 
| level | 列数 | int | `1` |
| title | 顶部按钮文字 | String | - |
| confirmText | 确认按钮文字 | String | `确认` | 
| cancelText | 取消按钮文字 | String | `取消` |
| showToolbar | 是否显示顶部栏 | bool | `false` | 
| toolbarPosition | 顶部栏位置，可选值为bottom | DSPickerToolbarPosition | `DSPickerToolbarPosition.top` |
| loading | 是否显示加载状态 | bool | `false` |
| itemHeight | 选项高度 | double | `44.0` |
| visibleItemCount | 可见的选项个数 | int | `5` | 
| defaultIndexes | 默认选中的数组下标 | List<int> | - |


### DSPickerCascade事件
| 事件名 | 说明 | 类型 | 回调函数 |
| --- | --- | --- | --- |
| onCancel | 点击取消按钮时触发 | DSPickerCallback | - |
| onConfirm | 点击完成按钮时触发 | DSPickerCallback | - | 
| onChange | 选项改变时触发 | DSPickerCallback | - |

### DSPickerCascade样式列表
| 参数 | 说明 | 类型 | 
| --- | --- |--- |
| theme | 自定义主题 | DSPickerTheme | 
| styles | 自定义样式 | DSPickerStyles | 
