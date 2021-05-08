# Image图片

## 代码演示

### 基础用法
```dart
DSImage(
  "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?${DateTime.now().millisecondsSinceEpoch}",
  styles: DSImageStyles(
    containerStyles: DSViewStyles(width: 100, height: 100)),
),
  
```
![img.png](img.png)

### 添加圆角
```dart
DSImage(
  "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?${DateTime.now().millisecondsSinceEpoch}",
  radius: 20,/// 添加圆角
  styles: DSImageStyles(
    containerStyles: DSViewStyles(width: 100, height: 100)),
  ),
```
![img_1.png](img_1.png)

### 显示圆形
```dart
DSImage(
  "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?${DateTime.now().millisecondsSinceEpoch}",
  radius: 20
  round: true,///显示圆形
  styles: DSImageStyles(
    containerStyles: DSViewStyles(width: 100, height: 100)),
),
```
![img_2.png](img_2.png)

### 点击事件
```dart
DSImage(
  "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?${DateTime.now().millisecondsSinceEpoch}",
  radius: 20
  round: true,///显示圆形
  styles: DSImageStyles(
    containerStyles: DSViewStyles(width: 100, height: 100)),
  onPress: () {
    print('点击事件');
  }
),
```



## API

---

### Image图片API属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| src | 链接 | String | - |
| fit | 填充样式| BoxFit | `BoxFit.fill` |
| width | 宽度 | double | - |
| height | 高度 | double | - | 
| radius | 圆角大小 | double | - |
| round | 是否显示为圆形 | bool | `false` |
| showProgress | 是否展示下载进度 | bool | `false` |
| showLoading | 是否展示加载中提示 | bool | `true` |
| showError | 是否展示加载失败提示 | bool | `true` |
| loadingIcon | 加载时提示的图标 | IconData | `DSIcons.photo` |
| errorIcon | 失败时提示的图标 | IconData | `DSIcons.photoFail` | 
| progressWidget | 下载进度组件 | Widget | - |
| loadingWidget | 加载时提示的组件 | Widget | - |
| errorWidget | 失败时提示的组件 | Widget | - |

### Image图片点击事件属性
| 参数 | 说明 | 回调参数 | 
| --- | --- | --- |
| onPress | 点击回调 | - |
| onLongPress | 长按回调 | - |

### Image图片主题属性
| 参数 | 说明 | 类型 |
| --- | --- | --- |
| theme | 自定义主题 | DSImageTheme |

### Image图片样式列表
| 参数 | 说明 | 类型 |
| --- | --- | --- |
| styles | 自定义样式 | DSImageStyles | 




