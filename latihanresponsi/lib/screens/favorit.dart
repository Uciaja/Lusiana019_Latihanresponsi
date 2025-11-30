import 'package:flutter/material.dart';
import 'package:latihanresponsi/Models/models.dart';
import 'package:latihanresponsi/favorit_storage/favorit_storage.dart';

class FavoriteScreen extends StatefulWidget {
  final VoidCallback onUpdate;

  const FavoriteScreen({super.key, required this.onUpdate});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  List<Amiibo> favorites = [];

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    favorites = await FavoriteStorage.getFavorite();
    setState(() {});
  }

  void removeItem(int index) async {
    final removed = favorites[index];

    favorites.removeAt(index);
    await FavoriteStorage.saveFavorite(favorites);

    widget.onUpdate();
    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${removed.name} removed from favorites"),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Favorites"),
        centerTitle: true,
      ),

      // ❗ Kalau favorites kosong → tampilkan empty state
      body: favorites.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.favorite_border, size: 60, color: Colors.grey),
                  SizedBox(height: 10),
                  Text(
                    "No favorites yet",
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final item = favorites[index];
                return Dismissible(
                  key: Key(item.head),
                  direction: DismissDirection.horizontal,
                  onDismissed: (direction) => removeItem(index),

                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),

                  secondaryBackground: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),

                  child: Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),

                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          item.image,
                          width: 55,
                          height: 55,
                          fit: BoxFit.cover,
                        ),
                      ),

                      title: Text(
                        item.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),

                      subtitle: Text(item.gameSeries),

                      trailing: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
