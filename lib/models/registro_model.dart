class RegistroEvento{
  final String nombre;
  final String correo;
  final String fechaEvento;
  final String categoria;
  final String preferencia;
  final bool aceptaTerminos;
  final String fotoPerfilUrl;

  const RegistroEvento({
    required this.nombre,
    required this.correo,
    required this.fechaEvento,
    required this.categoria,
    required this.preferencia,
    required this.aceptaTerminos,
    this.fotoPerfilUrl = 'https://i.postimg.cc/pdDBD4wv/vestido-Flores.jpg'
  });
}