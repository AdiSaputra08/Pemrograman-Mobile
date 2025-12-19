import 'package:flutter/material.dart';

class DataReceivingPage extends StatelessWidget {
  // PROFESIONAL: Mendefinisikan routeName
  static const routeName = '/receive-data';

  const DataReceivingPage({super.key});
  // Perhatikan: constructor sekarang tidak perlu 'required this.data'

  @override
  Widget build(BuildContext context) {
    // PROFESIONAL: Mengambil data dari 'arguments'
    final String data =
    ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Terima Data (Page 3)'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          // UI: Menampilkan data yang diterima dalam Card
          child: Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Pesan Diterima:',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    data,
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  // UI: Menggunakan OutlinedButton untuk aksi sekunder
                  OutlinedButton.icon(
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali ke Halaman 2'),
                    onPressed: () {
                      // Spek: Menggunakan Navigator.pop()
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 24),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}