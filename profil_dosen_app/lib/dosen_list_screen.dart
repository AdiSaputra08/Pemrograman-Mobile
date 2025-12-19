import 'package:flutter/material.dart';
import 'dosen_model.dart';
import 'dosen_detail_screen.dart';

class DosenListScreen extends StatelessWidget {
  const DosenListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            'assets/logo uin sts jambi.png',
          ),
        ),
        title: const Text('Daftar Profil Dosen'),
        backgroundColor: const Color.fromRGBO(81, 79, 79, 1.0),
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          Image.asset(
            'assets/uin sts jambi.webp',
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            color: const Color.fromRGBO(12, 36, 74, 0.8),
          ),
          ListView.builder(
            itemCount: daftarDosen.length,
            itemBuilder: (context, index) {
              final Dosen dosen = daftarDosen[index];
              return Card(
                // --- PERUBAHAN DI SINI ---
                color: const Color.fromRGBO(230, 230, 230, 0.75), // Dibuat lebih redup & transparan
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage(dosen.fotoPath),
                  ),
                  title: Text(
                    dosen.nama,
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(dosen.programStudi, style: const TextStyle(color: Colors.black54)),
                      Text('NIP: ${dosen.nip}', style: const TextStyle(color: Colors.black54)),
                    ],
                  ),
                  trailing: const Icon(Icons.chevron_right, color: Colors.black54),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DosenDetailScreen(dosen: dosen),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}