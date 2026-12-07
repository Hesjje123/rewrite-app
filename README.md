# rewrite-app · 重写版（去除付费功能）

按原 APK 还原的目录结构搭建的 Flutter 工程：付费模块整块未建，核心链路（启动→登录→社区→视频→AI→我的→消息→搜索）全部真实页面已通，接口层保留原包交互格式。

## 构建

### 路 A：GitHub Actions（推荐，手机即可完成）

工程已带 `.github/workflows/build.yml`，推到 GitHub 后自动构建出 APK：

1. github.com/new 新建仓库（public 或 private 都行）
2. 上传整个 `rewrite-app/` 文件夹（网页版编辑器支持拖文件夹，一次传完）
3. 切到 **Actions** 标签 → **build apk** → 点最新一次运行
4. 跑完后页面底部 **Artifacts** → 下载 `app-release-apk`
5. 传到手机安装（`app-release.apk`，debug 签名）

之后每次 push `lib/**` 或 pubspec 改动，自动重新构建。

### 路 B：自己的电脑（有 Flutter 环境）

```bash
flutter pub get
flutter run -t lib/app_main/main.dart          # 调试
flutter build apk --release -t lib/app_main/main.dart   # 出包
```

产物在 `build/app/outputs/flutter-apk/app-release.apk`。

### 手机本地构建：不可行

手机是 ARM64，Flutter 官方 Linux SDK 只有 x64 版——源码编译工具链不现实，故走以上两条路。

可选：`qr_flutter` 加入 pubspec 后替换 `widgets/invite_qr_code_widget.dart` 的占位二维码（文件内有 TODO 接线说明）。

## 已删除（原付费模块，不存在于本工程）

| 模块 | 原路径 |
|---|---|
| 金币充值 / 明细 | `coin_recharge/`、`/recharge/*`、`/gold/*` |
| VIP 会员中心 / 升级 | `member_center/`、`/vip-config/*` |
| 订单 | `/ai/order/*`、`AiOrderApplyModel` |
| 游戏充值 / 提现 | `game_third/` 充值提现部分、`/game/*`、`/withdraw/*` |
| 福利提现 | `welfare/withdraw_page` |
| VIP 抽奖 | `/lottery/vip*` |
| 已购内容 | `my_purchase/`、`/purchases/*` |
| 视频付费解锁 | `videos/charge_amount_*`、`purchase_response` |
| 支付跳转汇聚点 | `utils/payment_navigation` |

## 已建（全量核心页面，约 60 文件）

- `net/`：api_service（dio）+ api_end_point（接口注册点，付费接口已剔除）
- `router/`：全量路由表，深浅色中间件
- `modules/`：启动、登录、底部导航、社区（发帖/详情/全部）、视频（列表/详情）、AI（中心+五tab+记录/交易）、我的（资料/应用锁/隐私/心事/退出）、消息、关注、收藏、我的帖子、官方群、搜索（结果页）、恐怖、外网、邀请、历史、反馈、周年
- `widgets/`：22 个可复用组件（头像/卡片/评论/按钮/验证码等）
- `utils/`、`themes/`、`res/`、`captcha/`：工具、配色、常量、滑块验证骨架

## 待对齐（服务端接口字段，以 api_end_point.dart 注释为准）

- 无后端则无法编译验证：服务端需按原包响应格式对齐（code/message/data 结构、AES/RC4 加密约定）
- 接口未登记处（搜索结果、退出登录、心事、关注列表）页面已给占位 UI + 接线注释
- full 模块的私有页面（广告活动、游戏 WebView 载荷、MLKit 细节）按原包清单逐步补
