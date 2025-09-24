import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(), // Tampilan gelap dan elegan
      home: MusicPlayerScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MusicPlayerScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sedang memutar"),
        centerTitle: true, // Judul di tengah
      ),
      body: Center(
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.85, // Card lebih lebar
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: EdgeInsets.all(12), // Padding dalam Card
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.album, size: 100, color: Colors.white),
                  SizedBox(height: 16),
                  Text(
                    "Di sini ada judul lagu",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Di sini ada nama artis",
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 12),
                  Icon(Icons.favorite_border, color: Colors.redAccent),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}