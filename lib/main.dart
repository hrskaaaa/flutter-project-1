import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// mixin
mixin Logger {
  void log(String message) {
    debugPrint('[LOG] $message');
  }
}

class Person with Logger {
  double _height;
  String _eyeColor;
  int _age;

  // constructor initialization and assert
  Person({required double height, required String eyeColor, required int age})
    : assert(height > 0, 'Height must be positive'),
      assert(age > 0, 'Age must be positive'),
      _height = height,
      _eyeColor = eyeColor,
      _age = age {
    log('Person created');
  }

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

  // factory constructor and ??
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      name: map['name'] ?? 'Unknown',
      surname: map['surname'] ?? 'Unknown',
      email: map['email'] ?? 'no@email.com',
      height: map['height'] ?? 170,
      eyeColor: map['eyeColor'] ?? 'brown',
      age: map['age'] ?? 18,
    );
  }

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

// Function with default parameter
String getFullName(String name, String surname, {String separator = ' '}) {
  return '$name$separator$surname';
}

// Closure
Function ageChangeCounter() {
  int count = 0;

  return () {
    count++;
    return count;
  };
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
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

  // collections
  final List<User> users = [];

  // closure
  late final Function counter;

  // ??=
  String? city;

  @override
  void initState() {
    super.initState();

    city ??= 'Lviv'; // syntactic sugar demonstration

    users.add(user);

    // User with missing data to demonstrate ?? operator
    final User incompleteUser = User.fromMap({
      'name': 'Guest',
      // surname, email, height, age are missing
      'eyeColor': 'brown',
    });

    users.add(incompleteUser);

    // lambda functions + collections demonstration
    final ages = users.map((u) => u.age).toList();
    final emails = users.map((u) => u.email).toSet();

    debugPrint('Ages: $ages'); // e.g., [21, 18]
    debugPrint('Emails: $emails');

    counter = ageChangeCounter();
  }

  void _increaseAge() {
    setState(() {
      user.age++;
      debugPrint('Age changed ${counter()} times');
    });
  }

  void _decreaseAge() {
    setState(() {
      user.age--;
      debugPrint('Age changed ${counter()} times');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(getFullName(user.name, user.surname)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('City: $city', style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 20),

              // buttons to change main user's age
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: _increaseAge,
                    child: const Text('+'),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: _decreaseAge,
                    child: const Text('-'),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // List of all users
              const Text(
                'All Users:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 10),

              ...users.map(
                (u) => Card(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  child: ListTile(
                    title: Text(getFullName(u.name, u.surname)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Email: ${u.email}'),
                        Text('Age: ${u.age}'),
                        Text('Height: ${u.height} cm'),
                        Text('Eyes color: ${u.eyeColor}'),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
