import 'package:contact_app/contact.dart';
import 'package:flutter/material.dart';

class ContactModel extends ChangeNotifier {
  final List<Contact> _contacts = [];

  List<Contact> get contacts => _contacts;

  void addContact(Contact newContact) {
    _contacts.add(newContact);
    notifyListeners(); 
  }
}