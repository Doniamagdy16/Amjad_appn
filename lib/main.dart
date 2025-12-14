
import 'package:flutter/material.dart';

import 'WebViewPage.dart';

void main()async {

  runApp(const Amjad());
}

class Amjad extends StatefulWidget {
  const Amjad({super.key});

  @override
  State<Amjad> createState() => _AmjadState();
}

class _AmjadState extends State<Amjad> {
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
        debugShowCheckedModeBanner: false,
        home :WebViewPage()
    );
  }
}
