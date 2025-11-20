import 'package:http/http.dart' as http;

class ApiClient {
  Future<http.Response> getRequest(String url) async {
    return await http.get(Uri.parse(url));
  }
}
