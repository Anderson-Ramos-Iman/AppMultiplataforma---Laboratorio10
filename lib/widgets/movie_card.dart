import 'package:flutter/material.dart';

class MovieCardData {
  const MovieCardData({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    this.isNetwork = false,
  });

  final String title;
  final String subtitle;
  final String imagePath;
  final bool isNetwork;
}

class MovieCard extends StatelessWidget {
  const MovieCard({super.key, required this.movie});

  final MovieCardData movie;

  @override
  Widget build(BuildContext context) {
    // El ancho cambia con la pantalla para mantener tarjetas moviles responsivas.
    final screenWidth = MediaQuery.sizeOf(context).width;
    final cardWidth = (screenWidth * 0.32).clamp(112.0, 150.0);

    return SizedBox(
      width: cardWidth,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: AspectRatio(
              aspectRatio: 0.68,
              child: movie.isNetwork
                  ? Image.network(
                      movie.imagePath,
                      fit: BoxFit.cover,
                      // Evita que la app se rompa si una imagen en nube falla.
                      errorBuilder: (context, error, stackTrace) {
                        return const _ImageFallback();
                      },
                    )
                  : Image.asset(
                      movie.imagePath,
                      fit: BoxFit.cover,
                      // Permite ejecutar el diseno aunque aun falten assets.
                      errorBuilder: (context, error, stackTrace) {
                        return const _ImageFallback();
                      },
                    ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            movie.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: 'Lato',
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            movie.subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Lato',
              fontSize: 11,
              color: Colors.grey.shade400,
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  const _ImageFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF242424),
      alignment: Alignment.center,
      child: const Icon(
        Icons.broken_image_outlined,
        color: Colors.white54,
        size: 32,
      ),
    );
  }
}
