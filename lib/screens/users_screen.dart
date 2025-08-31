import 'package:flutter/material.dart';
import 'package:week_4/models/user.dart';
import 'package:week_4/services/api_service.dart';
import 'package:week_4/screens/user_profile_screen.dart';
import 'package:week_4/widgets/loading_indicator.dart';
import 'package:week_4/widgets/error_widget.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  late Future<List<User>> _usersFuture;

  @override
  void initState() {
    super.initState();
    _usersFuture = ApiService.fetchUsers();
  }

  void _retryFetch() {
    setState(() {
      _usersFuture = ApiService.fetchUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
      ),
      body: FutureBuilder<List<User>>(
        future: _usersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingIndicator(message: 'Loading users...');
          } else if (snapshot.hasError) {
            return CustomErrorWidget(
              message: 'Failed to load users: ${snapshot.error}',
              onRetry: _retryFetch,
            );
          } else if (snapshot.hasData) {
            final users = snapshot.data!;
            return ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: user.profileImage != null
                          ? NetworkImage(user.profileImage!)
                          : null,
                      child: user.profileImage == null
                          ? const Icon(Icons.person)
                          : null,
                    ),
                    title: Text(
                      user.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(user.email),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UserProfileScreen(
                            userId: user.id,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          } else {
            return const CustomErrorWidget(
              message: 'No users available',
            );
          }
        },
      ),
    );
  }
}