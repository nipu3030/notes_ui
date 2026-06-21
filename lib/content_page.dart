import 'package:flutter/material.dart';
import 'package:notes_ui/app_routes.dart';
import 'package:notes_ui/db_helper.dart';
import 'package:notes_ui/editing_page.dart';
import 'package:notes_ui/note_model.dart';
import 'package:notes_ui/note_provider.dart';

class ContentPage extends StatelessWidget{

  @override
  Widget build(context){
    NoteModel currentNote = ModalRoute.of(context)!.settings.arguments as NoteModel;
    return Scaffold(
      backgroundColor: Color(0xff252525),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xff252525),
        centerTitle: false,
        titleSpacing: 20,
        title: InkWell(
          onTap: (){
            Navigator.pop(context);
          },
          child: Container(
            decoration: BoxDecoration(
                color: Color(0xff3B3B3B),
              borderRadius: BorderRadius.circular(11)
            ),
            height: 50,
            width: 50,
            padding: EdgeInsets.all(11),
            child: Center(child: Icon(Icons.arrow_back_ios,size: 20,fontWeight: FontWeight.bold,color: Color(0xffffffff),),),
          ),
        ),
        actionsPadding: EdgeInsets.only(right: 25),
        actions: [
          InkWell(
            onTap: (){
              // Navigator.pushNamed(context, AppRoutes.ROUTE_EDIT);
              Navigator.push(context, MaterialPageRoute(builder: (context)=> EditingPage(isUpdate: true)));
            },
            child: Container(
              decoration: BoxDecoration(
                  color: Color(0xff3B3B3B),
                  borderRadius: BorderRadius.circular(11)
              ),
              height: 50,
              width: 50,
              child: Center(child: Icon(Icons.edit,size: 26,fontWeight: FontWeight.bold,color: Color(0xffffffff),),),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 30,left: 16,right: 16),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(currentNote.title,style:  TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.white),),
              // Text('''Beautiful weather app Ul concepts we wish existed''',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.white),),
             SizedBox(height: 15,),
              Text(currentNote.desc,style: TextStyle(fontSize: 21,color: Colors.white),)
          
            ],
          ),
        ),
      ),
    );
  }
}