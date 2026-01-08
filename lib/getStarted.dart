import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo/login.dart';
import 'package:todo/splash_screen.dart';
class Getstarted extends StatefulWidget {
  const Getstarted({super.key});

  @override
  State<Getstarted> createState() => _GetstartedState();
}

class _GetstartedState extends State<Getstarted> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    islogin();
  }
  islogin() async {
    SharedPreferences sp=await SharedPreferences.getInstance();
    bool islogin = sp.getBool('islogin')??false;
    if(islogin){
      Timer(Duration(seconds: 3),(){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>SplashScreen()));
      });
    }else{
      Timer(Duration(seconds: 3),(){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 100,
            width: 100,
            child: Image(image: AssetImage('assets/top.png'),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(child: Container(
                height: 300,
                  width: double.infinity,
                  child: Lottie.asset('assets/ani.json'),
              ),
              ),
              SizedBox(
                height: 15,
              ),
              Text('Gets things done with todo',style: TextStyle(
                color: Color(0xff02d8e9),fontWeight: FontWeight.bold,fontSize: 20,
              ),
              ),
              SizedBox(
                height: 10,
              ),
              Center(
                child: Text('Organize your daily tasks, stay focused,\nand get things done with a simple\n and smart to-do app.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xff8cffdb),
                  ),
                ),
              ),

            ],
          )
        ],
      ),
    );
  }
}
