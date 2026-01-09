import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( // #1 Root Material app dito nagsisimula ang buong app, nagse-set ng theme at home screen
      title: 'Flutter App!!',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const MyHomePage(title: 'Flutter Example App'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( // #2 Pangunahing layout ng page may app bar at body
      appBar: AppBar( // #3 App bar sa itaas ng screen, nagpapakita ng title
        title: Text(widget.title), // #4 ipinapakita ang title ng app sa AppBar
      ),
      body: Center( // #7 I-center ang child widget sa gitna ng screen
        child: Column( // #6 Nag-aayos ng mga anak nito nang patayo (vertical)
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Container( // #8 pwede lang gamitin para ilagay ang Row
              child: Row( // #5 nag-aayos ng mga anak nang horizontal
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
