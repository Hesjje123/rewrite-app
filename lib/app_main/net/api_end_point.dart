import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;
import 'api_service.dart';

/// 接口定义点（原包 net/api_end_point.dart 的付费子集已删除）。
/// 新增接口在此登记，服务端同步配置路由。
class ApiEndPoint {
  static final _s = ApiService();

  // —— 启动 ——
  static Future<Map<String, dynamic>> fetchAppInfo() async =>
      await _get(ApiPaths.appInfo);
  static Future<Map<String, dynamic>> fetchNotice() async =>
      await _get(ApiPaths.noticeLatest);

  // —— 用户 ——
  static Future<Map<String, dynamic>> login(String phone, String code) async =>
      await _post(ApiPaths.login, {'phone': phone, 'code': code});
  static Future<Map<String, dynamic>> register(
          String phone, String code) async =>
      await _post(ApiPaths.register, {'phone': phone, 'code': code});
  static Future<Map<String, dynamic>> userInfo() async => await _get(ApiPaths.userInfo);
  static Future<void> updateAvatar(String fileId) async =>
      await _post(ApiPaths.updateAvatar, {'fileId': fileId});
  static Future<void> updateNickname(String nickname) async =>
      await _post(ApiPaths.updateNickname, {'nickname': nickname});

  // —— 社区 ——
  static Future<List<dynamic>> postList(int page) async =>
      (await _get(ApiPaths.postList, query: {'page': page}))['list'];
  static Future<Map<String, dynamic>> postDetail(String id) async =>
      await _get(ApiPaths.postDetail, path: '${ApiPaths.postDetail}/$id');
  static Future<void> addPost(Map<String, dynamic> body) async =>
      await _post(ApiPaths.postAdd, body);
  static Future<void> likePost(String id) async =>
      await _post('${ApiPaths.postLike}/$id', {});
  static Future<List<dynamic>> postComments(String id) async =>
      (await _get('${ApiPaths.postCommentList}/$id'))['list'];
  static Future<void> addComment(String id, String content) async =>
      await _post('${ApiPaths.postCommentAdd}/$id', {'content': content});

  // —— 视频 ——
  static Future<List<dynamic>> videoList(int page) async =>
      (await _get(ApiPaths.videoList, query: {'page': page}))['list'];
  static Future<Map<String, dynamic>> videoDetail(String id) async =>
      await _get(ApiPaths.videoDetail, path: '${ApiPaths.videoDetail}/$id');

  // —— AI ——（重写版：去掉 order/gold/vip，只保留创作与记录）
  static Future<Map<String, dynamic>> aiCategoryList() async =>
      await _get(ApiPaths.aiCategoryList);
  static Future<Map<String, dynamic>> aiUserInfo() async =>
      await _get(ApiPaths.aiUserInfo);
  static Future<void> aiWorksRecord(Map<String, dynamic> body) async =>
      await _post(ApiPaths.aiWorksRecord, body);

  // —— 消息 ——
  static Future<int> unreadCount() async =>
      (await _get(ApiPaths.notificationCount))['count'];
  static Future<List<dynamic>> notificationList() async =>
      (await _get(ApiPaths.notificationList))['list'];
  static Future<void> readAllNotifications() async =>
      await _post(ApiPaths.notificationReadAll, {});
}

// —— 请求助手（统一解密与错误处理）——
Future<Map<String, dynamic>> _get(
  String base, {
  Map<String, dynamic>? query,
  String? path,
}) async {
  final dio = Get.find<ApiService>().dio;
  final resp = await dio.get(
    path ?? base,
    queryParameters: query,
  );
  return _unwrap(resp);
}

Future<Map<String, dynamic>> _post(
  String base,
  Map<String, dynamic> body,
) async {
  final dio = Get.find<ApiService>().dio;
  final resp = await dio.post(base, data: body);
  return _unwrap(resp);
}

Map<String, dynamic> _unwrap(Response resp) {
  final raw = resp.data;
  Map<String, dynamic> body = raw is Map<String, dynamic>
      ? raw
      : Map<String, dynamic>.from(raw as Map);
  // 按原包约定：接口返回 AES/RC4 加密串，解密后为 JSON（重建时接线）
  if (body['code'] == 0 || body['code'] == 200) {
    return body;
  }
  throw ApiException(
    body['code'] ?? -1,
    body['message'] ?? body['msg'] ?? '请求失败',
  );
}

class ApiPaths {
  static const appInfo = '/system-config/appInfo';
  static const noticeLatest = '/config/system/notice/latest';
  static const login = '/user/login/v2';
  static const register = '/user/register';
  static const userInfo = '/user/info';
  static const updateAvatar = '/user/update-avatar';
  static const updateNickname = '/user/update-nickname';
  static const postList = '/post/list';
  static const postDetail = '/post/detail';
  static const postAdd = '/post/add';
  static const postLike = '/post/like';
  static const postCommentAdd = '/post-comment/add';
  static const postCommentList = '/post-comment/list';
  static const videoList = '/video/list';
  static const videoDetail = '/video/detail/v2';
  static const aiCategoryList = '/ai/picture/category/list';
  static const aiUserInfo = '/ai/user/info';
  static const aiWorksRecord = '/ai/worksRecord';
  static const notificationCount = '/system-notification/count-notification';
  static const notificationList = '/system-notification/list';
  static const notificationReadAll = '/system-notification/read-all';
  // 已删除（原付费接口）：/recharge/*、/vip-config/*、/gold/*、/ai/order/*、
  // /game/*、/withdraw/*、/lottery/vip*、/myPurchase、/purchases/*
}
