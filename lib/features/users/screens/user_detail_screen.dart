import 'package:flutter/material.dart';
import 'package:directory_app/features/users/models/user_model.dart';

class UserDetailsScreen extends StatelessWidget {
  final UserModel user;

  const UserDetailsScreen({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Details'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Profile Picture
            CircleAvatar(
              radius: 65,
              backgroundImage: NetworkImage(user.avatar),
            ),

            const SizedBox(height: 20),

            // Full Name
            Text(
              '${user.firstName} ${user.lastName}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // User ID
            buildInfoCard(
              icon: Icons.badge_outlined,
              title: 'User ID',
              value: user.id.toString(),
            ),

            // First Name
            buildInfoCard(
              icon: Icons.person_outline,
              title: 'First Name',
              value: user.firstName,
            ),

            // Last Name
            buildInfoCard(
              icon: Icons.person_outline,
              title: 'Last Name',
              value: user.lastName,
            ),

            // Email
            buildInfoCard(
              icon: Icons.email_outlined,
              title: 'Email',
              value: user.email,
            ),

            // Profile Image URL
            buildInfoCard(
              icon: Icons.image_outlined,
              title: 'Profile Image',
              value: user.avatar,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(value),
      ),
    );
  }
}