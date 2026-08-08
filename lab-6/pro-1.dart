import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class validate extends StatefulWidget {
  const validate({super.key});

  @override
  State<validate> createState() => _validateState();
}

class _validateState extends State<validate> {
  bool passwordV=true;
  TextEditingController Email =TextEditingController();
  TextEditingController Password=TextEditingController();
  GlobalKey<FormState> formkey=GlobalKey();

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login screen For password visibility icon"),backgroundColor: Colors.blue,),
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