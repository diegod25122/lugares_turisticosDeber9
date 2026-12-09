/// Modelo: los datos de un sitio turístico.
class Sitio {
  const Sitio({
    required this.nombre,
    required this.ubicacion,
    required this.descripcion,
    required this.imagen,
  });

  final String nombre;
  final String ubicacion;
  final String descripcion;

  /// Ruta del asset, por ejemplo 'images/chimborazo.jpg'.
  final String imagen;
}
