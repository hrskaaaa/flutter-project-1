import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Person {
  double _height;
  String _eyeColor;
  int _age;

  Person({required double height, required String eyeColor, required int age})
    : _height = height,
      _eyeColor = eyeColor,
      _age = age;

  double get height => _height;
  String get eyeColor => _eyeColor;
  int get age => _age;

  set height(double val) {
    if (val > 0) {
      _height = val;
    }
  }

  set eyeColor(String val) {
    if (val.isNotEmpty) {
      _eyeColor = val;
    }
  }

  set age(int val) {
    if (val > 0) {
      _age = val;
    }
  }
}

class User extends Person {
  String _name;
  String _surname;
  String _email;

  User({
    required String name,
    required String surname,
    required String email,
    required double height,
    required String eyeColor,
    required int age,
  }) : _name = name,
       _surname = surname,
       _email = email,
       super(height: height, eyeColor: eyeColor, age: age);

  String get name => _name;
  String get surname => _surname;
  String get email => _email;

  set name(String val) {
    if (val.isNotEmpty) {
      _name = val;
    }
  }

  set surname(String val) {
    if (val.isNotEmpty) {
      _surname = val;
    }
  }

  set email(String val) {
    if (val.contains('@')) {
      _email = val;
    }
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 58, 183, 171),
        ),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final User user = User(
    name: 'Yuliia',
    surname: 'Hurska',
    email: 'yuliahrska07@gmail.com',
    height: 175,
    eyeColor: 'blue',
    age: 21,
  );

  void _increaseAge() {
    setState(() {
      user.age = user.age + 1;
    });
  }

  void _decreaseAge() {
    setState(() {
      user.age = user.age - 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('${user.name} ${user.surname}'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('Email: ${user.email}'),
            Text('Age: ${user.age}'),
            Text('Height: ${user.height} cm'),
            Text('Eyes color: ${user.eyeColor}'),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: _increaseAge, child: const Text('+')),
                const SizedBox(width: 20),
                ElevatedButton(onPressed: _decreaseAge, child: const Text('-')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
