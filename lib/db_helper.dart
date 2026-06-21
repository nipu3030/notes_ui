import 'dart:io';

import 'package:notes_ui/note_model.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper{
 // private constructor  (No One Can Going To Create its Instance),
  DBHelper._();

  static DBHelper getInstance() => DBHelper._();

  Database? mDb;
 static const String DB_NAME = 'noteDB.db';
 static const String TABLE_NAME = 'note';
 static const String COLUMN_ID = 'note_id';
 static const String COLUMN_TITLE = 'note_title';
 static const String COLUMN_DESC = 'note_desc';
 static const String COLUMN_CREATED_AT = 'note_created_at';


  Future<Database> initDB() async {
    mDb ??= await openDB();
    return mDb!;
  }


  Future<Database> openDB() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path,DB_NAME);

    return await openDatabase(dbPath,version: 1,onCreate: (db,version){
      db.execute('create table $TABLE_NAME ( $COLUMN_ID integer primary key autoincrement, $COLUMN_TITLE text,$COLUMN_DESC text,$COLUMN_CREATED_AT text) ');
    });
  }

  //queries

  Future<bool> insetNote({required NoteModel newNote}) async {
    Database db = await initDB();
    int rowsEffected = await db.insert(TABLE_NAME, newNote.toMap());
    return rowsEffected>0;
  }


  Future<List<NoteModel>> fetchNote() async {
    Database db = await initDB();
    List<Map<String, dynamic>> mNotes = await db.query(TABLE_NAME);
    List<NoteModel> allNotes = [];

    for (int i = 0; i < mNotes.length; i++) {
      NoteModel noteModel = NoteModel.fromMap(mNotes[i]);
      allNotes.add(noteModel);
    }
    return allNotes;
  }


  Future<bool> updateNote({required NoteModel newNote}) async {
    Database db = await initDB();
    int rowEffected = await db.update(TABLE_NAME, newNote.toMap());
    return rowEffected>0;
  }

  Future<bool> deleteNote({required int id})async {
    Database db = await initDB();
    int rowsEffected = await db.delete(TABLE_NAME,where: '$COLUMN_ID = ?',whereArgs: ['$id']);
    return rowsEffected>0;
  }




}