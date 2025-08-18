import '../../domain/entities/contact.dart';

class ContactModel extends Contact {
  ContactModel({required String name, required String phoneNumber})
      : super(name: name, phoneNumber: phoneNumber);

  factory ContactModel.fromJson(Map<String, dynamic> json) => ContactModel(
        name: json['name'] as String,
        phoneNumber: json['phoneNumber'] as String,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'phoneNumber': phoneNumber,
      };
}