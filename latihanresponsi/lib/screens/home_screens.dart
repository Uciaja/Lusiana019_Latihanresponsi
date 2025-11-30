import 'package:flutter/material.dart';
import 'package:latihanresponsi/Models/models.dart';
import 'package:latihanresponsi/screens/detail_screen.dart';
import 'package:latihanresponsi/screens/favorit.dart';
import 'package:latihanresponsi/service/service.dart';
import 'package:latihanresponsi/favorit_storage/favorit_storage.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  List<Amiibo> favorites = [];
  late Future<List<Amiibo>> futureAmiibo;

  @override
  void initState() {
    super.initState();
    futureAmiibo = AmiiboService().getAllAmiibo();
    loadFav();
  }

  Future<void> loadFav() async {
    favorites = await FavoriteStorage.getFavorite();
    setState(() {});
  }

  void toggleFavorite(Amiibo item) async {
    if (favorites.any((e) => e.head == item.head)) {
      favorites.removeWhere((e) => e.head == item.head);
    } else {
      favorites.add(item);
    }
    await FavoriteStorage.saveFavorite(favorites);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final screens = [buildHome(), FavoriteScreen(onUpdate: loadFav)];

    return Scaffold(
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorite",
          ),
        ],
      ),
    );
  }

  Widget buildHome() {
    return Scaffold(
      appBar: AppBar(title: const Text("Amiibo App")),
      body: FutureBuilder<List<Amiibo>>(
        future: futureAmiibo,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final amiibo = data[index];
              final isFav = favorites.any((e) => e.head == amiibo.head);

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: ListTile(
                  leading: Image.network(amiibo.image, width: 60),
                  title: Text(amiibo.name),
                  subtitle: Text(amiibo.gameSeries),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(
                          amiibo: amiibo,
                          isFavorite: isFav,
                          onFavoriteToggle: () => toggleFavorite(amiibo),
                        ),
                      ),
                    );
                  },
                  trailing: IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : null,
                    ),
                    onPressed: () => toggleFavorite(amiibo),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
