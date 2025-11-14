import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottie/lottie.dart';
import 'package:pokepedia/screens/register_screen.dart';
import 'loading_animation.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LogininScreenState();
}

class _LogininScreenState extends State<LoginScreen> {

  var formkey = GlobalKey<FormState>();
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = true;

  @override
  void initState() {
    super.initState();
    // userNameController.addListener(() {listener: (context); });
    userNameController.addListener(() {setState(() {});});
    passwordController.addListener(() { setState(() {});});
  }

  @override
  void dispose() {
    super.dispose();
    userNameController.dispose();
    passwordController.dispose();
    // userNameController.removeListener(() {listener: (context); });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Form(
        key: formkey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Lottie.asset(
                'assets/lotti_animation.json',
                width: width,
                height: width,
                fit: BoxFit.fill,
              ),
              SizedBox(height: 10,),
              Text(
                'Sing In',
                style: TextStyle(
                    fontSize: 30,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                ),
              ),

              Text(
                'Enter username and password to sing-in',
                style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[800],
                    fontWeight: FontWeight.bold
                ),
              ),

              Padding(
                padding: EdgeInsets.all(10),
                child: TextFormField(
                  controller: userNameController,
                  decoration: InputDecoration(
                      hintText: 'Enter Username',
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.black, width: 2)
                      ),
                      prefixIcon: Icon(Icons.person),
                      suffixIcon: userNameController.text.isEmpty? SizedBox(): IconButton(onPressed: (){userNameController.clear();}, icon: Icon(Icons.close, color: Colors.black,))
                  ),
                  style: TextStyle(
                      color: Colors.black
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.all(10),
                child: TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(
                      hintText: 'Enter Password',
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.black, width: 2)
                      ),
                      prefixIcon: Icon(Icons.password),
                      suffixIcon: IconButton(onPressed: (){
                        isPasswordVisible = !isPasswordVisible;
                        setState(() {});
                        print(isPasswordVisible);
                      }, icon: Icon(Icons.remove_red_eye, color: Colors.black,))
                  ),
                  style: TextStyle(
                      color: Colors.black
                  ),
                  obscureText: isPasswordVisible,
                ),
              ),
              SizedBox(height: 20,),
              Padding(
                padding: EdgeInsets.all(10),
                child: LoadingAnimatedButton(
                    onTap: () {
                      login();

                      final form = formkey.currentState;
                      if(form!.validate()) {
                        final email = userNameController.text;
                        final password = passwordController.text;
                      }
                    },
                    child: Text('Login')
                ),
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Don\'t have an account? ',
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[800],
                        fontWeight: FontWeight.bold
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen()));
                    },
                    child: Text(
                      'Signup',
                      style: TextStyle(
                          fontSize: 16,
                          color: Colors.blue[800],
                          fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  void login() {
    if(passwordController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: "Password is required",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );
    } else {
      var userName = userNameController.text.trim();
      var password = passwordController.text.trim();

      FirebaseAuth.instance.signInWithEmailAndPassword(email: userName, password: password)
          .then((onValue){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
      })
          .catchError((onError){
        Fluttertoast.showToast(
            msg: '$onError',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0
        );
      });
    }
  }
}
