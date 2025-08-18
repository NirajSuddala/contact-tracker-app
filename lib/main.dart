import 'package:contact_app/core/theme/app_theme.dart';
import 'package:contact_app/features/contacts/data/datasources/contact_local_datasource.dart';
import 'package:contact_app/features/contacts/data/repositories/contact_repository_impl.dart';
import 'package:contact_app/features/contacts/domain/usecases/add_contact_usecase.dart';
import 'package:contact_app/features/contacts/domain/usecases/get_contacts_usecase.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';

import 'features/contacts/presentation/provider/contact_provider.dart';
import 'features/contacts/presentation/screens/contact_list_screen.dart';

void main() async {
  final localDataSource = InMemoryContactLocalDataSource();

  final repository = ContactRepositoryImpl(localDataSource: localDataSource);

  final getContactsUseCase = GetContactsUseCase(repository);
  final addContactUseCase = AddContactUseCase(repository);
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('es')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ContactProvider(
            getContactsUseCase: getContactsUseCase,
            addContactUseCase: addContactUseCase,
          )),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: ('contacts.title'.tr()),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: ThemeMode.system,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      home: const ContactListScreen(),
    );
  }
}
