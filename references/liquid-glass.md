# Liquid Glass UI 选型与复用

已选玻璃风格时优先查本页。沿用项目已有组件和品牌，先选一块主操作试做。密集列表、正文、表格保留稳定底色。不要为了玻璃换框架。向主责返回采用的组件、降级方案和实际验证范围。

## 按任务挑选

[本地组件目录](../assets/glass/) 中 react 是官方源码快照和自有导航示例，flutter 与 mini 是独立实现的轻量版，没有 WebGL 折射。下表前八项覆盖三端。其他项只附 React 源码，其他平台按[各端落地](各端落地.md)选系统控件。

|用途|React|Flutter CraftGlass|小程序 kind|
|---|---|---|---|
|主要按钮|GlassButton|button|button|
|跨页面导航|GlassNav（自有组合）|nav|nav|
|页内分段|GlassTabs|tabs|tabs|
|主卡|GlassCard|构造函数 child|card|
|搜索|GlassSearch|search|search|
|确认框|GlassDialog|confirm|dialog|
|开关|Switch|toggle|switch|
|输入|GlassInput|input|input|

其余 14 个官方条目按需读示例。异步操作 GlassActionButton，标记 GlassBadge，滑动确认 GlassSlideToConfirm，滑块 RangeSlider，多选 Checkbox，单选 GlassSelect，组合按钮 GlassButtonGroup，短菜单 GlassDropdownMenu，局部展开 GlassPopover，多级菜单 GlassMenu，折叠内容 GlassAccordion，提示 GlassToaster，日期 GlassDateReel，整页转场 sweepPage。滑动确认提供按钮替代，成功状态等真实结果返回。

## React 网站与 H5

1. 核对 React 19、Tailwind CSS 4、源码别名和客户端渲染边界。查[上游 Skill 快照](../assets/glass/react/upstream-guide.md)的导入表，按需查[组件用法](../assets/glass/react/references/components.md)和[布局](../assets/glass/react/references/layout.md)。[在线索引](https://liquidglass.onemorethink.dev/llms.txt)可能超前，以快照为准。无需全局安装第二个 Skill。
2. 从 assets/glass/react 执行 `shasum -a 256 -c ../react.sha256`。没有 shasum 用 sha256sum。将 liquid-glass 整目录原样放到项目 src/components 下，保留同级 LICENSE 为第三方许可，已有同名文件先比差异。按需复制 GlassNav.tsx 到同级。只从实际用到的模块导入。用项目包管理器固定 @ui-sdk/core 和 @ui-sdk/react 到 0.1.0-beta.13，保留锁文件并核对 Apache-2.0 声明。既有依赖冲突时用已有控件。通过属性、类和外层布局定制，不改引擎。更新时重新核许可、版本、校验和与测试。
3. 示意：`<GlassTabs aria-label="周期" options={[{value:'d',label:'日'},{value:'m',label:'月'}]} value={period} onValueChange={setPeriod}/>`。从 ./liquid-glass 导入，父层保存 period。路由用 GlassNav 和真实 href。检查 Tailwind 扫描路径、键盘焦点、WebGL2 关闭后的 CSS、减少动效和滚动时文字对比度。无浏览器时用 esbuild 打包 smoke.jsx（platform=node、bundle、jsx=automatic）并用 Node 运行，只证明服务端输出。

## 微信小程序

复制 mini/glass-control 到 components，在页面 JSON 的 usingComponents 注册 `"glass-control":"/components/glass-control/index"`。示意：

```xml
<glass-control kind="tabs" items="{{periods}}" selected="{{period}}" bind:change="pick" plain="{{lowPower}}" />
```

页面 data 设置 periods 为不重复的字符串数组 ['日','月']，period 为 0，处理器 `pick(e){ this.setData({period:e.detail.value}) }`。nav 同样回传下标，由页面负责路由和选中态。switch 传 checked，input/search 传 value，change 回传布尔或文本，搜索确认触发 action。button 和 dialog 传 label，监听 action，dialog 由 visible 控制、cancel 关闭，放页面根层并检查焦点与滚动穿透，必要时改 wx.showModal。card 子内容放默认插槽。plain 开启实底。运行 node mini/check.cjs，并在实际渲染器编译、点按和滚动。

## Flutter

复制 flutter/lib/craft_glass.dart 后导入。示意：`CraftGlass.tabs(['日','月'], period, (i) => setState(() => period = i))`，period 初始为 0。nav 传 NavigationDestination 列表，切页由父层处理。confirm 返回 Future<bool>，只有 true 才继续。普通卡默认实底，单块主卡可传 blur: true。减少动画或高对比度自动退实底。低端机模糊过重时用普通 Material 控件。复制 flutter 包到临时目录运行 flutter pub get、flutter analyze 和 flutter test。

## 验收示例（示意）

反例是每条账单都做动态折射，导致金额难读、滚动开销叠加。改成仅周期切换和主卡带玻璃，列表实底。快速切换日/月后，选中项和数据一致，取消弹窗不提交，禁用按钮无动作。再测深浅背景、大字、读屏、减少动画、低端安卓滚动。记录设备和失败项。没有对应工具时保留静态检查结果并标出待验项，不把编译通过当成真机通过。
