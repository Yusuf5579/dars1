import 'package:dars1/http_learning/User/creatingProcess.dart';
import 'package:dars1/http_learning/User/editing_process.dart';
import 'package:dars1/models/user_model.dart';
import 'package:dars1/repositories/user_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  bool isDeleting = false;
  String? error;
  bool isDeleted = false;

  Future<void> deleteUser(String id) async {
    try {
      setState(() {
        isDeleting = true;
        error = null;
        isDeleted = false;
      });
      await UserRepo().deleteUser(id);
      setState(() {
        isDeleting = false;
        isDeleted = true;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        isDeleting = false;
      });
    }
  }

  Future<void> deletingUserDialog(String name, String id) async {
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Delete user'),
          content: Text('Are you sure you want to delete $name ?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: TextButton.styleFrom(foregroundColor: Colors.blue),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                await deleteUser(id);
                if (isDeleted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Deleted')));
                  Navigator.pop(context);
                } else if (error != null) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Error')));
                }
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: UserRepo().getUser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == .waiting) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else if (snapshot.hasError) {
            return Center(child: Text('404'));
          } else if (snapshot.hasData) {
            return ListView.separated(
              separatorBuilder: (context, index) => Divider(),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final user = snapshot.data![index];
                return ListTile(
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(user.image),
                  ),
                  title: Text(user.name),
                  subtitle: Text(user.lastname),
                  trailing: Row(
                    mainAxisSize: .min,
                    children: [
                      IconButton(
                        onPressed: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditingProcess(user: user),
                            ),
                          );
                          if (result == true) {
                            setState(() {});
                          }
                        },
                        icon: Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed: () async {
                          await deletingUserDialog(user.name, user.id);
                          setState(() {});
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Creatingprocess()),
          );
          if (result == true) {
            setState(() {});
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
