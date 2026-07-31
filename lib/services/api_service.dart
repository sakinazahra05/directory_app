import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://reqres.in/api',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'x-api-key': dotenv.env['REQRES_API_KEY'],
        'Content-Type': 'application/json',
      },
    ),
  );

  Future<Response> getUsers(int page) async {
    print('==============================');
    print('REQUESTING PAGE: $page');

    final response = await dio.get(
      '/users',
      queryParameters: {
        'page': page,
        'per_page': 6,
      },
    );

    print('RESPONSE PAGE: ${response.data['page']}');
    print('TOTAL PAGES: ${response.data['total_pages']}');
    print('USERS: ${response.data['data']?.length}');
    print('==============================');

    return response;
  }

  Future<Response> getUser(int id) async {
    return await dio.get('/users/$id');
  }
}