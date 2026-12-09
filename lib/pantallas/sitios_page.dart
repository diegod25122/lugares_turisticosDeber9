import 'package:material_ui/material_ui.dart';

import '../datos/sitios_data.dart';
import '../modelos/sitio.dart';
import '../widgets/button_section.dart';
import '../widgets/image_section.dart';
import '../widgets/text_section.dart';
import '../widgets/title_section.dart';

/// Pantalla principal: los 10 sitios, uno por página.
///
/// Es el "padre" que maneja el estado de los favoritos (guía de
/// interactividad): guarda qué sitios están marcados y se los pasa a cada
/// FavoriteWidget.
class SitiosPage extends StatefulWidget {
  const SitiosPage({super.key, required this.title});

  final String title;

  @override
  State<SitiosPage> createState() => _SitiosPageState();
}

class _SitiosPageState extends State<SitiosPage> {
  final PageController _paginas = PageController(viewportFraction: 0.9);
  final Set<String> _favoritos = {};
  int _actual = 0;

  void _cambiarFavorito(Sitio sitio, bool esFavorito) {
    setState(() {
      if (esFavorito) {
        _favoritos.add(sitio.nombre);
      } else {
        _favoritos.remove(sitio.nombre);
      }
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(esFavorito
            ? '${sitio.nombre} añadido a favoritos'
            : '${sitio.nombre} quitado de favoritos'),
        duration: const Duration(seconds: 1),
      ));
  }

  void _irA(int pagina) {
    _paginas.animateToPage(
      pagina,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _paginas.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final esquema = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: esquema.primary,
        foregroundColor: esquema.onPrimary,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                const Icon(Icons.star),
                const SizedBox(width: 4),
                Text('${_favoritos.length}'),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _paginas,
              itemCount: sitios.length,
              onPageChanged: (i) => setState(() => _actual = i),
              itemBuilder: (context, i) {
                final sitio = sitios[i];
                return Card(
                  clipBehavior: Clip.antiAlias,
                  margin: const EdgeInsets.fromLTRB(6, 16, 6, 8),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        ImageSection(image: sitio.imagen),
                        TitleSection(
                          name: sitio.nombre,
                          location: sitio.ubicacion,
                          isFavorited: _favoritos.contains(sitio.nombre),
                          onFavoriteChanged: (valor) => _cambiarFavorito(sitio, valor),
                        ),
                        ButtonSection(siteName: sitio.nombre),
                        TextSection(description: sitio.descripcion),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
            child: Row(
              children: [
                IconButton(
                  tooltip: 'Anterior',
                  icon: const Icon(Icons.chevron_left),
                  onPressed: _actual > 0 ? () => _irA(_actual - 1) : null,
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (int i = 0; i < sitios.length; i++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: i == _actual ? 18 : 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: i == _actual ? esquema.primary : esquema.outlineVariant,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Siguiente',
                  icon: const Icon(Icons.chevron_right),
                  onPressed: _actual < sitios.length - 1 ? () => _irA(_actual + 1) : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
