# PasswordInput密码输入框

## 代码演示

### 基础用法
```dart
DSPasswordInput(),
```
![img.png](img.png)

### 无间隔
```dart
DSPasswordInput(
  gutter: 0,
),
```
![img_1.png](img_1.png)

## API

### passwordInput基本属性
| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| length | 最大长度 | int | `6` |
| gutter | 输入框格子之间的间距 | double | - |
| mask | 是否隐藏密码内容 | bool | `true` |
| onSubmitted | 完成回调[TextField.onSubmitted] | ValueChanged<String> | - |
| decoration | 装饰 | DSPasswordInputDecoration | - |
| inputFormatters | 输入格式化 [TextField.inputFormatters] | List<TextInputFormatter> | - |
| keyboardType | 键盘类型 [TextField.keyboardType] | TextInputType | `TextInputType.phone` |
| controller | 控制器 | TextEditingController | - |
| autoFocus | 自动聚焦 [TextField.autoFocus] | bool | `false` |
| focusNode | 聚焦节点 [TextField.focusNode] | FocusNode | - |
| textInputAction | 键盘动作 [TextField.textInputAction] | TextInputAction | `TextInputAction.done` |
| enabled | 是否开启 [TextField.enabled] | bool | `true` |
| textCapitalization | 文字大写 [TextField.textCapitalization] | TextCapitalization | `TextCapitalization.none` |
| autocorrect | 自动更正 [TextField.autocorrect] | bool | `false` |
| enableInteractiveSelection | 是否开启复制粘贴 [TextField.enableInteractiveSelection] | bool | `false` |
| toolbarOptions | 工具栏选项 [TextField.toolbarOptions] | ToolbarOptions | - |
| autofillHints | 自动填充提示 [TextField.autofillHints] | Iterable<String> | - |
| cursor | 光标 | DSPasswordInputCursor | - |


### passwordInput主题样式
| 参数 | 说明 | 类型 |
| --- | --- | --- |
| theme | 自定义主题 | DSPasswordInputTheme | 
| styles | 自定义样式 | DSPasswordInputStyles |

### passwordInput事件
| 事件名 | 说明 | 类型 | 回调函数 |
| --- | --- | --- | --- |
| onChanged | 变更回调 [TextField.onChanged] | ValueChanged<String> | - |
