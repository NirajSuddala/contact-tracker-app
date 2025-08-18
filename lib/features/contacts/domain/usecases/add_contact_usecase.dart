import '../entities/contact.dart';
import '../repositories/contact_repository.dart';

class AddContactUseCase {
  final ContactRepository repository;
  AddContactUseCase(this.repository);

  Future<void> call(Contact contact) => repository.addContact(contact);
}