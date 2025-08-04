import 'package:contact_app/add_contact_screen.dart';
import 'package:contact_app/contact_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ContactListScreen extends StatelessWidget {
  const ContactListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contacts'),
      ),
      body: Consumer<ContactModel>(
        builder: (context, model, child) {
          if (model.contacts.isEmpty) {
            return const Center(
              child: Text('No contacts found. Add some!'),
            );
          }
          return ListView.builder(
            itemCount: model.contacts.length,
            itemBuilder: (context, index) {
              final contact = model.contacts[index];
              return ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text(contact.name),
                subtitle: Text(contact.phoneNumber),
              );
            },
          );
        },
      ),  
      floatingActionButton: FloatingActionButton(
        tooltip: "Add Contact",
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddContactScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}