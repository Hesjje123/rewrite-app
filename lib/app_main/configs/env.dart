/// 环境配置：后端地址从原包提取（多镜像 + httpdns）。
/// 重写版接口基线：去掉 /recharge/*、/vip-config/*、/gold/*、/ai/order/*
class Env {
  final String appName = 'RewriteApp';
  final String apiHost = 'https://appp1api.cs-intell.com';
  final List<String> apiMirrors = [
    'https://appp1api.cs-intell.com',
    'https://aapi.cffapi.com',
    'https://bpi.vjasp.com',
    'https://bos.cffsdfos.com',
  ];
  final String noticeUrl =
      'https://bos.cffsdfos.com/MtNoticep1_pro.txt';
  final String reportUrl = 'https://report.nmgfeiao.com';
}
