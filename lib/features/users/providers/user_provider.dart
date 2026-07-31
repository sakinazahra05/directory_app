import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:directory_app/features/users/models/user_model.dart';
import 'package:directory_app/features/users/repository/user_repository.dart';
import 'package:directory_app/services/api_service.dart';

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository(
    apiService: ref.read(apiServiceProvider),
  );
});

final userProvider =
StateNotifierProvider<UserNotifier, UserState>((ref) {
  return UserNotifier(
    repository: ref.read(userRepositoryProvider),
  );
});

class UserState {
  final List<UserModel> users;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final String? errorMessage;

  UserState({
    this.users = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.errorMessage,
  });

  UserState copyWith({
    List<UserModel>? users,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMore,
    String? errorMessage,
    bool clearError = false,
  }) {
    return UserState(
      users: users ?? this.users,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      errorMessage:
      clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

class UserNotifier extends StateNotifier<UserState> {
  final UserRepository repository;

  UserNotifier({
    required this.repository,
  }) : super(UserState()) {
    fetchUsers();
  }

  int currentPage = 1;
  int totalPages = 1;

  // FIRST PAGE
  Future<void> fetchUsers() async {
    state = state.copyWith(
      isLoading: true,
      users: [],
      hasMore: true,
      clearError: true,
    );

    try {
      currentPage = 1;

      final result = await repository.getUsers(currentPage);

      currentPage = result.currentPage;
      totalPages = result.totalPages;

      print('CURRENT PAGE: $currentPage');
      print('TOTAL PAGES: $totalPages');

      state = state.copyWith(
        users: result.users,
        isLoading: false,
        hasMore: result.hasMore,
        clearError: true,
      );
    } catch (e) {
      print('API ERROR: $e');

      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load users. Please try again.',
      );
    }
  }

  // NEXT PAGE
  Future<void> loadMoreUsers() async {
    if (state.isLoadingMore || !state.hasMore) {
      return;
    }

    final nextPage = currentPage + 1;

    print('LOADING NEXT PAGE: $nextPage');

    if (nextPage > totalPages) {
      print('NO MORE PAGES');

      state = state.copyWith(
        hasMore: false,
      );

      return;
    }

    state = state.copyWith(
      isLoadingMore: true,
      clearError: true,
    );

    try {
      final result = await repository.getUsers(nextPage);

      currentPage = result.currentPage;
      totalPages = result.totalPages;

      state = state.copyWith(
        users: [
          ...state.users,
          ...result.users,
        ],
        isLoadingMore: false,
        hasMore: result.hasMore,
        clearError: true,
      );

      print('NOW ON PAGE: $currentPage');
      print('TOTAL PAGES: $totalPages');
      print('TOTAL USERS IN LIST: ${state.users.length}');
    } catch (e) {
      print('LOAD MORE ERROR: $e');

      state = state.copyWith(
        isLoadingMore: false,
        errorMessage: 'Failed to load more users.',
      );
    }
  }

  // PULL TO REFRESH
  Future<void> refreshUsers() async {
    await fetchUsers();
  }
}