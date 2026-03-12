import 'package:dio/dio.dart';

class ApiService {
  final String _apiKey = 'AIzaSyBzJNA5angNNvSn27TU1LFC7jtHHnqtdkk';
  final _baseUrl = 'https://www.googleapis.com/books/v1/';
  final Dio dio;
  ApiService(this.dio);
  Future<Map<String, dynamic>> get({required String endpoints}) async {
    var response = await dio.get('$_baseUrl$endpoints&key=$_apiKey');
    return response.data;
  }
}
