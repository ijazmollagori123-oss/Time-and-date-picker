import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
class datetime_1 extends StatefulWidget {
  const datetime_1({super.key});

  @override
  State<datetime_1> createState() => _datetime_1State();
}

class _datetime_1State extends State<datetime_1> {
  DateTime selectedDate=DateTime.now();
  TimeOfDay? selectedTime;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
        title: Text('Date Time Picker'),
        centerTitle: true,
        actions: [Icon(Icons.watch_later_outlined),
        Icon(Icons.notifications_none)],
        backgroundColor: CupertinoColors.systemBlue,
        foregroundColor: Colors.white,
        
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(

          children: [
            Text('Create a Post',style: TextStyle(fontSize: 15,),),
Row(children: [
            Text('Title',textAlign:TextAlign.start,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22,color: Colors.red),),
          ],),
            SizedBox(height: 10,),
            TextField(
              decoration: InputDecoration(

                hint: Text('Title',style: TextStyle(fontSize: 18)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )


                )
              ),
            SizedBox(height: 20,),
            TextField(
                decoration: InputDecoration(

                    hint: Text('Description',style: TextStyle(fontSize: 18)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)
                    )


                )
            ),
            SizedBox(height: 20,),
            TextField(
                decoration: InputDecoration(

                    hint: Text('Author Name',style: TextStyle(fontSize: 18)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)
                    )


                )
            ),
            SizedBox(height: 20,),
         Text(DateFormat.yMMMMEEEEd().format(selectedDate),style: TextStyle(fontSize: 23,fontWeight: FontWeight.bold,color: Colors.red),),
            SizedBox(height: 20,),
            ElevatedButton(

                onPressed: (
                    ) {
                  showDatePicker(
                      context: context,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2035))
                      .then((value) {
                    setState(() {
                      selectedDate = value!;
                    });
                  });


                },
              child:Text( 'set Date',style: TextStyle(fontSize: 20),),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
                minimumSize: Size(200, 40),
              shape: RoundedRectangleBorder(

                borderRadius: BorderRadiusGeometry.circular(5),

              )
            ),),
            SizedBox(height: 20,),
            selectedTime!=null?
            Text(selectedTime!.format(context).toString(),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 23,color: Colors.red),
            ):
                Text('No time is selected'),
            SizedBox(height: 20,),
            ElevatedButton(

              onPressed: (
                  ) {
              showTimePicker(context: context, initialTime: TimeOfDay.now())
                    .then((gal) {
                  setState(() {
                    selectedTime  = gal;
                  });
                });


              },
              child:Text( 'set Time',style: TextStyle(fontSize: 20),),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  minimumSize: Size(200, 40),
                  shape: RoundedRectangleBorder(

                    borderRadius: BorderRadiusGeometry.circular(5),

                  )
              ),),
            SizedBox(height: 20,),

            ElevatedButton(style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              minimumSize: Size(200, 40),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(5),
              )
            ),
                onPressed: (
                    ){

              showDialog(context: context,
                  builder: (BuilderContext){
                return Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: AlertDialog(

                    title: Center(
                      child: Text(
                        'Done',style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold),
                      ),
                    ),
                    content: Text('Posted SUCCESSFULLY',textAlign: TextAlign.center,),
                    actions: [
                      TextButton(onPressed: (

                          ){
                        Navigator.pop(context);
                      }, child: Text('BACK')),
                      TextButton(onPressed: (){
                        Navigator.pop(context);
                      }, child: Text('OK'))
                    ],

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                      side: BorderSide(
                        color: Colors.lightBlueAccent,
                        width: 2,
                      ),

                  ),

                  )
                );
                  },
              );
                },
                child: Text('Post',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),))

          ],

        ),
      ),
    );
  }
}
