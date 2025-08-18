import 'package:flutter/material.dart';
import '../../domain/entities/contact.dart';
import '../../domain/usecases/get_contacts_usecase.dart';
import '../../domain/usecases/add_contact_usecase.dart';

class ContactProvider extends ChangeNotifier {
  final GetContactsUseCase getContactsUseCase;
  final AddContactUseCase addContactUseCase;

  List<Contact> _contacts = [];
  List<Contact> get contacts => _contacts;

  ContactProvider({
    required this.getContactsUseCase,
    required this.addContactUseCase,
  }) {
    _loadContacts();
  }

  Future<void> _loadContacts() async {
    _contacts = await getContactsUseCase.call();
    notifyListeners();
  }

  Future<void> addContact(Contact contact) async {
    await addContactUseCase.call(contact);
    _contacts.add(contact);
    notifyListeners();
  }
}
