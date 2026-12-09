import 'package:material_ui/material_ui.dart';

/// Guía de layout: fila con los botones CALL, ROUTE y SHARE.
class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key, required this.siteName});

  final String siteName;

  void _mostrar(BuildContext context, String mensaje) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(mensaje), duration: const Duration(seconds: 1)));
  }

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.primary;
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(
            color: color,
            icon: Icons.call,
            label: 'CALL',
            onTap: () => _mostrar(context, 'Llamar a $siteName'),
          ),
          ButtonWithText(
            color: color,
            icon: Icons.near_me,
            label: 'ROUTE',
            onTap: () => _mostrar(context, 'Ruta a $siteName'),
          ),
          ButtonWithText(
            color: color,
            icon: Icons.share,
            label: 'SHARE',
            onTap: () => _mostrar(context, 'Compartir $siteName'),
          ),
        ],
      ),
    );
  }
}

/// Un ícono con su texto debajo.
class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final Color color;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                label,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
