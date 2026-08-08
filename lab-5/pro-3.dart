import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class validate extends StatefulWidget {
  const validate({super.key});

  @override
  State<validate> createState() => _validateState();
}

class _validateState extends State<validate> {
  TextEditingController Email =TextEditingController();
  TextEditingController Password=TextEditingController();
  GlobalKey<FormState> formkey=GlobalKey();

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login screen"),backgroundColor: Colors.blue,),
      body: Form(
        key: formkey,
        child: Container(
          color: Colors.tealAccent,
          child: Center(
            child: Container(
              height: 300,
              width: 400,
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
                      obscureText: true,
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
                          suffixIcon: Icon(Icons.remove_red_eye),
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  Center(
                    child: ElevatedButton(onPressed: () {
                          if(formkey.currentState!.validate()){
                            print(Email.text);
                            print(Password.text);
                            Email.clear();
                            Password.clear();
                          }
                    }, child: Text("Login")),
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