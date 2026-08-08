import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class movie extends StatefulWidget {
  const movie({super.key});

  @override
  State<movie> createState() => _movieState();
}

class _movieState extends State<movie> {
  final TextEditingController _controller = TextEditingController();
  List<dynamic> _movies = [];
  bool _isLoading = false;
  String? _error;

  Future<void> _searchMovie(String query) async {
    if (query.isEmpty) return;

    setState(() {
      _isLoading = true;
      _error = null;
      _movies = [];
    });

    final url = "https://imdb.iamidiotareyoutoo.com/search?q=${Uri.encodeComponent(query)}";

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data["description"] != null && data["description"].isNotEmpty) {
          setState(() {
            _movies = data["description"];
          });
        } else {
          setState(() {
            _error = "No movie found!";
          });
        }
      } else {
        setState(() {
          _error = "Error: ${response.statusCode}";
        });
      }
    } catch (e) {
      setState(() {
        _error = "Failed to fetch data: $e";
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Movie Search")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      labelText: "Enter movie name",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _searchMovie(_controller.text),
                  child: Text("Search"),
                ),
              ],
            ),
            SizedBox(height: 20),
            if (_isLoading) CircularProgressIndicator(),
            if (_error != null)
              Text(_error!, style: TextStyle(color: Colors.red)),
            if (_movies.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: _movies.length,
                  itemBuilder: (context, index) {
                    final movie = _movies[index];
                    return Card(
                      elevation: 4,
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading:
                        movie["#IMG_POSTER"] != null
                            ? Image.network(movie["#IMG_POSTER"])
                            : Icon(Icons.movie),
                        title: Text(movie["#TITLE"] ?? "No title"),
                        subtitle: Text("Year: ${movie["#YEAR"] ?? "N/A"}"),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}