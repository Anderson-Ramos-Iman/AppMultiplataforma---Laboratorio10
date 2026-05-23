import 'package:flutter/material.dart';

import '../widgets/category_section.dart';
import '../widgets/movie_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Opciones del menu horizontal superior.
  static const List<String> _menuItems = [
    'Series',
    'Peliculas',
    'Mi lista',
    'Tendencias',
  ];

  // Datos ficticios: mezcla imagenes locales y URLs para cumplir el laboratorio.
  static const List<MovieCardData> _trendingMovies = [
    MovieCardData(
      title: 'Costa Brava',
      subtitle: '2022 - Anime',
      imagePath: 'assets/images/movie1.jpg',
    ),
    MovieCardData(
      title: 'Codigo Andino',
      subtitle: 'Accion - Peru',
      imagePath: 'https://picsum.photos/id/1011/400/600',
      isNetwork: true,
    ),
    MovieCardData(
      title: 'Casa de Papel',
      subtitle: '2021 - Suspenso',
      imagePath: 'assets/images/movie2.jpg',
    ),
    MovieCardData(
      title: 'Rumbo Sur',
      subtitle: 'Aventura',
      imagePath: 'https://picsum.photos/id/1025/400/600',
      isNetwork: true,
    ),
  ];

  static const List<MovieCardData> _peruMovies = [
    MovieCardData(
      title: 'YOU',
      subtitle: '2025 - Sombrio',
      imagePath: 'assets/images/movie3.jpg',
    ),
    MovieCardData(
      title: 'Valle Secreto',
      subtitle: '2024 - Misterio',
      imagePath: 'https://picsum.photos/id/1035/400/600',
      isNetwork: true,
    ),
    MovieCardData(
      title: 'JAMES',
      subtitle: '2026 - Inspirador',
      imagePath: 'assets/images/movie4.jpg',
    ),
    MovieCardData(
      title: 'Ruta Pacifico',
      subtitle: 'Documental',
      imagePath: 'https://picsum.photos/id/1043/400/600',
      isNetwork: true,
    ),
  ];

  static const List<MovieCardData> _exclusiveMovies = [
    MovieCardData(
      title: 'Proyecto Aurora',
      subtitle: 'Original - Sci-fi',
      imagePath: 'https://picsum.photos/id/1050/400/600',
      isNetwork: true,
    ),
    MovieCardData(
      title: 'Spider-Man Lejos de Casa',
      subtitle: '2019 - Emocionante',
      imagePath: 'assets/images/movie5.jpg',
    ),
    MovieCardData(
      title: 'Archivo Cero',
      subtitle: 'Thriller',
      imagePath: 'https://picsum.photos/id/1062/400/600',
      isNetwork: true,
    ),
    MovieCardData(
      title: 'Distrito Norte',
      subtitle: '2026 - Policial',
      imagePath: 'assets/images/movie3.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _TopBar(),
              const SizedBox(height: 10),
              _MenuBar(items: _menuItems),
              const SizedBox(height: 16),
              const _FeaturedBanner(),
              const SizedBox(height: 24),
              const CategorySection(
                title: 'Tendencias ahora',
                movies: _trendingMovies,
              ),
              const CategorySection(
                title: 'Populares en Peru',
                movies: _peruMovies,
              ),
              const CategorySection(
                title: 'Solo en la plataforma',
                movies: _exclusiveMovies,
              ),
              const SizedBox(height: 88),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const _StreamingBottomBar(),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 12, 0),
      child: Row(
        children: [
          const Text(
            'NETFLIX',
            style: TextStyle(
              fontFamily: 'BebasNeue',
              fontSize: 34,
              color: Color(0xFFE50914),
              letterSpacing: 0,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            tooltip: 'Buscar',
            icon: const Icon(Icons.search, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            tooltip: 'Perfil',
            icon: const Icon(Icons.account_circle, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _MenuBar extends StatelessWidget {
  const _MenuBar({required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: items.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: index == 0 ? Colors.white : const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white12),
            ),
            child: Text(
              items[index],
              style: TextStyle(
                fontFamily: 'Lato',
                color: index == 0 ? Colors.black : Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FeaturedBanner extends StatelessWidget {
  const _FeaturedBanner();

  @override
  Widget build(BuildContext context) {
    final bannerHeight = (MediaQuery.sizeOf(context).height * 0.48).clamp(
      360.0,
      470.0,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          height: bannerHeight,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Banner local declarado en pubspec.yaml.
              Image.asset(
                'assets/images/banner.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const _LocalImageFallback(iconSize: 54);
                },
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Color(0x99000000),
                      Color(0xEE000000),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 18,
                right: 18,
                bottom: 22,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Horizonte Callao',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Serie original - Drama - 2026',
                      style: TextStyle(
                        fontFamily: 'Lato',
                        fontSize: 13,
                        color: Colors.grey.shade300,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _BannerButton(
                            label: 'Reproducir',
                            icon: Icons.play_arrow,
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            onPressed: () {},
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _BannerButton(
                            label: 'Mi lista',
                            icon: Icons.add,
                            backgroundColor: const Color(0xB31F1F1F),
                            foregroundColor: Colors.white,
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BannerButton extends StatelessWidget {
  const _BannerButton({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 21),
      label: Text(
        label,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontFamily: 'Lato', fontWeight: FontWeight.w800),
      ),
      style: FilledButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        minimumSize: const Size.fromHeight(44),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );
  }
}

class _StreamingBottomBar extends StatelessWidget {
  const _StreamingBottomBar();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 6),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xEE1A1A1A), Color(0xFF090909), Color(0xFF000000)],
          ),
          border: Border(top: BorderSide(color: Color(0x22111111), width: 1)),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _FooterItem(
              icon: Icons.home_filled,
              label: 'Inicio',
              isSelected: true,
            ),
            _FooterItem(icon: Icons.search, label: 'Buscar'),
            _FooterItem(label: 'Mi Netflix', showAvatar: true),
          ],
        ),
      ),
    );
  }
}

class _FooterItem extends StatelessWidget {
  const _FooterItem({
    required this.label,
    this.icon,
    this.isSelected = false,
    this.showAvatar = false,
  });

  final String label;
  final IconData? icon;
  final bool isSelected;
  final bool showAvatar;

  @override
  Widget build(BuildContext context) {
    final itemColor = isSelected ? Colors.white : const Color(0xFF888888);

    return SizedBox(
      width: 78,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showAvatar)
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: const Color(0xFF4A4A4A),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFF777777), width: 1),
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                'assets/images/avatar.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.person,
                    size: 17,
                    color: Color(0xFFCBCBCB),
                  );
                },
              ),
            )
          else
            Icon(icon, size: 24, color: itemColor),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Lato',
              fontSize: 10.5,
              fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
              color: itemColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _LocalImageFallback extends StatelessWidget {
  const _LocalImageFallback({this.iconSize = 36});

  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF242424),
      alignment: Alignment.center,
      child: Icon(Icons.image_outlined, color: Colors.white54, size: iconSize),
    );
  }
}
