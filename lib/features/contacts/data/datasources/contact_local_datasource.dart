

import 'package:contact_app/features/contacts/data/models/contact_model.dart';

abstract class ContactLocalDataSource{
 Future<List<ContactModel>> getContacts();
 Future<void> addContact(ContactModel contact);
}

class InMemoryContactLocalDataSource implements ContactLocalDataSource{
  final List<ContactModel> _storage = [];
  
  @override
  Future<List<ContactModel>> getContacts() async =>
    List<ContactModel>.unmodifiable(_storage);
  

   @override
  Future<void> addContact(ContactModel contact) async {
    _storage.add(contact);
  }
}