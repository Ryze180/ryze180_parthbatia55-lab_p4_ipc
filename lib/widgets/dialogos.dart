import 'package:material_ui/material_ui.dart';

import '../models/registro.dart';
import '../utils/etiquetas.dart';

// Diálogo modal para revisar los datos antes de terminar el registro.
// Devuelve true si el usuario confirma y false si quiere corregir.
Future<bool> mostrarConfirmacion(BuildContext context, Registro registro) async {
  final resultado = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      title: const Text('Confirmar registro'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Nombre: ${registro.nombre}'),
          Text('Correo: ${registro.email}'),
          Text('Teléfono: ${registro.telefono}'),
          Text('Fecha: ${registro.fechaFormateada}'),
          Text('Entrada: ${nombreTipoEntrada(registro.tipoEntrada)}'),
          Text('Zona: ${nombreZona(registro.zona)}'),
          const SizedBox(height: 12),
          const Text('¿Los datos son correctos?'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Corregir'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text('Confirmar'),
        ),
      ],
    ),
  );
  return resultado ?? false;
}

// Diálogo modal para avisar de un error en el formulario
Future<void> mostrarError(BuildContext context, String mensaje) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      icon: const Icon(Icons.error_outline),
      title: const Text('Faltan datos'),
      content: Text(mensaje),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Vale'),
        ),
      ],
    ),
  );
}
