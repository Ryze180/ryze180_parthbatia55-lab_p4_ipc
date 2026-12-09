import 'package:material_ui/material_ui.dart';

import '../models/registro.dart';
import '../utils/etiquetas.dart';

// Segunda pantalla: muestra la información del registro.
// Es responsive: en vertical va todo en columna y en horizontal
// la foto queda a la izquierda y los datos a la derecha.
class ResumenScreen extends StatelessWidget {
  final Registro registro;

  const ResumenScreen({super.key, required this.registro});

  @override
  Widget build(BuildContext context) {
    final tamano = MediaQuery.of(context).size;
    // El tamaño de la foto depende del lado más corto de la pantalla
    final radioFoto = (tamano.shortestSide * 0.18).clamp(40.0, 90.0);
    // En pantallas grandes (tablet) no dejamos que el contenido se estire
    final anchoMaximo = tamano.width > 900 ? 800.0 : double.infinity;

    return Scaffold(
      appBar: AppBar(title: const Text('Registro completado')),
      body: OrientationBuilder(
        builder: (context, orientacion) {
          final esHorizontal = orientacion == Orientation.landscape;

          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: anchoMaximo),
              child: SingleChildScrollView(
                padding: EdgeInsets.all(esHorizontal ? 16 : 24),
                child: esHorizontal
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 2,
                            child: _cabecera(context, radioFoto),
                          ),
                          const SizedBox(width: 16),
                          Expanded(flex: 3, child: _tarjetaDatos()),
                        ],
                      )
                    : Column(
                        children: [
                          _cabecera(context, radioFoto),
                          const SizedBox(height: 16),
                          _tarjetaDatos(),
                        ],
                      ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Foto de perfil, saludo y botón para volver
  Widget _cabecera(BuildContext context, double radioFoto) {
    return Column(
      children: [
        CircleAvatar(
          radius: radioFoto,
          backgroundImage: const AssetImage('assets/images/avatar.png'),
        ),
        const SizedBox(height: 16),
        Text(
          '¡Ya estás dentro!',
          style: Theme.of(context).textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.add),
          label: const Text('Nuevo registro'),
        ),
      ],
    );
  }

  Widget _tarjetaDatos() {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Nombre'),
            subtitle: Text(registro.nombre),
          ),
          ListTile(
            leading: const Icon(Icons.email),
            title: const Text('Correo'),
            subtitle: Text(registro.email),
          ),
          ListTile(
            leading: const Icon(Icons.phone),
            title: const Text('Teléfono'),
            subtitle: Text(registro.telefono),
          ),
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text('Fecha del evento'),
            subtitle: Text(registro.fechaFormateada),
          ),
          ListTile(
            leading: const Icon(Icons.confirmation_number),
            title: const Text('Entrada'),
            subtitle: Text(nombreTipoEntrada(registro.tipoEntrada)),
          ),
          ListTile(
            leading: const Icon(Icons.event_seat),
            title: const Text('Zona'),
            subtitle: Text(nombreZona(registro.zona)),
          ),
          ListTile(
            leading: const Icon(Icons.euro),
            title: const Text('Precio'),
            subtitle: Text('${registro.precio.toStringAsFixed(2)} €'),
          ),
        ],
      ),
    );
  }
}
