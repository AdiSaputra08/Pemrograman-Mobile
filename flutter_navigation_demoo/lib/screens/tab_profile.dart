import 'package:flutter/material.dart';

class TabProfile extends StatelessWidget {
  const TabProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Profil Saya',
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          // UI: Menggunakan Card dan ListTile untuk tampilan yang rapi
          Card(
            elevation: 2,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: Icon(
                  Icons.person,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              title: const Text('Adi Saputra'),
              subtitle: const Text('adisaputraa08@gmail.com'),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            elevation: 2,
            child: ListTile(
              leading: Icon(
                Icons.school,
                color: Theme.of(context).colorScheme.secondary,
              ),
              title: const Text('Universitas Islam Negeri Sulthan Thaha Saifuddin'),
              subtitle: const Text('Fakultas Sains dan Teknologi'),
            ),
          ),
          const Spacer(),
          Center(
            child: Text(
              'Versi Aplikasi 1.0.0',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}