import 'package:evently_app/features/authentication/logine/login_screen.dart';
import 'package:evently_app/features/create_evently/create_event.dart';
import 'package:evently_app/features/main_layout/main_layout.dart';
import 'package:flutter/cupertino.dart';

import '../features/authentication/register/register_screen.dart';

class RoutesManager{
  static const String register = "/register";
  static const String login = "/login";
  static const String mainLayout = "/mainLayout";
  static const String createEvent = "/createEvent";

  static Route? getRoute(RouteSettings settings){
    switch(settings.name){
      case register: {
        return CupertinoPageRoute(builder: (context) => RegisterScreen(),);
      }
      case login: {
        return CupertinoPageRoute(builder: (context) => LoginScreen(),);
      }
      case mainLayout: {
        return CupertinoPageRoute(builder: (context)=> MainLayout() );
      }
      case createEvent:{
        return CupertinoPageRoute(builder: (context)=> CreateEvent());
      }
    }
  }
}