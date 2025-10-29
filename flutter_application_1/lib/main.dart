import 'package:flutter/material.dart'
    hide CarouselController; // Menyembunyikan CarouselController Flutter
import 'package:carousel_slider/carousel_slider.dart'; // Mengimpor semua fungsionalitas slider
// Hapus: import 'package:carousel_slider/carousel_controller.dart'; // Baris ini tidak diperlukan dan menyebabkan konflik
import 'dart:math' as math;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Layout Film',
      theme: ThemeData.dark().copyWith(
        // Tema gelap dan background hitam
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const MovieHomeScreen(),
    );
  }
}

class MovieHomeScreen extends StatelessWidget {
  const MovieHomeScreen({super.key});

  // --- DAFTAR PATH ASET GAMBAR (Sesuai dengan file Anda) ---
  final List<String> trendingMovies = const [
    'assets/joker.jpg',
    'assets/open2eimer.jpg',
    'assets/spiderman.jpg',
  ];

  final List<String> popularMovies = const [
    'assets/starwars.jpg',
    'assets/disney.jpg',
    'assets/zootopia.jpg',
  ];

  final List<String> topRatedMovies = const [
    'assets/deadpoolwolverine.jpg',
    'assets/ballerina.jpg',
    'assets/harrypotter.jpg',
  ];
  // -----------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    // Layout TANPA navigasi
    return Scaffold(
      // AppBar dengan teks 'Now Playing'
      appBar: AppBar(
        title: const Text('Now Playing',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      // Konten halaman dapat digulir
      body: ListView(
        children: <Widget>[
          // 1. Bagian NOW PLAYING (Slider)
          _buildNowPlayingSlider(context),

          // 2. Bagian TRENDING
          _buildSectionHeader('Trending'),
          _buildHorizontalPosterList(trendingMovies),

          // 3. Bagian POPULAR
          _buildSectionHeader('Popular'),
          _buildHorizontalPosterList(popularMovies),

          // 4. Bagian TOP RATED
          _buildSectionHeader('Top Rated'),
          _buildHorizontalPosterList(topRatedMovies),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // --- Widget Pembantu (Helper Widgets) ---

  // Membuat Header Section (Trending, Popular, Top Rated)
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text(
            'More', // Teks "More"
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // Membuat Daftar Poster Horizontal (Scrollable)
  Widget _buildHorizontalPosterList(List<String> posters) {
    return SizedBox(
      height: 180, // Tinggi yang ditentukan untuk daftar poster
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: posters.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(left: index == 0 ? 15 : 10, right: 5),
            width: 120,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                posters[index],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey.shade800,
                  alignment: Alignment.center,
                  child: const Text('Poster Error',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 10)),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Membuat Widget Slider untuk "Now Playing"
  Widget _buildNowPlayingSlider(BuildContext context) {
    // Daftar item yang akan di-slide
    final List<Widget> sliderItems = [
      // Konten utama slider (Poster Deadpool & Wolverine)
      Builder(
        builder: (BuildContext context) {
          return Container(
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.symmetric(horizontal: 5.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  // 1. Gambar Poster Penuh
                  Image.asset(
                    'assets/deadpoolwolverine.jpg', // Ganti dengan aset yang Anda pilih
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    // Tambahkan errorBuilder agar lebih robust
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: Colors.grey.shade900,
                      alignment: Alignment.center,
                      child: const Text('Poster Error',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 14)),
                    ),
                  ),

                  // 1.5. OVERLAY GRADIENT HITAM
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black87,
                        ],
                        stops: const [0.6, 1.0],
                      ),
                    ),
                  ),

                  // 2. GARIS PEDANG SILANG (Placeholder visual)
                  Positioned.fill(
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Garis Pertama (miring ke kanan)
                          Transform.rotate(
                            angle: math.pi / 4, // 45 derajat
                            child: Container(
                              width: 200,
                              height: 5,
                              color: Colors.white70,
                            ),
                          ),
                          // Garis Kedua (miring ke kiri)
                          Transform.rotate(
                            angle: -math.pi / 4, // -45 derajat
                            child: Container(
                              width: 200,
                              height: 5,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // 3. Teks Detail di Kiri Bawah Poster
                  Positioned(
                    left: 20,
                    bottom: 20,
                    right: 20,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Deadpool & Wolverine',
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Yorem ipsum dolor sit amet,\nconsectetur adipisci',
                          style: TextStyle(fontSize: 14, color: Colors.white70),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),

                  // 4. Tombol Play/Arrow Kanan di Kanan Bawah Poster
                  Positioned(
                    right: 20,
                    bottom: 20,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(10),
                      child: const Icon(Icons.arrow_forward_ios,
                          color: Colors.black, size: 20), // Ikon ">"
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ];

    return CarouselSlider(
      options: CarouselOptions(
        height: 400.0,
        autoPlay: false,
        enlargeCenterPage: true,
        viewportFraction: 0.9,
        aspectRatio: 16 / 9,
      ),
      items: sliderItems, // Menggunakan list item yang sudah didefinisikan
    );
  }
}
