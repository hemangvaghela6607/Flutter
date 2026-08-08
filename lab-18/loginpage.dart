import 'package:flutter/material.dart';
import '../lab-17/MyDataBase.dart';
import '../lab-17/StudentModelClass.dart';
import '../lab-17/studentRegisterFrom.dart';
import '../lab-19/Homepage.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final formKey = GlobalKey<FormState>();
  bool passtog = true;
  TextEditingController _username = TextEditingController();
  TextEditingController _password = TextEditingController();
  void login() async {
    if (formKey.currentState!.validate()) {
      String username = _username.text;
      String password = _password.text;
      Student? student = await Helper.instance.getStudentByName(username);
      if (student != null && student.Password == password) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) =>Home(),
          ),
        );
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Logged In Successfully')));
      }
      else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Invalid username or password')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Center(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _username,
                decoration: InputDecoration(labelText: 'Username'),
              ),
              TextFormField(
                controller: _password,
                obscureText: passtog,
                decoration: InputDecoration(
                  labelText: 'Password',
                  suffixIcon: IconButton(
                    icon: Icon(
                      passtog ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        passtog = !passtog;
                      });
                    },
                  ),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: () => login(), child: Text('Login')),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AddStudentScreen()),
                  );
                },
                child: Text('Dont have an account? Sign Up'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
