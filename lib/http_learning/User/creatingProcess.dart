import 'package:dars1/http_learning/User/creatingUser.dart';
import 'package:dars1/models/user_model.dart';
import 'package:dars1/repositories/user_repo.dart';
import 'package:flutter/material.dart';

class Creatingprocess extends StatefulWidget {
  Creatingprocess({super.key});

  @override
  State<Creatingprocess> createState() => _CreatingprocessState();
}

class _CreatingprocessState extends State<Creatingprocess> {
  TextEditingController nameController = TextEditingController();

  TextEditingController lastnameController = TextEditingController();

  bool isCreating = false;
  String? error;
  bool isCreated = false;

  Future<void> createUser({
    required String name,
    required String lastname,
  }) async {
    try {
      setState(() {
        isCreating = true;
        error = null;
        isCreated = false;
      });
      final Users user = Users(
        name: name,
        lastname: lastname,
        city: 'New Zack',
        image: "https://avatars.githubusercontent.com/u/8199253",
        id: '',
      );
      await UserRepo().createUser(user);
      setState(() {
        isCreating = false;
        isCreated = true;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        isCreating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Create new user'), centerTitle: true),
      body: Padding(
        padding: .symmetric(horizontal: 20),
        child: Column(
          spacing: 10,
          children: [
            Creatinguser(hint: 'name', controller: nameController),
            Creatinguser(hint: 'lastname', controller: lastnameController),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await createUser(
            name: nameController.text,
            lastname: lastnameController.text,
          );
          if (isCreated) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Created')));
            Navigator.pop(context, true);
          } else if (error != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('ERROR')));
          }
        },
        label: Text(isCreating ? 'Loading' : 'Create'),
        icon: Icon(Icons.add),
      ),
    );
  }
}
