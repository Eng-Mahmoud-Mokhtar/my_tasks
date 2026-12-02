import 'package:flutter/material.dart';
import '../screens/home_screen.dart';

class TodoApp extends StatefulWidget {
const TodoApp({super.key});

@override
State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
ThemeMode _themeMode = ThemeMode.light;

void _toggleTheme() {
setState(() {
_themeMode = _themeMode == ThemeMode.light
? ThemeMode.dark
    : ThemeMode.light;
});
}

@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'My Tasks',

themeMode: _themeMode,

theme: ThemeData(
useMaterial3: true,
colorScheme: ColorScheme.fromSeed(
seedColor: const Color(0xFF635BFF),
brightness: Brightness.light,
),
scaffoldBackgroundColor: const Color(0xFFF5F7FB),
),

darkTheme: ThemeData(
useMaterial3: true,
colorScheme: ColorScheme.fromSeed(
seedColor: const Color(0xFF635BFF),
brightness: Brightness.dark,
),
scaffoldBackgroundColor: const Color(0xFF101114),
),

home: HomeScreen(
themeMode: _themeMode,
onThemeToggle: _toggleTheme,
),
);
}
}
