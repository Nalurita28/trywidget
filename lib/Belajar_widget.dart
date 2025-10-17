import 'package:flutter/material.dart';

void main() {
  runApp(const Belajarwidget());
}

class Belajarwidget extends StatelessWidget {
  const Belajarwidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter layout demo',
      debugShowCheckedModeBanner: true,
      theme: ThemeData(
        primaryColor: const Color.fromARGB(255, 93, 243, 33),
        useMaterial3: true,
      ),
      home: const CampgroundDetailPage(),
    );
  }
}

class CampgroundDetailPage extends StatefulWidget {
  const CampgroundDetailPage({super.key});

  @override
  State<CampgroundDetailPage> createState() => _CampgroundDetailPageState();
}

class _CampgroundDetailPageState extends State<CampgroundDetailPage> {
  final TextEditingController _commentController = TextEditingController();
  final List<String> _comments = [];

  final int _rating = 61; // nilai awal rating
  final bool _starSelected = false; // status apakah user sudah klik star
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Flutter layout demo'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            Image.network(
              'https://upload.wikimedia.org/wikipedia/commons/thumb/f/fe/Guangzhou_montage.png/500px-Guangzhou_montage.png',
              width: double.infinity,
              height: 500,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 240,
                  color: Colors.grey[300],
                  child: const Icon(Icons.image, size: 100, color: Colors.grey),
                );
              },
            ),

            // Title and Rating Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Guangzhou',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Guangdong, Tiongkok Selatan',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: Colors.red[500],
                        size: 28,
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        '61',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Action Buttons Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildActionButton(
                    icon: Icons.call,
                    label: 'CALL',
                    color: Colors.blue[700]!,
                  ),
                  _buildActionButton(
                    icon: Icons.near_me,
                    label: 'ROUTE',
                    color: Colors.blue[700]!,
                  ),
                  // Share jadi button
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Fitur Share ditekan")),
                      );
                    },
                    icon: const Icon(Icons.share),
                    label: const Text("Share"),
                  ),
                    ],
              ),
            ),

            const SizedBox(height: 24),

            // Description Section
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Guangzhou (Hanzi tradisional: 廣州; Hanzi sederhana: 广州; pinyin: Guǎngzhōu; Wade-Giles: Kuang-chou; Jyutping: Gwong2zau1; Yale: Gwóngjaū; transliterasi Indonesia: Kuangcou) dikenal juga sebagai Kanton, ialah ibu kota dan kota terbesar dari Provinsi Guangdong di Tiongkok selatan. Guangzhou merupakan kota terbesar di dunia di awal abad ke-19. Penduduknya yang berpendidikan tinggi selalu aktif dalam kegiatan politik, terlibat dalam Kebangkitan Kanton 1911 yang mengarah pada Revolusi Tiongkok menentang Dinasti Qing.',
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),
            ),

            const Divider(),

            // Comment Input Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Tinggalkan Komentar:",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _commentController,
                    decoration: InputDecoration(
                      hintText: "Tulis komentar Anda...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: () {
                          if (_commentController.text.isNotEmpty) {
                            setState(() {
                              _comments.add(_commentController.text);
                              _commentController.clear();
                            });
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // List of Comments
                  if (_comments.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _comments
                          .map(
                            (c) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                children: [
                                  const Icon(Icons.comment,
                                      size: 20, color: Colors.grey),
                                  const SizedBox(width: 8),
                                  Expanded(child: Text(c)),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    )
                  else
                    const Text(
                      "Belum ada komentar",
                      style: TextStyle(color: Colors.grey),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: color,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}
