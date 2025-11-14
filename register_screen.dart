import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottie/lottie.dart';
import 'loading_animation.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  var formkey = GlobalKey<FormState>();
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = true;

  @override
  void initState() {
    super.initState();
    // userNameController.addListener(() {listener: (context); });
    emailController.addListener(() {setState(() {});});
    userNameController.addListener(() {setState(() {});});
    passwordController.addListener(() { setState(() {});});
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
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
                'Register',
                style: TextStyle(
                    fontSize: 30,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                ),
              ),

              Text(
                'Enter username and password to register',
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
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: 'Enter Email',
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.black, width: 2)
                    ),
                    prefixIcon: Icon(Icons.email),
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
                      register();

                      final form = formkey.currentState;
                      if(form!.validate()) {
                        final email = emailController.text;
                        final password = passwordController.text;
                        final userName = userNameController.text;
                      }
                    },
                    child: Text('Register')
                ),
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[800],
                        fontWeight: FontWeight.bold
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Signin',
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

  void register() {
    if(userNameController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: "Username is required",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );
    } else if(emailController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: "Email is required",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );
    } else if(passwordController.text.isEmpty) {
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
      var userName = emailController.text.trim();
      var password = passwordController.text.trim();

      FirebaseAuth.instance.createUserWithEmailAndPassword(email: userName, password: password)
          .then((onValue){
        var user = onValue.user;
        if(user?.uid != null) {
          var uid = user?.uid;
          addUser(uid.toString());
        }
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

  void addUser(String uid) {
    Map<String, dynamic> userData = {
      'name': userNameController.text,
      'email': emailController.text,
      'password': passwordController.text,
      'uid': uid,
    };

    FirebaseFirestore.instance.collection('users').doc(uid).set(userData).then((onValue) {
      Fluttertoast.showToast(
          msg: 'Registration Successful',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0
      );

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
    }).catchError((onError){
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
