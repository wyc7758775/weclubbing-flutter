# Icon图标

## 代码演示

```dart
DSIcon(
  icon: DSIcons.live,
  color: Colors.blue,
  size: 48,
  onPress: () {},
  onLongPress: () {},
)
```

### 使用事件

```dart
DSIcon(
  icon: DSIcons.live,
  color: Colors.blue,
  size: 48,
  onPress: () {
    print('点击事件');
  },
  onLongPress: () {
    print('长按事件');
},
)
```

## Api

---

### Icon属性列表

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| icon | icon数据源 | IconData | - |
| dot | TODO 是否显示图标右上角小红点 | bool | `false` |
| badge | TODO 图标右上角徽标的内容 | String | - |
| color | 图标颜色 | Color | - |
| size | 图标大小 | double | `16` |
| semanticLabel | 无障碍 | String | - | 
| textDirection | 方向 | TextDirection | - |

### Icon事件列表
| 事件名 | 说明 | 回调函数 |
| --- | --- | --- |
| onPress | 点击回调 | - |
| onLongPress | 长按回调 | - |

### Icon样式列表
| 参数 | 说明 | 类型 |
| --- | --- | --- |
| styles | 自定义样式 | DSViewStyles |
