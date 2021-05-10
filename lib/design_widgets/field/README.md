### Field输入框

## 代码演示

### 基础用法
```dart
DSField(
  label: "文本",
  placeholder: "请输入文本",
),
```
![img.png](img.png)

### 自定义类型
>文本
```dart
DSField(
  label: "文本",
  placeholder: "请输入文本",
  border: true,
),
```

> 手机号码
```dart
DSField(
  label: "手机号",
  placeholder: "请输入手机号",
  border: true,
  type: DSFieldType.tel,
),
```

> 整数
```dart
DSField(
  label: "整数",
  placeholder: "请输入整数",
  border: true,
  type: DSFieldType.digit,
),
```

> 数字
```dart
DSField(
  label: "数字",
  placeholder: "请输入数字(支持小数)",
  border: true,
  type: DSFieldType.number,
),
```

> 密码
```dart
DSField(
  label: "密码",
  placeholder: "请输入密码",
  type: DSFieldType.password,
),
```
![img_1.png](img_1.png)

### 禁用输入框
```dart
DSField(
  label: "文本",
  value: "输入框只读",
  border: true,
  readOnly: true,
),
DSField(
  label: "文本",
  value: "输入框已禁用",
  disable: false,
),
```
![img_2.png](img_2.png)

### 显示图标

### 错误提示
```dart
DSField(
  required: true,
  label: "用户名",
  placeholder: "请输入用户名",
  value: "1111111",
  border: true,
  error: true,
  styles: DSFieldStyles(
      inputStyles: DSTextViewStyles(
    color: Colors.red,
  )),
),
DSField(
  required: true,
  label: "手机号",
  placeholder: "请输入手机号",
  error: true,
  errorMessage: "手机号格式错误",
),
```
![img_3.png](img_3.png)

### 插入按钮
```dart
DSField(
  required: true,
  label: "短信验证码",
  placeholder: "请输入短信验证码",
  clickRightIcon: () {
    DSToast.showmessage("已发送");
  },
  rightIcon: DSView(
    styles: DSViewStyles(
      padding: 5,
      backgroundColor: Colors.green,
    ),
    children: [
      DSTextView(
        text: "发送验证码",
        styles: DSTextViewStyles(
          color: Colors.white,
        ),
      )
    ],
  ),
),
```
![img_4.png](img_4.png)

### 格式化输入内容
```dart
DSField(
  label: "文本",
  placeholder: "在输入时执行格式化",
  border: true,
  input: (text) {},
),
DSField(
  label: "文本",
  placeholder: "在失焦时执行格式化",
  blur: () {},
),
```
![img_5.png](img_5.png)

### 高度自适应
```dart
DSField(
  label: "留言",
  placeholder: "请输入留言",
  input: (text) {},
),
```
![img_6.png](img_6.png)

### 显示字数统计
```dart
DSField(
  required: true,
  label: "留言",
  placeholder: "请输入留言",
  maxLength: 100,
),
```
![img_7.png](img_7.png)

### 输入框内容右对齐
```dart
DSField(
  label: "文本",
  placeholder: "输入框内容右对齐",
  inputAlign: TextAlign.right,
),
```
![img_8.png](img_8.png)

## API

### field基本属性

| 参数 | 说明 | 类型 | 默认值 | 
| --- | --- | --- | --- |
| placeholder | 占位提示文字 | String | `""` |
| disable | 是否禁用 | bool | `true` |
| readOnly | 是否可读 | bool | `false` |
| clearAble | 是否启用清除图标,点击清理图标后会清空输入框 | bool | `false` |
| showWordLimit | 是否显示字数统计,需要设置maxlength属性 | bool | `false` |
| error | 是否将输入内容标红 | bool | `false` |
| errorMessage | 底部错误提示文案,为空时不展示 | String | - |
| label | 左侧文本 | String | - |
| labelWidth | 左文本宽 | double | - |
| value | 当前值 | String | - | 
| maxLength | 输入最大字符串 | int | - |
| colon | 是否文字后显示冒号 | bool | `false` |
| required | 是否显示表单必填星号 | bool | `false` |
| border | 展示下边框 | bool | `false` |
| rightIconData | 右侧图标 | IconData | - |
| rightIcon | 右侧组件 | Widget | - |
| leftIconData | 左图标 | IconData | - |
| leftIcon | 左侧组件 | Widget | - | 
| type | 输入框类型, 可选类型有 `text`(文本), `tel`(电话), `digit`(整数), `number`(数字), `password`(密码), `textArea`(文本域) | DSFieldType | `text` |
| autoSize | 是否自适应内容高度,只对type = textArea有效 | bool | `false` |
| inputAlign | 输入框对齐方式, 可选 `left`,`center`,`right` | TextAlign | `left` |

### field样式列表
| 参数 | 说明 | 类型 |
| --- | --- | --- |
| styles | 样式 | DSFieldStyles |

### field事件
| 事件名 | 说明 | 类型 |  回调函数 |
| --- | --- | --- | --- |
| clickRightIcon | 点击右侧图标时触发 | Function | - | 
| clickLeftIcon | 点击左侧图标时触发 | Function | - |
| clickInput | 点击输入区时触发 | Function | - |
| click | 点击Field时触发 | Function | - |
| clear | 点击清楚按钮时触发 | Function | - | 
| input | 输入框内容变化是触发 | Function(String value) | - |
| focus | 输入框获取焦点时触发 | Function | - |
| blur | 输入框失去焦点时触发 | Function | - |
