import 'package:flutter/material.dart';
import 'package:notes_ui/app_routes.dart';
import 'package:notes_ui/db_helper.dart';
import 'package:notes_ui/note_model.dart';
import 'package:notes_ui/note_provider.dart';
import 'package:provider/provider.dart';

class EditingPage extends StatelessWidget {
  DBHelper? dbHelper;
  bool isUpdate = false;

  EditingPage({this.dbHelper,required this.isUpdate});

  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();


  @override
  Widget build(context) {

    NoteModel? noteModel = ModalRoute.of(context)!.settings.arguments as NoteModel?;
    if(noteModel!=null){
      titleController.text = noteModel.title;
      descController.text = noteModel.desc;
    }

    return Scaffold(
      backgroundColor: Color(0xff252525),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        titleSpacing: 20,
        backgroundColor: Color(0xff252525),
        title: InkWell(
          borderRadius: BorderRadius.circular(11),
          onTap: () {
            Navigator.pop(context);
          },
          child: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: Color(0xff3B3B3B),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Center(
              child: Icon(
                Icons.arrow_back_ios,
                size: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        actionsPadding: EdgeInsets.only(right: 30),
        actions: [
          InkWell(
            borderRadius: BorderRadius.circular(11),
            onTap: () async {
             noteModel!=null ? context.read<NoteProvider>().updateNote(newNote: NoteModel(title: titleController.text,
                 desc: descController.text,
                 createdAt: DateTime.now().microsecondsSinceEpoch)) :
              context.read<NoteProvider>().insertNote(
              newNote: NoteModel(
              title: titleController.text,
              desc: descController.text,
              createdAt: DateTime.now().microsecondsSinceEpoch,
              ),
              );
              Navigator.pop(context);
            },
            child: Container(
              height: 50,
              width: 100,
              decoration: BoxDecoration(
                color: Color(0xff3B3B3B),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Center(
                child: Text(
                  noteModel!=null ? 'Update' : 'Save',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 30, left: 20, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              style: TextStyle(
                fontSize: 35,
                color: Color(0xffffffff),
                fontWeight: FontWeight.bold
              ),
              controller: titleController,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderSide: BorderSide.none),
                hintText: ' Title',
                alignLabelWithHint: false,
                hintStyle: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              style: TextStyle(
                fontWeight: FontWeight.w400,
                color: Color(0xffffffff),
                fontSize: 25
              ),
              controller: descController,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderSide: BorderSide.none),
                hintText: 'Type Something',
                hintStyle: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
