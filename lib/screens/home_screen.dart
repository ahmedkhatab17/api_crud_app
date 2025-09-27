import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import '../widgets/user_card.dart';
import '../widgets/user_form.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService api = ApiService();
  List<User> users = [];

  Future<void> loadUsers() async {
    users = await api.getUsers();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  void _showForm({User? user}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => UserForm(
        user: user,
        onSubmit: (u) async {
          if (user == null) {
            await api.createUser(u);
          } else {
            await api.updateUser(u);
          }
          loadUsers();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: loadUsers,
        child: ListView.builder(
          itemCount: users.length,
          itemBuilder: (_, i) {
            final u = users[i];
            return UserCard(
              user: u,
              onEdit: () => _showForm(user: u),
              onDelete: () async {
                await api.deleteUser(u.id!);
                loadUsers();
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showForm(),
        icon: const Icon(Icons.add),
        label: const Text('Add User'),
        backgroundColor: Colors.teal[100],
      ),
    );
  }
}
