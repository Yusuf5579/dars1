import 'package:dars1/lessons.dart/field.dart';
import 'package:dars1/models/atAll_model.dart';
import 'package:dars1/repositories/atAll_repo.dart';
import 'package:flutter/material.dart';

class Httpatall extends StatefulWidget {
  const Httpatall({super.key});
  @override
  State<Httpatall> createState() => _HttpatallState();
}

TextEditingController editController = TextEditingController();

class _HttpatallState extends State<Httpatall> {
  bool isCreating = false;
  String? error;
  bool isCreated = false;
  bool isEditing = false;
  String? error2;
  bool isEdited = false;
  bool isDeleting = false;
  String? error3;
  bool isDeleted = false;

  Future<void> createDevise() async {
    try {
      setState(() {
        isCreating = true;
        error = null;
        isCreated = false;
      });
      await AtallRepo().createDevice(name: 'Redmi', type: 'HayperOs 12');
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

  Future<void> editDevice() async {
    try {
      setState(() {
        isEditing = true;
        error2 = null;
        isEdited = false;
      });
      await AtallRepo().editDevice(
        name: 'Samsung',
        type: 'smartphone',
        deviseId: 3.toString(),
      );
      setState(() {
        isEditing = false;
        isEdited = true;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        isEditing = false;
      });
    }
  }

  Future<void> deleteDevice() async {
    try {
      setState(() {
        isDeleting = true;
        error3 = null;
        isDeleted = false;
      });
      await AtallRepo().deleteDevice(deviseId: 2.toString());
      setState(() {
        isDeleting = false;
        isDeleted = true;
      });
    } catch (e) {
      error3 = e.toString();
      isDeleting = false;
    }
  }

  Future<void> showDeleteDialog(Devices device) async {
  showDialog(
      context: context,
      builder: (context) {
       return AlertDialog(
          title: Text('Delete'),
          content: Text('Are you shure to delete ${device.name} device'),
        );
      
      },
    );
  }

  Future<void> showEditingDialog({
    required String name,
    required Devices devise,
  }) async {
    await showDialog(
      context: context,
      builder: (context) {
       return AlertDialog(
          title: Text('Editing devise: ${devise.name}'),
          content: Padding(
            padding: .symmetric(horizontal: 20),
            child: TextField(
              controller: editController,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                hintText: 'device',
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          actions: [TextButton(onPressed: () {
            
          }, child: Text('Cancel')),TextButton(onPressed: () {
          
          }, child: Text('Edit'),)],
        );
   
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: AtallRepo().getDevice(),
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
                final device = snapshot.data![index];
                return ListTile(
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(device.image),
                  ),
                  title: Text(device.name),
                  subtitle: Text(device.type),
                  trailing: Column(
                    mainAxisSize: .min,
                    children: [
                      IconButton(
                        onPressed: () async {
                          await showEditingDialog(
                            name: editController.toString(),
                            devise: device,
                          );
                          if (isEdited) {
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(SnackBar(content: Text('created')));
                          } else if (error != null) {
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(SnackBar(content: Text(error!)));
                          }
                        },
                        icon: isEditing
                            ? CircularProgressIndicator.adaptive()
                            : Icon(Icons.edit),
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
      floatingActionButton: Padding(
        padding: .only(left: 40),
        child: Row(
          mainAxisAlignment: .center,
          spacing: 20,
          children: [
            FloatingActionButton(
              onPressed: () async {
                await createDevise();
                if (isCreated) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('created')));
                } else if (error != null) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(error!)));
                }
              },
              child: isCreating
                  ? CircularProgressIndicator.adaptive()
                  : Icon(Icons.add),
            ),

            FloatingActionButton(
              onPressed: () async {
                await editDevice();

                if (isEdited) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('edited')));
                } else if (error2 != null) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(error2!)));
                }
              },
              child: isEditing
                  ? CircularProgressIndicator.adaptive()
                  : Icon(Icons.edit),
            ),
            // FloatingActionButton(
            //   onPressed: () async {
            //     await deleteDevice();

            //     if (isDeleted) {
            //       ScaffoldMessenger.of(
            //         context,
            //       ).showSnackBar(SnackBar(content: Text('deleted')));
            //     } else if (error3 != null) {
            //       ScaffoldMessenger.of(
            //         context,
            //       ).showSnackBar(SnackBar(content: Text(error3!)));
            //     }
            //   },
            //   child: isDeleting
            //       ? CircularProgressIndicator.adaptive()
            //       : Icon(Icons.delete),
            // ),
          ],
        ),
      ),
    );
  }
}
