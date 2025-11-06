import 'package:flutter/material.dart';
import 'package:to_do_list/features/splash.dart';
import 'package:to_do_list/features/lets_start.dart';
import 'package:to_do_list/features/register.dart';
import 'package:to_do_list/features/login.dart';
import 'package:to_do_list/features/home.dart';
import 'package:to_do_list/features/todayTasks.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const Splash(),
        '/lets_start': (context) => const LetsStart(),
        '/register': (context) => const Register(),
        '/login': (context) => const Login(),
        '/home': (context) => const Home(),
        '/todayTasks': (context) => const TodayTasks(),
      },
    );
  }
}

/*
import 'package:flutter/material.dart';
import 'package:to_do_list/core/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:to_do_list/features/splash.dart';

void main() {
  runApp(const ToDoApp());
}

class ToDoApp extends StatelessWidget {
  const ToDoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), 
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            scaffoldBackgroundColor: palette.background,
          ),
          home: child,
        );
      },
      child: const Splash(),
    );
  }
}*/
