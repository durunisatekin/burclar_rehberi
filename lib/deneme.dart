import "package:burclar_rehberi/main.dart";
import "package:flutter/material.dart";

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String yazi = "merhaba";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(yazi),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  yazi = "butona basildi!";
                });
              },
              child: Text("tıkla"),
            )
          ],
        ),
      ),
    );
  }
}
