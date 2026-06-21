import 'package:flutter/material.dart';
import 'package:notes_ui/db_helper.dart';
import 'package:notes_ui/note_model.dart';

class NoteProvider extends ChangeNotifier{
  DBHelper dbHelper;
  NoteProvider({required this.dbHelper});

 List<NoteModel> _mData = [];

 List<NoteModel> getNote() => _mData;

 //events
//insert
 insertNote({required NoteModel newNote}) async {
   bool isAdded = await dbHelper.insetNote(newNote: newNote);
   if(isAdded){
     fetchIntialNote();
   }
 }

 fetchIntialNote() async {
   _mData = await dbHelper.fetchNote();
   notifyListeners();
 }

updateNote({required NoteModel newNote}) async {
   bool isUpdated = await dbHelper.updateNote(newNote: newNote);
   if(isUpdated){
     fetchIntialNote();
   }
}

 //delete
 deleteNote({required int id})async{
  bool isDeleted = await dbHelper.deleteNote(id: id);
  if(isDeleted){
    fetchIntialNote();
  }
 }

}