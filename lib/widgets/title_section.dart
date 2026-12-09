import 'package:material_ui/material_ui.dart';

import 'favorite_widget.dart';

/// Guía de layout: nombre y ubicación a la izquierda, estrella a la derecha.
class TitleSection extends StatelessWidget {
  const TitleSection({
    super.key,
    required this.name,
    required this.location,
    required this.isFavorited,
    required this.onFavoriteChanged,
  });

  final String name;
  final String location;
  final bool isFavorited;
  final ValueChanged<bool> onFavoriteChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            // Expanded estira la columna para usar el espacio libre de la fila
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                Text(location, style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          ),
          // Guía de interactividad: el Icon y el Text('41') se reemplazan por FavoriteWidget
          FavoriteWidget(isFavorited: isFavorited, onChanged: onFavoriteChanged),
        ],
      ),
    );
  }
}
