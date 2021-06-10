# toast轻提示

## 代码演示

### 文字提示
```dart
DSButton(
  text: "文字提示",
  onPress: () {
    DSToast.showmessage("这是Toast!");
  },
)
```


### 加载提示
```dart
DSButton(
  text: "加载提示",
  onPress: () {
    DSToast.showLoading();
  },
)

DSButton(
  text: "加载提示",
  onPress: () {
    DSToast.showLoading(message: '请稍后...');
  },
)
```

### 成功提示
```dart
DSButton(
  text: "成功提示",
  onPress: () {
    DSToast.showSuccess(
      message: "成功文案",
      through: false,
      styles: DSToastStyles(
        labelStyles: DSTextViewStyles(
          fontSize: 20, color: Colors.yellow)))
  },
)
```

### 失败提示
```dart
DSButton(
  text: "失败提示",
  onPress: () {
    DSToast.showFail(message: "不行捏");;
  },
)
```

### 自定义图标
```dart
DSButton(
  text: "默认按钮",
  onPress: () {
    DSToast.showIcon(DSIcons.discount);
  },
)
```

### 自定义图片
```dart
DSButton(
  text: "默认按钮",
  onPress: () {
    DSToast.showImage(
      Image.network(
        "https://ss0.bdstatic.com/70cFvHSh_Q1YnxGkpoWK1HF6hhy/it/u=1992429427,333250571&fm=26&gp=0.jpg",
      ),
      message: "哈哈",
      duration: DSToastTime.long);
  },
)
```
### 自定义加载图标
```dart
DSButton(
  text: "默认按钮",
  onPress: () {
    DSToast.showWidget(
      Theme(
        data: ThemeData(
          cupertinoOverrideTheme: CupertinoThemeData(
            brightness: Brightness.dark,
          ),
        ),
        child: CupertinoActivityIndicator(
          radius: 30,
        ),
      ),
      message: "加载中...");
  },
)
```

### 顶部展示
```dart
DSButton(
  text: "默认按钮",
  onPress: () {
    DSToast.showmessage("顶部", gravity: DSToastAlign.top);
  },
)
```

### 底部展示
```dart
DSButton(
  text: "默认按钮",
  onPress: () {
    DSToast.showmessage("底部", gravity: DSToastAlign.bottom);
  },
)
```

## API

### toast属性列表

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| message | 提示信息 | String | - |
| duration | 提示的时间间隔, 可选的类型有 `short`(短), `long`(长) | DSToastTime | - | 
| gravity | toast对齐方式,可选类型有 `top`(上),`center`(中),`bottom`(下) | DSToastAlign | - | 
| widget | 自定义组件 | Widget | - | 
| icon | 自定义图标 | IconData | - | 
| showLoading | 是否有加载提示 | bool | - |
| through | 穿透(弹出遮罩层之后是否可继续操作相关内容) | bool | - |
| cancel | 是否可以取消(弹出遮罩关闭提示) | bool | - |

### toast样式列表
| 参数 | 说明 | 类型 |
| --- | --- | --- |
| styles | 自定义样式 | DSToastStyles |

### toast内置方法

| 方法名 | 说明 | 
| --- | --- | 
| showmessage | 文字提示 |  
| showLoading | 加载提示 |
| showSuccess | 成功提示 | 
| showFail | 失败提示 | 
| showImage | 自定义图片 |
| showIcon | 自定义图标 | 
| showWidget | 自定义组件 |
