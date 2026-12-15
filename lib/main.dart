import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/datasources/sqflite_destination_data_source.dart';
import 'data/repositories/destination_repository.dart';
import 'data/repositories/sqflite_destination_repository.dart';
import 'viewmodels/destination_viewmodel.dart';
import 'views/screens/home_screen.dart';

/// Titik masuk + dependency injection (Peran 2).
/// Ganti SqfliteDestinationRepository dengan FakeDestinationRepository
/// untuk bekerja tanpa database.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final DestinationRepository repository =
      SqfliteDestinationRepository(SqfliteDestinationDataSource());
  runApp(KatalogWisataApp(repository: repository));
}

class KatalogWisataApp extends StatelessWidget {
  const KatalogWisataApp({super.key, required this.repository});

  final DestinationRepository repository;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DestinationViewModel(repository),
      child: MaterialApp(
        title: 'Katalog Wisata Banyuwangi',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
