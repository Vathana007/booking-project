import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/user.dart';
import '../../providers/user_provider.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController roleController = TextEditingController();
  final TextEditingController walletController = TextEditingController();
  final TextEditingController statusController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<UserProvider>(context, listen: false).fetchUsers());
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('User CRUD')),
      body: userProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                if (userProvider.errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      userProvider.errorMessage!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      TextField(controller: fullNameController, decoration: const InputDecoration(labelText: 'Full Name')),
                      TextField(controller: phoneController, decoration: const InputDecoration(labelText: 'Phone Number')),
                      TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
                      TextField(controller: roleController, decoration: const InputDecoration(labelText: 'Role')),
                      TextField(controller: walletController, decoration: const InputDecoration(labelText: 'Wallet Balance')),
                      TextField(controller: statusController, decoration: const InputDecoration(labelText: 'Status')),
                      ElevatedButton(
                        onPressed: () async {
                          final user = User(
                            userId: '', // Let backend assign ID
                            role: roleController.text,
                            fullName: fullNameController.text,
                            phoneNumber: phoneController.text,
                            email: emailController.text,
                            walletBalance: double.tryParse(walletController.text) ?? 0.0,
                            status: statusController.text,
                          );
                          await userProvider.addUser(user);
                          fullNameController.clear();
                          phoneController.clear();
                          emailController.clear();
                          roleController.clear();
                          walletController.clear();
                          statusController.clear();
                        },
                        child: const Text('Add User'),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: userProvider.users.length,
                    itemBuilder: (context, index) {
                      final user = userProvider.users[index];
                      return ListTile(
                        title: Text(user.fullName),
                        subtitle: Text('${user.email} | ${user.phoneNumber} | ${user.role} | \$${user.walletBalance} | ${user.status}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () async {
                            await userProvider.deleteUser(user.userId);
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}