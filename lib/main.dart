// Group 3
// 22k-4482 Muhammad Ahmed 
// 22k-4367 Ayan Hasan 
// 22k-4376 Khubaib Ahmed

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: AdaptiveLayoutPage(),
    );
  }
}

class AdaptiveLayoutPage extends StatelessWidget {
  const AdaptiveLayoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    var isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      appBar: AppBar(
        leading: isLandscape
            ? null
            : IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () {},
              ),
        title: isLandscape? const Text(
            'Adaptive Layout',
            style: TextStyle(fontWeight: FontWeight.bold),
          )
        : const Center(
          child: Text(
            'Adaptive Layout',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Row(
        children: [
          if (isLandscape)
            Container(
              width: 250,
              color: Colors.grey[200],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center( child: Text(
                      'Navigation',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    )),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    title: const Text('Dashboard'),
                    onTap: () {},
                  ),
                  ListTile(
                    title: const Text('Messages'),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          Expanded(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  height: 220,
                  color: Colors.blue,
                  child: const Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FlutterLogo(size: 40),
                        SizedBox(width: 20),
                        Text(
                          'Header Content',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: ListView(
                    children: const [
                      ListTile(
                        title: Text('Main Item 1'),
                        subtitle: Text('Subtext goes here'),
                      ),
                      ListTile(
                        title: Text('Main Item 2'),
                        subtitle: Text('Subtext goes here'),
                      ),
                      ListTile(
                        title: Text('Main Item 3'),
                        subtitle: Text('Subtext goes here'),
                      ),
                      ListTile(
                        title: Text('Main Item 4'),
                        subtitle: Text('Subtext goes here'),
                      ),
                      ListTile(
                        title: Text('Main Item 5'),
                        subtitle: Text('Subtext goes here'),
                      ),
                      ListTile(
                        title: Text('Main Item 6'),
                        subtitle: Text('Subtext goes here'),
                      ),
                      ListTile(
                        title: Text('Main Item 7'),
                        subtitle: Text('Subtext goes here'),
                      ),
                      ListTile(
                        title: Text('Main Item 8'),
                        subtitle: Text('Subtext goes here'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}