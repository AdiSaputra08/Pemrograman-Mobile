import 'package:flutter/material.dart';
import 'package:flutter_navigation_demo/screens/data_sending_page.dart';


class TabHome extends StatelessWidget {
  const TabHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.navigation,
              size: 80,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              'Demo Navigasi',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Tekan tombol di bawah untuk memulai alur pengiriman data.',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            // UI: Menggunakan FilledButton untuk tampilan Material 3 yang lebih
            // modern
            FilledButton.icon(
              icon: const Icon(Icons.send),
              label: const Text('Pergi ke Halaman Kirim Data (Page 2)'),
              onPressed: () {
                // PROFESIONAL: Menggunakan Navigator.pushNamed
                // Spek: Menggunakan Navigator.push() (pushNamed adalah
                // varian darinya)
                Navigator.pushNamed(context, DataSendingPage.routeName);
              },
              style: FilledButton.styleFrom(
                padding:
                const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                textStyle: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}