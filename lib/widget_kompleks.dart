import 'package:flutter/material.dart';

void main() {
  runApp(WidgetKompleks());
}

class WidgetKompleks extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MusicGenrePage(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.purple),
    );
  }
}

class MusicGenrePage extends StatelessWidget {
  final List<Map<String, String>> artistList = [
    {
      "name": "Martin",
      "desc": "Leader",
      "avatar": "assets/images/martin.png"
    },
    {
      "name": "James",
      "desc": "Main Dancer",
      "avatar": "assets/images/james.png"
    },
    {
      "name": "Juhoon",
      "desc": "Rapper",
      "avatar": "assets/images/juhoon.png"
    },
    {
      "name": "Seonghyeon",
      "desc": "Vocal",
      "avatar": "assets/images/seonghyeon.png"
    },
    {
      "name": "Keonho",
      "desc": "Visual",
      "avatar": "assets/images/keonho.png"
    },
  ];

  final List<Map<String, String>> genreList = [
    {"genre": "Action", "icon": "🔥"},
    {"genre": "Animation", "icon": "🎬"},
    {"genre": "Drama", "icon": "🎭"},
    {"genre": "Romance", "icon": "💖"},
    {"genre": "Horror", "icon": "👻"},
    {"genre": "Sci-Fi", "icon": "🚀"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        title: Container(
          padding: EdgeInsets.symmetric(vertical: 6, horizontal: 14),
          decoration: BoxDecoration(
          ),
          child: Text(
            "List Boy Group Kpop & Genre Film Favorit",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ListView Artis/Band
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Member Cortis", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: artistList.length,
              itemBuilder: (context, index) {
                var item = artistList[index];
                return Card(
                  elevation: 4,
                  margin: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(item["avatar"]!),
                      backgroundColor: Colors.grey[200],
                    ),
                    title: Text(item["name"]!),
                    subtitle: Text(item["desc"]!),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Member: ${item["name"]}")),
                      );
                    },
                  ),
                );
              },
            ),
            Divider(),
            // GridView Genre Musik
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Genre Film", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            GridView.builder(
              shrinkWrap: true,
              itemCount: genreList.length,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                var item = genreList[index];
                return Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Genre: ${item["genre"]}")),
                      );
                    },
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(item["icon"]!, style: TextStyle(fontSize: 36)),
                          SizedBox(height: 8),
                          Text(item["genre"]!),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
