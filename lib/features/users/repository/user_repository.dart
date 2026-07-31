import 'package:directory_app/features/users/models/user_model.dart';
import 'package:directory_app/services/api_service.dart';

class UserRepository {
  final ApiService apiService;

  UserRepository({
    required this.apiService,
  });

  Future<UserPageResult> getUsers(int page) async {
    final response = await apiService.getUsers(page);

    print('REPOSITORY RESPONSE: ${response.data}');

    final List<dynamic> userData = response.data['data'] ?? [];

    final List<UserModel> users = userData
        .map(
          (user) => UserModel.fromJson(
        user as Map<String, dynamic>,
      ),
    )
        .toList();

    final int currentPage =
        response.data['page'] ?? page;

    final int totalPages =
        response.data['total_pages'] ?? 1;

    print('CURRENT PAGE: $currentPage');
    print('TOTAL PAGES: $totalPages');
    print('USERS RECEIVED: ${users.length}');

    return UserPageResult(
      users: users,
      currentPage: currentPage,
      totalPages: totalPages,
    );
  }

  Future<UserModel> getUser(int id) async {
    final response = await apiService.getUser(id);

    return UserModel.fromJson(
      response.data['data'] as Map<String, dynamic>,
    );
  }
}

class UserPageResult {
  final List<UserModel> users;
  final int currentPage;
  final int totalPages;

  UserPageResult({
    required this.users,
    required this.currentPage,
    required this.totalPages,
  });

  bool get hasMore => currentPage < totalPages;
}