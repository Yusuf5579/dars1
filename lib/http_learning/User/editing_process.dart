import 'package:dars1/http_learning/User/editing_user.dart';
import 'package:dars1/models/user_model.dart';
import 'package:dars1/repositories/user_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class EditingProcess extends StatefulWidget {
  const EditingProcess({super.key, required this.user});
  final Users user;
  @override
  State<EditingProcess> createState() => _EditingProcessState();
}

TextEditingController nameController = TextEditingController();
TextEditingController lastnameController = TextEditingController();

class _EditingProcessState extends State<EditingProcess> {
  
  bool isEditing = false;
  String? error;
  bool isEdited = false;
  Future<void> editUser({
    required String name,
    required String lastname,
    required String id
  }) async {
    try {
      setState(() {
        isEditing = true;
        error = null;
        isEdited = false;
      });
       final Users user = Users(
        name: name,
        lastname: lastname,
        city: 'New Zack',
        image: "https://avatars.githubusercontent.com/u/8199253",
        id: '',);
      await UserRepo().editUser(user, id);
      setState(() {
        isEditing = false;
        isEdited = true;
      });
    } catch (e) {
      error = e.toString();
      isEditing = false;
    }
  }
 @override
  void initState() {
    super.initState();
     nameController.text = widget.user.name;
    lastnameController.text = widget.user.lastname;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text('Edit user'),),
      body: Padding(
        padding: .symmetric(horizontal: 20),
        child: Column(
          spacing: 10,
          children: [
            EditingUser(controller: nameController, hint: 'name'),
            EditingUser(controller: lastnameController, hint: 'lastname'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await editUser(
            name: nameController.text,
            lastname: lastnameController.text,
            id: widget.user.id
          );
            if (isEdited) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Edited')));
            Navigator.pop(context, true);
          } else if (error != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('ERROR')));
          }
        },
        label: isEditing ? Text('loading') : Text('edit'),
        icon: Icon(Icons.edit),
      ),
    );
  }
}
