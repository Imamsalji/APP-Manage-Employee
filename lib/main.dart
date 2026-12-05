import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'core/utils/date_utils.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppDate.initialize();
  runApp(const ProviderScope(child: GajiKuApp()));
}
