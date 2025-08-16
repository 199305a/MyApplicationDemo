# 四个Tab界面应用

这是一个基于HarmonyOS的应用，包含四个主要的功能模块，通过底部Tab导航进行切换。

## 功能模块

### 1. 首页 (Home)
- **位置**: `entry/src/main/ets/view/HomeTabPage.ets`
- **功能**: 
  - 顶部显示"首页"标题
  - 搜索框用于搜索内容
  - 内容列表展示各种信息卡片
  - 支持字体大小和样式调整

### 2. 发现 (Discover)
- **位置**: `entry/src/main/ets/view/DiscoverTabPage.ets`
- **功能**:
  - 顶部显示"发现"标题
  - 分类标签：推荐、热门、最新、关注
  - 推荐内容卡片，包含用户头像、内容、互动按钮
  - 支持点赞、评论、分享功能

### 3. 消息 (Message)
- **位置**: `entry/src/main/ets/view/MessageTabPage.ets`
- **功能**:
  - 顶部显示"消息"标题
  - 搜索框用于搜索聊天
  - 消息列表，显示聊天对象和最后消息
  - 未读消息数量提示
  - 支持点击进入聊天详情

### 4. 我的 (Profile)
- **位置**: `entry/src/main/ets/view/ProfileTabPage.ets`
- **功能**:
  - 顶部显示"我的"标题
  - 用户信息卡片，包含头像、昵称、ID
  - 用户统计数据：关注、粉丝、获赞
  - 编辑资料按钮
  - 功能菜单：设置、个人资料、帮助与反馈、关于我们

## 技术特性

### 响应式设计
- 支持字体大小动态调整
- 支持字体样式切换
- 适配不同屏幕尺寸

### 国际化支持
- 所有文本都使用字符串资源
- 支持多语言切换

### 用户体验
- 流畅的Tab切换动画
- 统一的视觉设计风格
- 直观的图标和文字标识

## 文件结构

```
entry/src/main/ets/
├── pages/
│   └── Index.ets              # 主页面，包含Tab导航
├── view/
│   ├── HomeTabPage.ets        # 首页组件
│   ├── DiscoverTabPage.ets    # 发现页面组件
│   ├── MessageTabPage.ets     # 消息页面组件
│   └── ProfileTabPage.ets     # 我的页面组件
└── common/
    ├── CommonConstants.ets    # 常量定义
    ├── CommonData.ets         # 数据模型
    └── CommonUtils.ets        # 工具函数
```

## 使用方法

1. 在DevEco Studio中打开项目
2. 构建并运行应用
3. 通过底部Tab栏切换不同的功能模块
4. 每个模块都支持相应的交互操作

## 自定义配置

### 修改Tab图标
在 `Index.ets` 中的 `tabBuilder` 方法中修改图标资源：
```typescript
.tabBar(this.tabBuilder($r('app.media.your_icon'), $r('app.string.your_title'), index))
```

### 添加新的Tab页面
1. 创建新的页面组件文件
2. 在 `Index.ets` 中导入新组件
3. 添加新的 `TabContent` 和对应的 `tabBar`

### 修改样式
- 字体大小：修改 `fontSizeOffset` 相关配置
- 颜色主题：修改CSS变量或直接修改颜色值
- 布局：调整组件的 `margin`、`padding` 等属性

## 注意事项

- 确保所有使用的图标资源都存在于 `resources/media/` 目录中
- 字符串资源需要在 `resources/element/string.json` 中定义
- 组件间的数据传递使用 `@StorageLink` 装饰器
- 字体调整功能需要正确配置字体文件
