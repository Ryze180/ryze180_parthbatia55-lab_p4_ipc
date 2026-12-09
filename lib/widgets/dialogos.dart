import 'package:material_ui/material_ui.dart';

import '../generated/l10n/app_localizations.dart';
import '../models/registro.dart';
import '../utils/etiquetas.dart';

// Diálogo modal para revisar los datos antes de terminar el registro.
// Devuelve true si el usuario confirma y false si quiere corregir.
Future<bool> mostrarConfirmacion(BuildContext context, Registro registro) async {
  final t = AppLocalizations.of(context);

  final resultado = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      title: Text(t.confirmTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${t.nameLabel}: ${registro.nombre}'),
          Text('${t.emailLabel}: ${registro.email}'),
          Text('${t.phoneLabel}: ${registro.telefono}'),
          Text('${t.eventDateLabel}: ${registro.fechaFormateada}'),
          Text('${t.ticketTypeLabel}: '
              '${nombreTipoEntrada(t, registro.tipoEntrada)}'),
          Text('${t.zoneLabel}: ${nombreZona(t, registro.zona)}'),
          const SizedBox(height: 12),
          Text(t.confirmQuestion),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(t.correctButton),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(t.confirmButton),
        ),
      ],
    ),
  );
  return resultado ?? false;
}

// Diálogo modal para avisar de un error en el formulario
Future<void> mostrarError(BuildContext context, String mensaje) {
  final t = AppLocalizations.of(context);

  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      icon: const Icon(Icons.error_outline),
      title: Text(t.errorTitle),
      content: Text(mensaje),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text(t.okButton),
        ),
      ],
    ),
  );
}
