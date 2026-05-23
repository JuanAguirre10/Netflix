import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ===================== APP =====================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // ===================== TEMA GLOBAL =====================
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        colorScheme: const ColorScheme.dark(primary: Colors.red),
        fontFamily: 'Roboto',
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),

      // ===================== RUTAS =====================
      initialRoute: '/',
      routes: {
        '/': (context) => const NetflixPage(),
      },
    );
  }
}

// ===================== LISTAS Y MAPAS =====================

final List<Map<String, String>> movies = [
  {
    "title": "Stranger Things",
    "image": "assets/images/stranger_things.jpg",
    "description":
        "Un grupo de amigos descubre secretos sobrenaturales en Hawkins, Indiana, cuando su amigo desaparece misteriosamente.",
    "genre": "Sci-Fi · Terror",
    "rating": "8.7",
    "year": "2016",
  },
  {
    "title": "Dark",
    "image": "assets/images/dark.jpg",
    "description":
        "Cuatro familias de una pequeña ciudad alemana se ven envueltas en una conspiración de viajes en el tiempo.",
    "genre": "Thriller · Ciencia Ficción",
    "rating": "8.8",
    "year": "2017",
  },
  {
    "title": "Wednesday",
    "image": "assets/images/wednesday.jpg",
    "description":
        "Merlina Addams investiga una serie de crímenes sobrenaturales en su nueva escuela, Nevermore Academy.",
    "genre": "Misterio · Comedia",
    "rating": "8.1",
    "year": "2022",
  },
  {
    "title": "Breaking Bad",
    "image": "assets/images/breaking_bad.jpg",
    "description":
        "Un profesor de química se convierte en un poderoso fabricante de metanfetamina tras ser diagnosticado con cáncer.",
    "genre": "Drama · Crimen",
    "rating": "9.5",
    "year": "2008",
  },
  {
    "title": "Peaky Blinders",
    "image": "assets/images/peaky_blinders.jpg",
    "description":
        "La peligrosa familia Shelby domina el mundo criminal de Birmingham tras la Primera Guerra Mundial.",
    "genre": "Drama · Crimen",
    "rating": "8.8",
    "year": "2013",
  },
  {
    "title": "Money Heist",
    "image": "assets/images/money_heist.jpg",
    "description":
        "Un misterioso criminal llamado El Profesor planea el robo más elaborado de la historia de España.",
    "genre": "Acción · Thriller",
    "rating": "8.2",
    "year": "2017",
  },
  {
    "title": "Arcane",
    "image": "assets/images/arcane.jpg",
    "description":
        "Una guerra de ideales entre las ciudades gemelas de Piltover y Zaun, nacida del caos que crean dos hermanas.",
    "genre": "Animación · Fantasía",
    "rating": "9.0",
    "year": "2021",
  },
  {
    "title": "The Witcher",
    "image": "assets/images/the_witcher.jpg",
    "description":
        "Geralt de Rivia, un cazador de monstruos mutante, lucha por encontrar su lugar en un mundo donde los humanos son peores que las bestias.",
    "genre": "Fantasía · Acción",
    "rating": "8.2",
    "year": "2019",
  },
];

final List<Map<String, dynamic>> categories = [
  {"name": "Tendencias",          "icon": Icons.local_fire_department},
  {"name": "Películas de Acción", "icon": Icons.movie},
  {"name": "Series de Drama",     "icon": Icons.tv},
  {"name": "Mis Favoritos",       "icon": Icons.favorite},
  {"name": "Nuevos Lanzamientos", "icon": Icons.new_releases},
];

// ===================== HOME =====================

class NetflixPage extends StatelessWidget {
  const NetflixPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // ===================== APPBAR =====================
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "NETFLIX",
          style: TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
            fontSize: 30,
            letterSpacing: 3,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(Icons.search, size: 30),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ===================== BANNER =====================
            _buildBanner(),

            const SizedBox(height: 25),

            // ===================== LISTVIEW - Popular =====================
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                "Popular en Netflix",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            _buildMoviesListView(context),

            const SizedBox(height: 25),

            // ===================== LISTVIEW - Seguir viendo =====================
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                "Seguir Viendo",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            _buildContinueWatchingList(context),

            const SizedBox(height: 25),

            // ===================== LISTTILES - Categorías =====================
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                "Categorías",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            _buildCategoriesList(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Stack(
      children: [
        SizedBox(
          height: 450,
          width: double.infinity,
          child: _movieImage(movies[0]["image"]!, BoxFit.cover),
        ),
        Container(
          height: 450,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                Colors.black,
                Colors.black.withValues(alpha: 0.2),
                Colors.transparent,
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 90,
          left: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "STRANGER\nTHINGS",
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  height: 1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "${movies[0]["genre"]} · ${movies[0]["year"]}",
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 30,
          left: 20,
          child: Row(
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                onPressed: () {},
                icon: const Icon(Icons.play_arrow),
                label: const Text(
                  "Reproducir",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[800],
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                onPressed: () {},
                icon: const Icon(Icons.info_outline),
                label: const Text("Info"),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ===================== LISTVIEW - Cards de películas =====================

  Widget _buildMoviesListView(BuildContext context) {
    return SizedBox(
      height: 310,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        itemBuilder: (context, index) {
          return GestureDetector(

            // ===================== RUTA =====================
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(movie: movies[index]),
                ),
              );
            },
            child: _buildMovieCard(movies[index]),
          );
        },
      ),
    );
  }

  // ===================== CARD =====================

  Widget _buildMovieCard(Map<String, String> movie) {
    return Container(
      width: 185,
      margin: const EdgeInsets.only(left: 15),
      child: Card(
        elevation: 10,
        color: Colors.grey[900],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: _movieImage(movie["image"]!, BoxFit.cover, height: 220),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie["title"]!,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 15),
                      const SizedBox(width: 4),
                      Text(
                        movie["rating"] ?? "",
                        style: const TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const Spacer(),
                      Text(
                        movie["year"] ?? "",
                        style: const TextStyle(color: Colors.white54, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===================== LISTVIEW - Seguir viendo =====================

  Widget _buildContinueWatchingList(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(movie: movies[index]),
                ),
              );
            },
            child: Container(
              width: 195,
              margin: const EdgeInsets.only(left: 15),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _movieImage(movies[index]["image"]!, BoxFit.cover),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.85),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 8,
                      left: 8,
                      right: 8,
                      child: Text(
                        movies[index]["title"]!,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ===================== LISTTILES - Categorías =====================

  Widget _buildCategoriesList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: categories.length,
      separatorBuilder: (_, __) => const SizedBox(height: 4),
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 15),
          color: Colors.grey[900],
          child: ListTile(
            leading: Icon(
              categories[index]["icon"] as IconData,
              color: Colors.red,
            ),
            title: Text(
              categories[index]["name"] as String,
              style: const TextStyle(fontSize: 16),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              if (index == 0) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MoviesListPage(
                      title: categories[index]["name"] as String,
                    ),
                  ),
                );
              }
            },
          ),
        );
      },
    );
  }

  Widget _movieImage(String path, BoxFit fit, {double? height}) {
    return Image.asset(
      path,
      fit: fit,
      height: height,
      width: double.infinity,
      errorBuilder: (_, __, err) => Container(
        height: height ?? 120,
        color: Colors.grey[850],
        child: const Center(
          child: Icon(Icons.movie, color: Colors.grey, size: 48),
        ),
      ),
    );
  }
}

// ===================== DETALLE =====================

class DetailPage extends StatelessWidget {
  final Map<String, String> movie;

  const DetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // ===================== IMAGEN =====================
          SizedBox(
            height: 480,
            width: double.infinity,
            child: Image.asset(
              movie["image"]!,
              fit: BoxFit.cover,
              errorBuilder: (_, __, err) => Container(
                color: Colors.grey[850],
                child: const Icon(Icons.movie, color: Colors.grey, size: 80),
              ),
            ),
          ),

          Container(
            height: 480,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black, Colors.transparent],
              ),
            ),
          ),

          SafeArea(
            child: IconButton(
              icon: const Icon(Icons.arrow_back, size: 30),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: const BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    movie["title"]!,
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 6),
                      Text(
                        movie["rating"] ?? "",
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white38),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          movie["year"] ?? "",
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          movie["genre"] ?? "",
                          style: const TextStyle(color: Colors.white54, fontSize: 13),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  Text(
                    movie["description"]!,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.white70,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===================== LISTA DE PELÍCULAS =====================

class MoviesListPage extends StatelessWidget {
  final String title;

  const MoviesListPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(movie: movie),
                ),
              );
            },
            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              color: Colors.grey[900],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.horizontal(
                      left: Radius.circular(12),
                    ),
                    child: Image.asset(
                      movie["image"]!,
                      width: 100,
                      height: 130,
                      fit: BoxFit.cover,
                      errorBuilder: (context, err, stack) => Container(
                        width: 100,
                        height: 130,
                        color: Colors.grey[850],
                        child: const Icon(Icons.movie, color: Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movie["title"]!,
                          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 15),
                            const SizedBox(width: 4),
                            Text(
                              movie["rating"] ?? "",
                              style: const TextStyle(color: Colors.white70, fontSize: 13),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              movie["year"] ?? "",
                              style: const TextStyle(color: Colors.white54, fontSize: 13),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          movie["genre"] ?? "",
                          style: const TextStyle(color: Colors.red, fontSize: 12),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          movie["description"]!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white54),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
