import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget{
  @override
  Widget build(context){
    return Scaffold(
      backgroundColor: Color(0xff252525),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xff252525),
          centerTitle: false,
          titleSpacing: 5,
          title: InkWell(
            onTap: (){
              Navigator.pop(context);
            },
            child: Container(
                  decoration: BoxDecoration(
                  color: Color(0xff3B3B3B),
            borderRadius: BorderRadius.circular(10)
                ),
                width: 50,
                height: 50,
                child: Center(child: Icon(Icons.arrow_back_ios,size: 33,color: Colors.white,fontWeight: FontWeight.w900,),),
                ),
          ),
        ),
      );
  }
}