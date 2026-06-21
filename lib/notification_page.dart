import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  final List<Map<String, dynamic>> _notifications = const [
    {
      'title': 'Berita Terbaru Tersedia!',
      'body': 'Ada 5 artikel baru tentang misi luar angkasa hari ini.',
      'time': '2 menit lalu',
      'icon': Icons.rocket_launch,
      'isRead': false,
    },
    {
      'title': 'Artikel Favorit Diperbarui',
      'body': 'Salah satu artikel yang kamu simpan telah diperbarui oleh penerbit.',
      'time': '1 jam lalu',
      'icon': Icons.favorite,
      'isRead': false,
    },
    {
      'title': 'Breaking: Peluncuran Roket SpaceX',
      'body': 'SpaceX berhasil meluncurkan roket Falcon 9 menuju ISS.',
      'time': '3 jam lalu',
      'icon': Icons.public,
      'isRead': true,
    },
    {
      'title': 'NASA Umumkan Penemuan Baru',
      'body': 'NASA menemukan bukti baru adanya air di permukaan Mars.',
      'time': '5 jam lalu',
      'icon': Icons.science,
      'isRead': true,
    },
    {
      'title': 'Selamat Datang di SpaceNews Core!',
      'body': 'Terima kasih telah bergabung. Nikmati berita luar angkasa terkini.',
      'time': '1 hari lalu',
      'icon': Icons.celebration,
      'isRead': true,
    },
    {
      'title': 'Update Aplikasi Tersedia',
      'body': 'Versi terbaru SpaceNews Core sudah tersedia dengan fitur baru.',
      'time': '2 hari lalu',
      'icon': Icons.system_update,
      'isRead': true,
    },
    {
      'title': 'Teleskop James Webb Tangkap Gambar Baru',
      'body': 'Gambar galaksi jauh berhasil ditangkap oleh teleskop James Webb.',
      'time': '3 hari lalu',
      'icon': Icons.camera_alt,
      'isRead': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0C2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0C2A),
        title: const Text(
          'Notifikasi',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Tandai Semua',
              style: TextStyle(color: Color(0xFF4F6FFF), fontSize: 12),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final notif = _notifications[index];
          final bool isRead = notif['isRead'] as bool;

          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: isRead
                  ? const Color(0xFF1A1B3A)
                  : const Color(0xFF1A1B3A).withOpacity(0.95),
              borderRadius: BorderRadius.circular(12),
              border: isRead
                  ? null
                  : Border.all(color: const Color(0xFF4F6FFF).withOpacity(0.5)),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: isRead
                      ? Colors.white10
                      : const Color(0xFF4F6FFF).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  notif['icon'] as IconData,
                  color: isRead ? Colors.white38 : const Color(0xFF4F6FFF),
                  size: 22,
                ),
              ),
              title: Text(
                notif['title'] as String,
                style: TextStyle(
                  color: isRead ? Colors.white60 : Colors.white,
                  fontSize: 14,
                  fontWeight:
                      isRead ? FontWeight.normal : FontWeight.bold,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    notif['body'] as String,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    notif['time'] as String,
                    style: const TextStyle(
                      color: Colors.white24,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              trailing: isRead
                  ? null
                  : Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFF4F6FFF),
                        shape: BoxShape.circle,
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}