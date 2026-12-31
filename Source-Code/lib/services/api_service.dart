import "dart:convert";
import "dart:io";

class ApiService {
  // C++ REST backend (chariva_api.cpp). Used when a server is running.
  static const String base = String.fromEnvironment("API_BASE", defaultValue: "http://10.0.2.2:8080");
  static Future<bool> healthy() async {
    try {
      final c = HttpClient()..connectionTimeout = const Duration(seconds: 2);
      final req = await c.getUrl(Uri.parse("$base/api/health"));
      final res = await req.close();
      return res.statusCode == 200;
    } catch (_) { return false; }
  }
  static Future<List<dynamic>> getList(String path) async {
    final c = HttpClient();
    final req = await c.getUrl(Uri.parse("$base$path"));
    final res = await req.close();
    final body = await res.transform(utf8.decoder).join();
    return json.decode(body) as List<dynamic>;
  }
  static Future<void> post(String path, Map<String,dynamic> data) async {
    final c = HttpClient();
    final req = await c.postUrl(Uri.parse("$base$path"));
    req.headers.contentType = ContentType.json;
    req.write(json.encode(data));
    await req.close();
  }
}
