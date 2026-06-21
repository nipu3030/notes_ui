import 'package:notes_ui/db_helper.dart';

class NoteModel {
  int? id;
  String title;
  String desc;
  int createdAt;

  NoteModel({
    this.id,
    required this.title,
    required this.desc,
    required this.createdAt
});

  //fromMapToModel(Fetch)
  factory NoteModel.fromMap(Map<String,dynamic> map){
     return NoteModel(
         id: map[DBHelper.COLUMN_ID],
         title: map[DBHelper.COLUMN_TITLE],
         desc: map[DBHelper.COLUMN_DESC],
         createdAt: int.parse(map[DBHelper.COLUMN_CREATED_AT])
     );
   }
  //fromModelToMap (insert,update,delete)
  Map<String,dynamic> toMap(){
    return {
      DBHelper.COLUMN_TITLE : title,
      DBHelper.COLUMN_DESC : desc,
      DBHelper.COLUMN_CREATED_AT : createdAt.toString()
    };
  }

}