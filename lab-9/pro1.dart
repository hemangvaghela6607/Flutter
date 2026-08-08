import 'package:flutter/material.dart';

class pro1Feedback extends StatefulWidget {
  const pro1Feedback({super.key});

  @override
  State<pro1Feedback> createState() => _pro1FeedbackState();
}

class _pro1FeedbackState extends State<pro1Feedback> {

  ElevatedButton button ({child,onpressed,color}){
      return ElevatedButton(onPressed: () {

      }, child: child,
          style: IconButton.styleFrom(
          backgroundColor: color,
          padding: EdgeInsets.all(15),
        shape: CircleBorder()
      )
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lab-9 Feedback UI"),centerTitle: true,backgroundColor: Colors.purple,),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 20,),
              Text("""How would you describe your mood after \n using our product for the first time? """,style: TextStyle(fontSize: 20,fontWeight: FontWeight.w900),),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  button(child:  Icon(Icons.sentiment_satisfied_alt), color: Colors.lightGreen,),  //style: IconButton.styleFrom(backgroundColor: Colors.grey),
                  button(child:  Icon(Icons.sentiment_dissatisfied), color: Colors.blueAccent,),
                  button(child: Icon(Icons.sentiment_dissatisfied_rounded), color: Colors.red,),
                ],
              ),
          SizedBox(height: 20,),
          Text("How would you rate this product"),
          SizedBox(height: 32,),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: () {}, child:Text("1"),style: ElevatedButton.styleFrom(
                shape: CircleBorder(),
                elevation: 5,
              ), ),

              ElevatedButton(onPressed: () {}, child:Text("2"),style: ElevatedButton.styleFrom(
                shape: CircleBorder(),
                elevation: 5,
              ), ),

              ElevatedButton(onPressed: () {}, child:Text("3"),style: ElevatedButton.styleFrom(
                shape: CircleBorder(),
                elevation: 5,
              ),),

              ElevatedButton(onPressed: () {}, child:Text("4"),style: ElevatedButton.styleFrom(
                shape: CircleBorder(),
                elevation: 5,
              ), ),

              ElevatedButton(onPressed: () {}, child:Text("5"),style: ElevatedButton.styleFrom(
                shape: CircleBorder(),
                elevation: 5,
              ), ),
            ],
          ),
              SizedBox(height: 25,),

              Align(child: Text("Your Feedback :",style: TextStyle(fontWeight: FontWeight.bold),),
                alignment: Alignment.topLeft,
              ),

              SizedBox(height: 10,),
              TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(5),),
                  label: Text("Enter you feedback"),
                  hintText: "Feedback",
                ),
                maxLines: 3,
              ),

              SizedBox(height: 50,),

              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Feedback submitted successfully!"),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                child: Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}