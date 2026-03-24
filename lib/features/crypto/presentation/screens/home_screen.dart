import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/crypto_bloc.dart';
import '../bloc/crypto_event.dart';
import '../bloc/crypto_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Crypto Tracker"), centerTitle: true),
      body: Center(
        child: BlocConsumer<CryptoBloc, CryptoState>(
          listener: (context, state) {
            if (state is CryptoError) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Failed to fetch crypto price")),
              );
            }
          },
          builder: (context, state) {
            if (state is CryptoLoading) {
              return const CircularProgressIndicator();
            } else if (state is CryptoLoaded) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Bitcoin Price", style: TextStyle(fontSize: 20)),
                  const SizedBox(height: 10),

                  Text(
                    "\$${state.price}",
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      context.read<CryptoBloc>().add(GetCryptoEvent());
                    },
                    child: const Text("Refresh"),
                  ),
                ],
              );
            } else if (state is CryptoError) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Something went wrong"),
                  const SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: () {
                      context.read<CryptoBloc>().add(GetCryptoEvent());
                    },
                    child: const Text("Retry"),
                  ),
                ],
              );
            }

            return ElevatedButton(
              onPressed: () {
                context.read<CryptoBloc>().add(GetCryptoEvent());
              },
              child: const Text("Load Price"),
            );
          },
        ),
      ),
    );
  }
}
