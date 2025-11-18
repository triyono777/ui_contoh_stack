import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Stack(
          children: [
            // Layer 1: Background halaman
            Container(color: Colors.grey[200]),

            // Layer 2: Header gradien di bagian atas
            Container(
              height: 220,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4A90E2), Color(0xFF50E3C2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),

            // Layer 3: Judul di atas
            const Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: EdgeInsets.only(top: 24),
                child: Text(
                  "Profil Saya",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            // Layer 4: Kartu profil di bagian bawah
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  height: 280,
                  padding: const EdgeInsets.fromLTRB(16, 60, 16, 16),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Triyono",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Dosen & Mahasiswa S2",
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(Icons.email_outlined, size: 18),
                          SizedBox(width: 8),
                          Expanded(child: Text("triyono@example.com")),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.phone_outlined, size: 18),
                          SizedBox(width: 8),
                          Expanded(child: Text("+62 812-3456-7890")),
                        ],
                      ),
                      Spacer(),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: null, // nanti bisa diisi aksi
                          icon: Icon(Icons.message_outlined),
                          label: Text("Kirim Pesan"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Layer 5: Foto profil di tengah atas
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 80),
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.white,
                  child: const CircleAvatar(
                    radius: 56,
                    child: Icon(Icons.person, size: 56),
                  ),
                ),
              ),
            ),

            // Layer 6: Tombol edit mengambang di samping foto
            Positioned(
              left: 100,
              top: 200,
              child: Material(
                color: Colors.blue,
                shape: const CircleBorder(),
                elevation: 4,
                child: IconButton(
                  icon: const Icon(Icons.edit, color: Colors.white, size: 20),
                  onPressed: () {
                    debugPrint("Edit profil diklik");
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
