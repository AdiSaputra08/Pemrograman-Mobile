import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  // Variabel untuk menampung data yang dikirim dari FormPage
  final String nama;
  final String komentar;
  final double rating;

  // Constructor untuk menerima data
  const ResultPage({
    super.key,
    required this.nama,
    required this.komentar,
    required this.rating,
  });

  // Fungsi helper untuk membuat barisan bintang
  Widget _buildRatingStars(double rating) {
    int fullStars = rating.round(); // Bulatkan rating
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        return Icon(
          index < fullStars ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 30,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hasil Feedback'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min, // Ukuran Column pas dengan konten
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Terima kasih, $nama!',
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Komentar Anda:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(komentar),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 20),
                  const Text(
                    'Rating yang Anda berikan:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  _buildRatingStars(rating), // Tampilkan bintang
                  const SizedBox(height: 24),

                  // Tombol untuk kembali
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        // Gunakan Navigator.pop() untuk kembali ke halaman sebelumnya
                        Navigator.pop(context);
                      },
                      child: const Text('Kembali ke Form'),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}