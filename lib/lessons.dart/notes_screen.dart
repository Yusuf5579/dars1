import 'package:dars1/provider/notes_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NotesScreen extends StatefulWidget {
  NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My notes'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: Consumer<NotesProvider>(
                builder: (context, provider, child) {
                  return ListView.builder(
                    itemCount: provider.notes.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(
                          provider.notes[index]['title'],
                          style: TextStyle(fontSize: 20),
                        ),
                        subtitle: Text(
                          provider.notes[index]['subTitle'],
                          style: TextStyle(fontSize: 16),
                        ),
                        trailing: Row(
                          spacing: 10,
                          mainAxisSize: .min,
                          children: [
                            IconButton(
                              onPressed: () {
                                provider.maqsadController.text =
                                    provider.notes[index]['title'];
                                provider.topshiriqController.text =
                                    provider.notes[index]['subTitle'];

                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(20),
                                      ),
                                      titlePadding: EdgeInsets.all(20),
                                      actionsPadding: .only(
                                        right: 35,
                                        bottom: 20,
                                      ),
                                      title: Column(
                                        children: [
                                          TextField(
                                            controller:
                                                provider.maqsadController,
                                            decoration: InputDecoration(
                                              label: Text(
                                                'goal',
                                                style: TextStyle(
                                                  color: const Color.fromARGB(
                                                    255,
                                                    136,
                                                    136,
                                                    136,
                                                  ),
                                                ),
                                              ),

                                              enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 20),
                                          TextField(
                                            controller:
                                                provider.topshiriqController,
                                            decoration: InputDecoration(
                                              label: Text(
                                                'the thing I should do',
                                                style: TextStyle(
                                                  color: const Color.fromARGB(
                                                    255,
                                                    136,
                                                    136,
                                                    136,
                                                  ),
                                                ),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      actions: [
                                        SizedBox(
                                          height: 40,
                                          width: 100,
                                          child: ElevatedButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: Text('Cencel'),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 40,
                                          width: 100,
                                          child: ElevatedButton(
                                            onPressed: () {
                                              provider.changer(
                                                provider.notes[index]['id'],
                                                {
                                                  'id': provider
                                                      .notes[index]['id'],
                                                  'title': provider
                                                      .maqsadController
                                                      .text,
                                                  'subTitle': provider
                                                      .topshiriqController
                                                      .text,
                                                },
                                              );

                                              Navigator.pop(context);
                                            },
                                            child: Text('Okey'),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              icon: Icon(Icons.edit, size: 29),
                            ),
                            IconButton(
                              onPressed: () {
                                provider.delete(provider.notes[index]['id']);
                              },
                              icon: Icon(Icons.delete, size: 29),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<NotesProvider>().addNote();
        },
        child: Text('Add'),
      ),
    );
  }
}
