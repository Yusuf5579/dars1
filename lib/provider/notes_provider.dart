import 'package:flutter/cupertino.dart';

class NotesProvider extends ChangeNotifier {
  final TextEditingController maqsadController = TextEditingController();
  final TextEditingController topshiriqController = TextEditingController();
  List<Map<String, dynamic>> notes = [
    {'id': 1, 'title': 'Goal', 'subTitle': 'Exercise'},
  ];
  void addNote() {
    notes.add({
      'id': notes.length + 1,
      'title': 'Goal',
      'subTitle': 'Exercise',
    });
    notifyListeners();
  }

  void changer(int id, Map<String, dynamic> note) {
    for (int i = 0; i < notes.length; i++) {
      if (notes[i]['id']==id) {
       notes[i] = note;
      }
    }
    notifyListeners();
  }
   void delete (int id){
    notes.removeWhere((element) => element['id']==id);
    notifyListeners();
  
   }
}
