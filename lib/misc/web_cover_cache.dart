import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// 下载网页封面并按页面 Referer 保存到本地缓存。
///
/// 部分站点的封面有防盗链，直接把远程 URL 交给图片组件会失败；这里用
/// 浏览器相近的 User-Agent / Referer 下载，历史记录只引用本地文件。
Future<String> cacheWebCover(String url, {String? referer}) async {
  if (!url.startsWith('http://') && !url.startsWith('https://')) return '';
  try {
    final client = HttpClient();
    client.connectionTimeout = const Duration(seconds: 12);
    final request = await client.getUrl(Uri.parse(url));
    request.followRedirects = true;
    request.headers.set(
      HttpHeaders.userAgentHeader,
      'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/126.0 Mobile Safari/537.36',
    );
    request.headers.set(
      HttpHeaders.acceptHeader,
      'image/avif,image/webp,image/apng,image/*,*/*;q=0.8',
    );
    if (referer != null && referer.isNotEmpty) {
      request.headers.set(HttpHeaders.refererHeader, referer);
    }
    final response = await request.close();
    final type = response.headers.contentType?.mimeType ?? '';
    if (response.statusCode < 200 ||
        response.statusCode >= 300 ||
        !type.startsWith('image/')) {
      return '';
    }
    final bytes = await response.fold<List<int>>(
      <int>[],
      (buffer, chunk) => buffer..addAll(chunk),
    );
    if (bytes.isEmpty) return '';
    final dir = Directory(p.join((await getTemporaryDirectory()).path, 'web_covers'));
    await dir.create(recursive: true);
    final extension = type == 'image/png'
        ? 'png'
        : type == 'image/webp'
            ? 'webp'
            : type == 'image/gif'
                ? 'gif'
                : 'jpg';
    final file = File(p.join(dir.path, '${url.hashCode}.$extension'));
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  } catch (_) {
    return '';
  }
}
