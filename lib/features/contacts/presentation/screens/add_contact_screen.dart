import 'package:contact_app/core/responsive/responsive.dart';
import 'package:contact_app/features/contacts/domain/entities/contact.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import '../provider/contact_provider.dart';

class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _phone = '';

  @override
  Widget build(BuildContext context) {
    final contactProvider = context.read<ContactProvider>();
    final responsive = Responsive(context);

return Scaffold(
  appBar: AppBar(
    title: Text('contacts.add_title'.tr()),
  ),
  body: Padding(
    padding: EdgeInsets.all(responsive.isMobile ? responsive.wp(5) : responsive.wp(3)),
    child: Form(
      key: _formKey,
      child: Column(
        children: [
          SizedBox(
            width: responsive.isMobile
                ? responsive.wp(90)
                : responsive.isTablet
                    ? responsive.wp(60)
                    : responsive.wp(40),
            child: TextFormField(
              decoration: InputDecoration(
                labelText: 'contacts.name'.tr(),
              ),
              style: TextStyle(
                fontSize: responsive.isMobile ? 14 : responsive.isTablet ? 16 : 18,
              ),
              validator: (value) =>
                  value == null || value.isEmpty ? 'contacts.name_required'.tr() : null,
              onSaved: (value) => _name = value ?? '',
            ),
          ),
          SizedBox(height: responsive.hp(2)),

          SizedBox(
            width: responsive.isMobile
                ? responsive.wp(90)
                : responsive.isTablet
                    ? responsive.wp(60)
                    : responsive.wp(40),
            child: TextFormField(
              decoration: InputDecoration(
                labelText: 'contacts.phone'.tr(),
              ),
              style: TextStyle(
                fontSize: responsive.isMobile ? 14 : responsive.isTablet ? 16 : 18,
              ),
              validator: (value) =>
                  value == null || value.isEmpty ? 'contacts.phone_required'.tr() : null,
              onSaved: (value) => _phone = value ?? '',
            ),
          ),
          SizedBox(height: responsive.hp(3)),

          SizedBox(
            width: responsive.isMobile
                ? responsive.wp(60)
                : responsive.isTablet
                    ? responsive.wp(40)
                    : responsive.wp(20),
            child: ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  _formKey.currentState!.save();
                  contactProvider.addContact(
                    Contact(name: _name, phoneNumber: _phone),
                  );
                  Navigator.pop(context);
                }
              },
              child: Text(
                'contacts.save'.tr(),
                style: TextStyle(
                  fontSize: responsive.isMobile ? 14 : responsive.isTablet ? 16 : 18,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  ),
);}}

