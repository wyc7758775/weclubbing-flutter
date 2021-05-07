### Field输入框

## 代码演示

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
