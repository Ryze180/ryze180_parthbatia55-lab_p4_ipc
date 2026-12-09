import 'package:material_ui/material_ui.dart';

import '../models/registro.dart';
import '../utils/etiquetas.dart';

// Segunda pantalla: muestra la información del registro
class ResumenScreen extends StatelessWidget {
  final Registro registro;

  const ResumenScreen({super.key, required this.registro});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro completado')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/avatar.png'),
            ),
            const SizedBox(height: 16),
            Text(
              '¡Ya estás dentro!',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            _tarjetaDatos(),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.add),
              label: const Text('Nuevo registro'),
            ),
          ],
        ),
      ),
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
