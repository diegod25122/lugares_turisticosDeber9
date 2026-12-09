import 'package:material_ui/material_ui.dart';

/// Guía de interactividad: estrella con contador.
///
/// Usa el enfoque "el padre maneja el estado" (como TapboxB):
/// el widget no guarda nada, solo muestra [isFavorited] y avisa con
/// [onChanged]. Así SitiosPage recuerda los favoritos de los 10 sitios.
class FavoriteWidget extends StatelessWidget {
  const FavoriteWidget({super.key, required this.isFavorited, required this.onChanged});

  final bool isFavorited;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    // 41 personas ya lo marcaron, como en el tutorial; +1 si el usuario también
    final int favoriteCount = 41 + (isFavorited ? 1 : 0);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          padding: const EdgeInsets.all(0),
          alignment: Alignment.center,
          icon: Icon(isFavorited ? Icons.star : Icons.star_border),
          color: Colors.red[500],
          onPressed: () => onChanged(!isFavorited),
        ),
        // Ancho fijo para que el número no "salte" entre 41 y 42
        SizedBox(width: 18, child: Text('$favoriteCount')),
      ],
    );
  }
}
