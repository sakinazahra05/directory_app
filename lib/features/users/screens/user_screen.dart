import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:directory_app/features/users/providers/user_provider.dart';
import 'package:directory_app/features/users/widgets/user_card.dart';
import 'package:directory_app/features/users/screens/user_detail_screen.dart';

class UserScreen extends ConsumerStatefulWidget {
  const UserScreen({super.key});

  @override
  ConsumerState<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends ConsumerState<UserScreen> {
  @override
  Widget build(BuildContext context) {
    final userState = ref.watch(userProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: false,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'User Directory',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Browse all users',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              ref
                  .read(userProvider.notifier)
                  .refreshUsers();
            },
            icon: const Icon(
              Icons.refresh_rounded,
            ),
            tooltip: 'Refresh',
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: _buildBody(userState),
    );
  }

  Widget _buildBody(UserState userState) {
    // Initial loading
    if (userState.isLoading &&
        userState.users.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    // Error state
    if (userState.errorMessage != null &&
        userState.users.isEmpty) {
      return _buildErrorState(
        userState.errorMessage!,
      );
    }

    // Empty state
    if (userState.users.isEmpty) {
      return _buildEmptyState();
    }

    return RefreshIndicator(
      onRefresh: () {
        return ref
            .read(userProvider.notifier)
            .refreshUsers();
      },

      child: ListView.builder(
        physics:
        const AlwaysScrollableScrollPhysics(),

        padding: const EdgeInsets.only(
          top: 12,
          bottom: 20,
        ),

        itemCount:
        userState.users.length +
            (userState.isLoadingMore ||
                !userState.hasMore
                ? 1
                : 0),

        itemBuilder: (context, index) {
          // Bottom section
          if (index >= userState.users.length) {
            // Loading more users
            if (userState.isLoadingMore) {
              return const Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 24,
                ),
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }

            // All users loaded
            return _buildAllUsersMessage();
          }

          // Load next page when last user appears
          if (index ==
              userState.users.length - 1 &&
              userState.hasMore &&
              !userState.isLoadingMore) {

            WidgetsBinding.instance
                .addPostFrameCallback((_) {
              if (mounted) {
                ref
                    .read(userProvider.notifier)
                    .loadMoreUsers();
              }
            });
          }

          final user = userState.users[index];

          return UserCard(
            user: user,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return UserDetailsScreen(
                      user: user,
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildAllUsersMessage() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 24,
      ),
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle_outline,
            color: Colors.green.shade600,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            'All users loaded',
            style: TextStyle(
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people_outline_rounded,
            size: 70,
            color: Colors.blue.shade300,
          ),
          const SizedBox(height: 16),
          const Text(
            'No users available',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'There are no users to display.',
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline_rounded,
                size: 42,
                color: Colors.red.shade400,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Something went wrong',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () {
                ref
                    .read(userProvider.notifier)
                    .fetchUsers();
              },
              icon: const Icon(
                Icons.refresh_rounded,
              ),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}