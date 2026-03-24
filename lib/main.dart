import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/di/injection_container.dart';
import 'features/crypto/presentation/bloc/crypto_bloc.dart';
import 'features/crypto/presentation/bloc/crypto_event.dart';
import 'features/crypto/presentation/screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await init();

  runApp(
    MaterialApp(
      home: BlocProvider(
        create: (_) => sl<CryptoBloc>()..add(GetCryptoEvent()),
        child: const HomeScreen(),
      ),
    ),
  );
}
