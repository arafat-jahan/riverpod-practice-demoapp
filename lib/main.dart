import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    ProviderScope(
      child: MyApp(),
    ),
  );
}

/// ----------------------------
/// Fake API Function
/// ----------------------------
Future<List<String>> fetchUsers() async {
  await Future.delayed(const Duration(seconds: 2));

  return [
    'Arafat',
    'Rahim',
    'Karim',
    'Sadia',
    'Nusrat',
  ];
}

/// ----------------------------
/// Riverpod Provider
/// ----------------------------
final usersProvider = FutureProvider<List<String>>((ref) {
  return fetchUsers();
});

/// ----------------------------
/// App Root
/// ----------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UserScreen(),
    );
  }
}

/// ----------------------------
/// UI Screen
/// ----------------------------
class UserScreen extends ConsumerWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(usersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('User List'),
      ),
      body: userAsync.when(
        /// Loading State
        loading: () {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },

        /// Error State
        error: (error, stackTrace) {
          return const Center(
            child: Text('Something went wrong'),
          );
        },

        /// Success State
        data: (users) {
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(users[index]),
              );
            },
          );
        },
      ),
    );
  }
}
