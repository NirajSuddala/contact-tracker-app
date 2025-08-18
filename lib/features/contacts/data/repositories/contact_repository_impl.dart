import 'package:contact_app/features/contacts/data/datasources/contact_local_datasource.dart';
import 'package:contact_app/features/contacts/data/models/contact_model.dart';
import 'package:contact_app/features/contacts/domain/entities/contact.dart';
import 'package:contact_app/features/contacts/domain/repositories/contact_repository.dart';

class ContactRepositoryImpl implements ContactRepository{

  final ContactLocalDataSource localDataSource;

  ContactRepositoryImpl({required this.localDataSource});

@override
Future<List<Contact>> getContacts() async {
    final models = await localDataSource.getContacts();
    return models.map((m) => Contact(name: m.name, phoneNumber: m.phoneNumber)).toList();
  }

  @override
  Future<void> addContact(Contact contact) async {
    final model = ContactModel(name: contact.name, phoneNumber: contact.phoneNumber);
    await localDataSource.addContact(model);
  }
}