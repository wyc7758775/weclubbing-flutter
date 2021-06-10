# DatetimePicker事件选择器

## 代码演示

### 选择年月日
```dart
const DSDatetimePicker(
  type: DSDatetimePickerType.date,
  title: '选择年月日',
  showToolbar: true,
),
```

### 选择年月
```dart
const DSDatetimePicker(
  type: DSDatetimePickerType.yearMonth,
  title: '选择年月',
  showToolbar: true,
),
```

### 选择月日
```dart
const DSDatetimePicker(
  type: DSDatetimePickerType.monthDay,
  title: '选择月日',
  showToolbar: true,
),
```

### 选择时间
```dart
const DSDatetimePicker(
  type: DSDatetimePickerType.time,
  title: '选择时间',
  showToolbar: true,
),
```

### 选择完整时间
```dart
const DSDatetimePicker(
  title: '选择完整时间',
  showToolbar: true,
),
```

### 选择年月日小时
```dart
const DSDatetimePicker(
  type: DSDatetimePickerType.dateHour,
  title: '选择年月日小时',
  showToolbar: true,
),
```

## API

| 参数 | 说明 | 类型 | 默认值 | 
| --- | --- | --- | --- |
| type | 时间选择类型, 可选类型有 `date`(年月日), `time`(时分), `dateTime`(年月日时分), `dateHour`(年月日时), `yearMonth`(年月), `monthDay`(月天) | DSDatetimePickerType | `dateTime` | 
| title | 顶部栏标题 | String | - | 
| confirmText | 确认按钮文字 | String | `确认` |
| cancelText | 取消按钮文字 | String | `取消` |
| showToolbar | 是否显示顶部栏 | bool | `false` |
| toolbarPosition | 顶部栏位置, 可选值有 `top`, `bottom` | DSPickerToolbarPosition | `top` |
| loading | 是否显示加载状态 | bool | `false` |
| itemHeight | 选项高度 | double | `44.0` |
| visibleItemCount | 可见的选项个数 | int | `5` |
| defaultDate | 默认选中的日期 | DateTime | - |
| minDate | 最小选中的日期 | DateTime | - | 
| maxDate | 最大选中的日期 | DateTime | - |

### DatetimePicker样式列表
| 参数 | 说明 | 类型 |
| --- | --- | --- |
| theme | 自定义主题 | DSPickerTheme |
| styles | 自定义样式 | DSPickerStyles |

### DatetimePicker事件
| 事件名 | 说明 | 回调函数 |
| --- | --- | --- |
| onCancel | 点击取消按钮时触发 | - | 
| onConfirm | 点击完成按钮时触发 | - |
| onChange | 选项改变时触发 | - |
