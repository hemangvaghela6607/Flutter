import 'package:flutter/material.dart';


class MovieApp1 extends StatelessWidget {
  const MovieApp1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Movie Posters',
      home: const MoviePosterGrid(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MoviePosterGrid extends StatelessWidget {
  const MoviePosterGrid({super.key});

  final List<Map<String, String>> movies = const [
    {
      'title': 'Bheem',
      'poster': 'assets/img/image.jpeg',
    },
    {
      'title': 'Avengers',
      'poster': 'assets/img/image.jpeg',
    },
    {
      'title': 'Joker',
      'poster': 'assets/img/image.jpeg',
    },
    {
      'title': 'Doremon',
      'poster': 'assets/img/image.jpeg',
    },
    {
      'title': 'Nobita',
      'poster': 'assets/img/image.jpeg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Photo Gallery')),
      body: GridView.builder(
        itemCount: movies.length,
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Taped ${movies[index]['title']}')));
            },
            child: MovieCard(
              title: movies[index]['title']!,
              imageUrl: movies[index]['poster']!,
            ),
          );
        },
      ),
    );
  }
}

class MovieCard extends StatelessWidget {
  final String title;
  final String imageUrl;

  const MovieCard({
    super.key,
    required this.title,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(

      child: Card(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}