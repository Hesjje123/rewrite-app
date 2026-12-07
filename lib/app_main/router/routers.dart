import 'package:get/get.dart';
import '../modules/ai/ai_bottom_nav_page.dart';
import '../modules/ai/ai_clothes_page.dart';
import '../modules/ai/ai_custom_page.dart';
import '../modules/ai/ai_face_page.dart';
import '../modules/ai/ai_stencil_page.dart';
import '../modules/ai/ai_trade_history_page.dart';
import '../modules/ai/ai_video_page.dart';
import '../modules/ai/ai_works_record_page.dart';
import '../modules/anniversary/anniversary_page.dart';
import '../modules/auth/login_page.dart';
import '../modules/community/add_post_graphic_page.dart';
import '../modules/community/all_post_page.dart';
import '../modules/community/post_detail_page.dart';
import '../modules/feedback/feedback_page.dart';
import '../modules/history_record/history_record_page.dart';
import '../modules/home/bottom_nav_page.dart';
import '../modules/horror/horror_page.dart';
import '../modules/information/information_page.dart';
import '../modules/invite/invite_page.dart';
import '../modules/mine/account_setting_page.dart';
import '../modules/mine/mine_lock_screen_page.dart';
import '../modules/mine/mine_lock_switch_page.dart';
import '../modules/mine/mine_page.dart';
import '../modules/mine/mine_privacy_setting_page.dart';
import '../modules/mine/mine_sixin_list_page.dart';
import '../modules/mine/mine_sixin_page.dart';
import '../modules/my_favourite/my_favourite_page.dart';
import '../modules/my_focus/my_focus_page.dart';
import '../modules/my_post/my_post_page.dart';
import '../modules/official_group/official_group_page.dart';
import '../modules/outer_net/outer_net_page.dart';
import '../modules/search/search_page.dart';
import '../modules/search/search_result_page.dart';
import '../modules/splash_screen/launch_splash_page.dart';
import '../modules/videos/video_detail_page.dart';
import '../modules/videos/video_list_page.dart';
import 'middleware/use_dark_mode.dart';

/// 路由表（原包 routers.dart；付费页面 coin_recharge / member_center /
/// game_third / my_purchase / withdraw / vip 相关已整块删除）
class Routers {
  static final routes = [
    GetPage(name: '/splash', page: () => const LaunchSplashPage()),
    GetPage(name: '/login', page: () => const LoginPage()),
    GetPage(
      name: '/bottomNav',
      page: () => const BottomNavPage(),
      middlewares: [UseDarkMode()],
    ),
    // 社区
    GetPage(name: '/postDetail/:id', page: () => const PostDetailPage()),
    GetPage(name: '/addPostGraphic', page: () => const AddPostGraphicPage()),
    GetPage(name: '/allPost', page: () => const AllPostPage()),
    // 视频
    GetPage(name: '/videoList', page: () => const VideoListPage()),
    GetPage(name: '/videoDetail/:id', page: () => const VideoDetailPage()),
    // AI（独立底部导航）
    GetPage(
      name: '/ai-bottom-nav',
      page: () => const AiBottomNavPage(),
      middlewares: [UseDarkMode()],
    ),
    GetPage(name: '/aiCenter', page: () => const AiCenterPage()),
    GetPage(name: '/aiClothes', page: () => const AiClothesPage()),
    GetPage(name: '/aiFace', page: () => const AiFacePage()),
    GetPage(name: '/aiStencil', page: () => const AiStencilPage()),
    GetPage(name: '/aiVideo', page: () => const AiVideoPage()),
    GetPage(name: '/aiCustom', page: () => const AiCustomPage()),
    GetPage(name: '/aiWorksRecord', page: () => const AiWorksRecordPage()),
    GetPage(name: '/aiTradeHistory', page: () => const AiTradeHistoryPage()),
    // 我的
    GetPage(name: '/minePage', page: () => const MinePage()),
    GetPage(name: '/accountSetting', page: () => const AccountSettingPage()),
    GetPage(name: '/mineLockSwitch', page: () => const MineLockSwitchPage()),
    GetPage(name: '/mineLockScreen', page: () => const MineLockScreenPage()),
    GetPage(name: '/minePrivacy', page: () => const MinePrivacySettingPage()),
    GetPage(name: '/mineSixin', page: () => const MineSixinPage()),
    GetPage(name: '/mineSixinList', page: () => const MineSixinListPage()),
    // 消息 / 社交
    GetPage(name: '/information', page: () => const InformationPage()),
    GetPage(name: '/myFocus', page: () => const MyFocusPage()),
    GetPage(name: '/myFavourite', page: () => const MyFavouritePage()),
    GetPage(name: '/myPost', page: () => const MyPostPage()),
    GetPage(name: '/officialGroup', page: () => const OfficialGroupPage()),
    // 搜索 / 其它
    GetPage(name: '/search', page: () => const SearchPage()),
    GetPage(
      name: '/searchResult',
      page: () => SearchResultPage(
          keyword: (Get.arguments?['keyword'] ?? '').toString()),
    ),
    GetPage(name: '/horror', page: () => const HorrorPage()),
    GetPage(name: '/outerNet', page: () => const OuterNetPage()),
    GetPage(name: '/invite', page: () => const InvitePage()),
    GetPage(name: '/historyRecord', page: () => const HistoryRecordPage()),
    GetPage(name: '/feedback', page: () => const FeedbackPage()),
    GetPage(name: '/anniversary', page: () => const AnniversaryPage()),
  ];
}
