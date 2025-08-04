import 'package:contact_app/contact_list_screen.dart';
import 'package:contact_app/contact_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ContactModel(),
      child: MaterialApp(
        title: 'Contact Tracker',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const ContactListScreen(),
      ),
    );
  }
}