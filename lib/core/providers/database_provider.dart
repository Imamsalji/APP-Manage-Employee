import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';

final Provider<AppDatabase> databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});
