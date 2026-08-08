import 'package:flutter/material.dart';
class Music extends StatefulWidget {
  const Music({super.key});

  @override
  State<Music> createState() => _MusicState();
}

class _MusicState extends State<Music> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Music Card"),backgroundColor: Colors.purple,centerTitle: true,
        ),
        body: Center(
          child: Container(
            height: 150,
            width: 400,
            child: Card(
              elevation: 10,
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.album,size: 75,),
                      Column(
                          children: [
                            Text("Name",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                            Text("Author",style: TextStyle(fontSize: 15,color: Colors.grey),),
                          ]
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                  LinearProgressIndicator(value: 0.5,color: Colors.blue,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(onPressed: (){}, icon: Icon(Icons.skip_previous)),
                      IconButton(onPressed: (){}, icon: Icon(Icons.play_arrow)),
                      IconButton(onPressed: (){}, icon: Icon(Icons.skip_next)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}