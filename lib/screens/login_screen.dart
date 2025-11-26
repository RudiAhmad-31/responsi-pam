import 'package:flutter/material.dart';
import 'package:responsi_mobile/screens/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';

class LoginPage extends StatefulWidget {
@override
  _LoginPageState createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {

  final username_controller = TextEditingController();
  final password_controller = TextEditingController();
  late SharedPreferences logindata;
  late bool newuser;
@override
  void initState() {
    super.initState();
    check_if_already_login();
  }
  void check_if_already_login() async {
    logindata = await SharedPreferences.getInstance();
    newuser = (logindata.getBool('login') ?? true);
    print(newuser);
    if (newuser == false) {
    Navigator.pushReplacement(
    context, new MaterialPageRoute(builder: (context) => HomePage()));
    }
  }
@override
  void dispose() {
  username_controller.dispose();
  password_controller.dispose();
  super.dispose();
  }
@override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text("Login Dulu", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: TextField(
                controller: username_controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Username',
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: TextField(
                controller: password_controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Password',
                ),
              ),
            ),
            ElevatedButton(
              child: Text("Login"),
              onPressed: () {
                print(username_controller.text);
                print(password_controller.text);
                logindata.setBool('login', false);
                logindata.setString('username', username_controller.text);
                Navigator.pushReplacement(
                    context, new MaterialPageRoute(builder: (context) => HomePage()));
              },
            )
          ]
        ),
      ),
    );
  }
}


