import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
enum Gender{Male,Female}
class regi extends StatefulWidget {
  const regi({super.key});

  @override
  State<regi> createState() => _regiState();
}

class _regiState extends State<regi> {
  @override
    bool passwordV=true;
    TextEditingController Email =TextEditingController();
    TextEditingController Password=TextEditingController();
    GlobalKey<FormState> formkey=GlobalKey();

    List<String> city =["Rajkot","Morbi","Dhoraji"];
    String? selectcity;
    Gender? SelectGender;
    Map<String,  bool> hobbies =
    {
      "Runing":false,
      "Sport":false,
      "Swimming" : false,
    };

    
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(title: Text("Register screen"),backgroundColor: Colors.blue,),
        body: Form(
          key: formkey,
          child: Container(
            color: Colors.tealAccent,
            child: Center(
              child: Container(
                height: 500,
                width: 350,
                child: Column(
                  children: [
                    // SizedBox(height: 20,),
                    Center(
                      child: TextFormField(
                        controller: Email,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Please enter your email";
                          }
                          if (!RegExp(r'^[\w.]+@[\w]+\.[\w]{2,4}$').hasMatch(value)) {
                            return "Please enter a valid email ";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          label: Text("Email"),
                          hint: Text("Email"),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20)
                          ),
                          prefixIcon: Icon(Icons.mail_outline),
                        ),
                      ),
                    ),


                    SizedBox(height: 25,),
                    Center(
                      child: TextFormField(
                        obscureText: passwordV,
                        controller: Password,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Please enter your Password";
                          }
                          if (value.length < 6) {
                            return "Please enter a 6 digit Password";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          label: Text("password"),
                          hint: Text("password"),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20)
                          ),
                          prefixIcon: Icon(Icons.password_outlined),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                passwordV = !passwordV;
                              });
                            },
                            icon: Icon(passwordV ? Icons.visibility_off : Icons.visibility),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 25,),
                    //CheckBox
                    Center(
                      child: Container(
                        child: DropdownButtonFormField(
                          decoration: InputDecoration(
                            label: Text("select city"),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            )
                          ),
                            value: selectcity,
                            items: city.map((city){
                              return  DropdownMenuItem(value:city,child: Text(city));
                        }).toList(),
                            onChanged: (value){
                              setState(() {
                                 selectcity=value;
                              });
                            },
                          validator: (value)=>value==null?"Plese Select City":null
                            ),

                      ),
                    ),

                    SizedBox(height: 20,),
                    //redio
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text("Select Gender:",
                          style: TextStyle(fontWeight: FontWeight.normal)),
                    ),
                    Row(
                      children: [
                        Radio<Gender>(value: Gender.Male,
                            groupValue: SelectGender,
                            onChanged: (val){
                                setState(() {
                                  SelectGender=val!;
                                });
                            }),
                        Text("Male"),
                        Radio<Gender>(value: Gender.Female,
                            groupValue: SelectGender,
                            onChanged: (val){
                              setState(() {
                                SelectGender=val!;
                              });
                            }),
                        Text("Female"),
                      ],
                    ),

                    SizedBox(height: 20,),
                    //check Boxx
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text("Hobbies:",
                          style: TextStyle(fontWeight: FontWeight.normal)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: Wrap(
                        children:
                        hobbies.entries.map((entry) {
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Checkbox(
                                value: entry.value,
                                onChanged: (bool? newValue) {
                                  setState(() {
                                    hobbies[entry.key] = newValue ?? false;
                                  });
                                },
                              ),
                              Text(entry.key),
                            ],
                          );
                        }).toList(),
                      ),
                    ),

                    SizedBox(height: 30,),
                    Center(
                      child: ElevatedButton(onPressed: () {
                        if(formkey.currentState!.validate()){
                          print(Email.text);
                          print(Password.text);
                          print(selectcity);
                          print(SelectGender);
                          print(hobbies);
                          Email.clear();
                          Password.clear();
                        }
                      }, child: Text("Register")),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }
}
