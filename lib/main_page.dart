import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key, required this.title});

  final String title;

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            widget.title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),

      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: const Column(
              children: [
                Row(
                  children: [
                    Column(
                      children: [Icon(Icons.male, size: 150), Text('Male')],
                    ),
                    Spacer(),
                    Column(
                      children: [
                        Icon(Icons.female, size: 150),
                        Text('Female  '),
                      ],
                    ),
                  ],
                ),

                Row(
                  children: [
                    Column(
                      children: [
                        Text("Height"),
                        Text("180 cm"),
                        Row(
                          children: [
                            FloatingActionButton(
                              onPressed: null,
                              child: Icon(Icons.add),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                Column(children: [Text("BMI Value"), Text("25.00")]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
