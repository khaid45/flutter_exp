import 'package:flutter/material.dart';

void main() => runApp(TravelCompanionApp());

class TravelCompanionApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel Companion 🌍',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: DestinationListPage(),
    );
  }
}

class DestinationListPage extends StatefulWidget {
  @override
  _DestinationListPageState createState() => _DestinationListPageState();
}

class _DestinationListPageState extends State<DestinationListPage> {
  final List<Map<String, dynamic>> destinations = [
    {
      'name': 'Paris',
      'country': 'France',
      'price': 29999.0,
      'image':
          'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=800&q=80',
      'desc':
          'The city of lights and love, home to the Eiffel Tower and classic French charm.',
    },
    {
      'name': 'Agra',
      'country': 'India',
      'price': 2599.0,
      'image':
          'https://images.unsplash.com/photo-1548013146-72479768bada?auto=format&fit=crop&w=800&q=80',
      'desc':
          'A symbol of eternal love and one of the Seven Wonders of the World, located in Agra, India.',
    },
    {
      'name': 'New York',
      'country': 'USA',
      'price': 99999.0,
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRL6lcU0nLtRN5otwAmtYCtc22Ixt-WjtZ_EQ&s',
      'desc':
          'The city that never sleeps — featuring the Statue of Liberty, Central Park, and the Manhattan skyline.',
    },
    {
      'name': 'Dubai',
      'country': 'United Arab Emirates',
      'price': 49999.0,
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFHWXXgyRnEbCrsG-5H0gySe-FKWGoH4CgptlJbpcyMfpEMgZT8HALA0Lwb-5IHUVCiUE&usqp=CAU',
      'desc':
          'A city of luxury and innovation, home to the Burj Khalifa and world-class desert adventures.',
    },
    {
      'name': 'Goa',
      'country': 'India',
      'price': 2999.0,
      'image':
          'https://images.travelandleisureasia.com/wp-content/uploads/sites/2/2024/04/05162843/Palm-beach-1-1600x900.jpg',
      'desc':
          'A tropical paradise famous for its beautiful beaches, vibrant nightlife, and delicious seafood.',
    },
    {
      'name': 'Sydney',
      'country': 'Australia',
      'price': 48899.0,
      'image':
          'https://images.unsplash.com/photo-1624138784614-87fd1b6528f8?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8c3lkbmV5JTIwY2l0eXxlbnwwfHwwfHx8MA%3D%3D&fm=jpg&q=60&w=3000',
      'desc':
          'Home to the iconic Sydney Opera House and Harbour Bridge — a mix of beaches, culture, and adventure.',
    },
    {
      'name': 'Auckland',
      'country': 'New Zealand',
      'price': 39999.0,
      'image':
          'https://images.contentstack.io/v3/assets/blt06f605a34f1194ff/blt1b78662a488a43f6/685830b6fc1ae8dcef805fb3/iStock-2164107041-2-HEADER_MOBILE.jpg?fit=crop&disable=upscale&auto=webp&quality=60&crop=smart',
      'desc':
          'A land of natural wonders — from snow-capped mountains to serene lakes and breathtaking landscapes.',
    },
  ];

  List<Map<String, dynamic>> favorites = [];

  void toggleFavorite(Map<String, dynamic> destination) {
    setState(() {
      if (favorites.contains(destination)) {
        favorites.remove(destination);
      } else {
        favorites.add(destination);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Travel Companion 🌴"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FavoritesPage(favorites: favorites),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          final place = destinations[index];
          final isFav = favorites.contains(place);

          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 4,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    place['image'],
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(
                            height: 180,
                            child: Center(
                                child: Text(
                              "Image failed to load ❌",
                              style: TextStyle(color: Colors.red),
                            ))),
                  ),
                ),
                ListTile(
                  title: Text(place['name'],
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                  subtitle: Text("${place['country']} • ₹${place['price']}"),
                  trailing: IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.grey,
                    ),
                    onPressed: () => toggleFavorite(place),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DestinationDetailPage(
                          destination: place,
                          isFavorite: isFav,
                          toggleFavorite: () => toggleFavorite(place),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class DestinationDetailPage extends StatelessWidget {
  final Map<String, dynamic> destination;
  final bool isFavorite;
  final VoidCallback toggleFavorite;

  const DestinationDetailPage({
    required this.destination,
    required this.isFavorite,
    required this.toggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(destination['name']),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.white,
            ),
            onPressed: toggleFavorite,
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(destination['image'],
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const SizedBox(
                    height: 250,
                    child: Center(
                        child: Text(
                      "Image failed to load ❌",
                      style: TextStyle(color: Colors.red),
                    )),
                  )),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              destination['name'],
              style:
                  const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              destination['desc'],
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.flight_takeoff),
              label: Text("Book Trip for ₹${destination['price']}"),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.teal,
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text("Trip to ${destination['name']} booked! ✈"),
                ));
              },
            ),
          ),
        ],
      ),
    );
  }
}

class FavoritesPage extends StatelessWidget {
  final List<Map<String, dynamic>> favorites;

  const FavoritesPage({required this.favorites});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorite Destinations ❤")),
      body: favorites.isEmpty
          ? const Center(
              child: Text(
                "No favorites added yet!",
                style: TextStyle(color: Colors.grey, fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final fav = favorites[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  elevation: 3,
                  child: ListTile(
                    leading: Image.network(fav['image'], width: 60),
                    title: Text(fav['name']),
                    subtitle: Text(fav['country']),
                  ),
                );
              },
            ),
    );
  }
}