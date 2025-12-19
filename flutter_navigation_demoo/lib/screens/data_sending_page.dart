import 'package:flutter/material.dart';
import 'package:flutter_navigation_demo/screens/data_receiving_page.dart';

class DataSendingPage extends StatefulWidget {
  // PROFESIONAL: Mendefinisikan routeName agar bisa dipanggil dari main.dart
  static const routeName = '/send-data';

  const DataSendingPage({super.key});

  @override
  State<DataSendingPage> createState() => _DataSendingPageState();
}

class _DataSendingPageState extends State<DataSendingPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _kirimData() {
    String data = _controller.text;
    if (data.isEmpty) {
      data = "Halo dari Halaman 2!"; // Data default
    }

    // Spek: Satu halaman mengirim data ke halaman lain
    // PROFESIONAL: Mengirim data menggunakan 'arguments' pada 'pushNamed'
    Navigator.pushNamed(
      context,
      DataReceivingPage.routeName,
      arguments: data,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Kirim Data (Page 2)'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        // UI: Menggunakan Card untuk mengelompokkan input
        child: Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Membuat Card pas dengan konten
              children: [
                Text(
                  'Kirim Pesan ke Halaman 3',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    labelText: 'Tulis pesan Anda...',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.message),
                  ),
                ),
                const SizedBox(height: 20),
                // UI: Menggunakan FilledButton
                FilledButton(
                  onPressed: _kirimData,
                  child: const Text('Kirim Data'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48), // Lebar penuh
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}