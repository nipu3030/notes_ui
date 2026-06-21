import 'package:flutter/material.dart';
import 'package:notes_ui/app_routes.dart';
import 'package:notes_ui/note_model.dart';
import 'package:notes_ui/note_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget{
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    super.initState();
    context.read<NoteProvider>().fetchIntialNote();
  }
  
  @override
  Widget build(context){
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 30,
        centerTitle: false,
        backgroundColor: Color(0xff252525),
        title: Text('Notes',style: TextStyle(fontSize: 35,color: Colors.white),),
        actionsPadding: EdgeInsets.only(right: 29),
        actions: [
          InkWell(
            onTap: (){
             Navigator.pushNamed(context, AppRoutes.ROUTE_SEARCH);
            },
            child: Container(
              decoration: BoxDecoration(
                  color: Color(0xff3B3B3B),
                borderRadius: BorderRadius.circular(10)
              ),
              width: 50,
              height: 50,
              child: Center(child: Icon(Icons.search,size: 33,color: Colors.white,fontWeight: FontWeight.w900,),),
            ),
          )
        ],
      ),
      backgroundColor: Color(0xff252525),
      body: Consumer<NoteProvider>(builder: (_,provider,_){
       List<NoteModel> note = provider.getNote();
       return note.isNotEmpty ? GridView.builder(padding: EdgeInsets.only(top: 30,left: 20,right: 20),gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,mainAxisSpacing: 13,crossAxisSpacing: 15),
           itemCount: note.length,
           itemBuilder: (_,index){
             return InkWell(
               onTap: (){
                 Navigator.pushNamed(context, AppRoutes.ROUTE_CONTENT,arguments: note[index]);
               },
               child: Container(
                 decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(10),
                     color: Color(0xffffffff).withAlpha(100),
                 ),
                 padding: EdgeInsets.all(10),
                 width: 200,
                 height: 100,
                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Expanded(child: Text(note[index].title,style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold,overflow: TextOverflow.ellipsis),maxLines: 5,)),
                     SizedBox(height: 5,),
                     Text(note[index].desc,style: TextStyle(color: Colors.white),),
                     Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         IconButton(onPressed: (){
                           Navigator.pushNamed(context, AppRoutes.ROUTE_EDIT,arguments: note[index]);
                         },
                             icon: Icon(Icons.edit,color: Colors.green,)),
                         IconButton(onPressed: (){
                           context.read<NoteProvider>().deleteNote(id: note[index].id!);
                         },
                             icon: Icon(Icons.delete,color: Colors.red,))
                       ],
                     )
                   ],
                 ),
               ),
             );
           }) : Center(child: Text('No Note Yet',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: Color(0xffffffff)),),);
      }
      ),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(right: 15),
        child: FloatingActionButton(onPressed: (){
          Navigator.pushNamed(context, AppRoutes.ROUTE_EDIT,);
        },
          elevation: 5,
          backgroundColor: Color(0xff252525),
          child: Icon(Icons.add,size: 40,color: Colors.white,),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        ),
      ),

    );
  }
}