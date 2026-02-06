import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const ChatAjaApp());
}

class ChatAjaApp extends StatelessWidget {
  const ChatAjaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chat Aja',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF25D366),
        scaffoldBackgroundColor: const Color(0xFFF4F7F2),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController nomorController = TextEditingController();
  final TextEditingController pesanController = TextEditingController();

  /// Format nomor (08 -> 628)
  String formatNomor(String nomor) {
    nomor = nomor.replaceAll(RegExp(r'[^0-9]'), '');
    if (nomor.startsWith('08')) {
      nomor = '628${nomor.substring(2)}';
    }
    return nomor;
  }

  /// Paste nomor dari clipboard
  Future<void> pasteNomor() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (data?.text != null) {
      nomorController.text = data!.text!;
    }
  }

  /// Buka WhatsApp langsung ke nomor tujuan
  Future<void> bukaWhatsApp() async {
    final nomor = formatNomor(nomorController.text);
    final pesan = Uri.encodeComponent(pesanController.text.trim());

    if (nomor.isEmpty) return;

    final uri = Uri.parse("https://wa.me/$nomor?text=$pesan");
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  void dispose() {
    nomorController.dispose();
    pesanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/icon_chat.png', // pastikan sudah didaftarkan di pubspec.yaml
              height: 28,
            ),
            const SizedBox(width: 8),
            const Text(
              "Chat Aja",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// ===== KONTEN UTAMA =====
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Mulai chat WhatsApp tanpa menyimpan nomor.\n"
                      "Masukkan nomor WhatsApp, tulis pesan, langsung kirim.",
                      style: TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 16),

                    /// INPUT NOMOR
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: nomorController,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              labelText: "Nomor WhatsApp (08 / 628)",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: pasteNomor,
                          icon: const Icon(Icons.paste),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    /// INPUT PESAN
                    TextField(
                      controller: pesanController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: "Pesan (opsional)",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 16),

                    /// ===== AREA IKLAN BANNER =====
                    /// (Widget iklan Anda tetap, ini hanya placeholder posisi)
                    Container(
                      height: 100,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        "Area Iklan Banner",
                        style: TextStyle(color: Colors.black54),
                      ),
                    ),
                  ],
                ),
              ),

              /// ===== FOOTER TOMBOL =====
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: SizedBox(
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: bukaWhatsApp,
                    icon: const Icon(Icons.message),
                    label: const Text(
                      "Chat Sekarang",
                      style: TextStyle(fontSize: 16),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF25D366), // hijau WhatsApp
                      foregroundColor: Colors.white,
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
