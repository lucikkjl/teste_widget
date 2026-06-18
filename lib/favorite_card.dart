import 'package:flutter/material.dart';

class FavoriteCard extends StatefulWidget {
  final String title;

  const FavoriteCard({super.key, required this.title});

  @override
  State<FavoriteCard> createState() => _FavoriteCardState();
}

class _FavoriteCardState extends State<FavoriteCard> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFF2E6ED),
      margin: const EdgeInsets.all(16),
      child: ListTile(
        title: Text(
          widget.title,
          style: const TextStyle(
            color: Color(0xFFbf7da5),
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: IconButton(
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: const Color(0xFFD47FA6), 
          ),
          onPressed: () {
            setState(() {
              isFavorite = !isFavorite;
            });
          },
          tooltip: isFavorite ? 'Desfavoritar' : 'Favoritar',
        ),
      ),
    );
  }
}