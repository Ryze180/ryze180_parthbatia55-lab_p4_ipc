// Clase modelo con los datos de una inscripción al festival
class Registro {
  final String nombre;
  final String email;
  final String telefono;
  final DateTime fechaEvento;
  final String tipoEntrada; // 'general', 'vip' o 'abono'
  final String zona; // 'pista', 'gradaA', 'gradaB' o 'palco'
  final bool aceptaTerminos;

  const Registro({
    required this.nombre,
    required this.email,
    required this.telefono,
    required this.fechaEvento,
    required this.tipoEntrada,
    required this.zona,
    required this.aceptaTerminos,
  });

  // Valores posibles de los desplegables
  static const List<String> tiposEntrada = ['general', 'vip', 'abono'];
  static const List<String> zonas = ['pista', 'gradaA', 'gradaB', 'palco'];

  // Precio según el tipo de entrada
  double get precio {
    switch (tipoEntrada) {
      case 'vip':
        return 90;
      case 'abono':
        return 150;
      default:
        return 45;
    }
  }

  // Fecha en formato dd/mm/aaaa
  String get fechaFormateada {
    final dia = fechaEvento.day.toString().padLeft(2, '0');
    final mes = fechaEvento.month.toString().padLeft(2, '0');
    return '$dia/$mes/${fechaEvento.year}';
  }

  @override
  String toString() {
    return 'Registro(nombre: $nombre, email: $email, fecha: $fechaFormateada, '
        'entrada: $tipoEntrada, zona: $zona)';
  }
}
