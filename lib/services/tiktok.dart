import 'package:dio/dio.dart';

import 'package:archflow/models/tiktok/neko_model.dart';

// https://www.tiktok.com/@boys_lovers1223/video/7543165467716865336?is_from_webapp=1&sender_device=pc

class TiktokService {
  static final dio = Dio();

  static Future<INekoModel> neko(String url) async {
    final response = await dio.get("https://api.nekolabs.my.id/downloader/tiktok?url=${Uri.encodeComponent(url)}");
    return INekoModel.fromJson(response.data as Map<String, dynamic>);
  }
}