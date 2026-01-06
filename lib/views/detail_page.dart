import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/article.dart';

class DetailPage extends StatelessWidget {
  final Article article;
  const DetailPage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(article.sourceName)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(article.urlToImage),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(article.title, style: GoogleFonts.notoSerif(fontSize: 24, fontWeight: FontWeight.bold)),
                  const Divider(height: 30),
                  Text(article.content, style: const TextStyle(fontSize: 18, height: 1.6)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}