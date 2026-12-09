import 'package:material_ui/material_ui.dart';

import '../models/registro.dart';
import '../utils/etiquetas.dart';
import '../widgets/dialogos.dart';
import 'resumen_screen.dart';

// Pantalla principal: formulario de inscripción al festival
class FormularioScreen extends StatefulWidget {
  const FormularioScreen({super.key});

  @override
  State<FormularioScreen> createState() => _FormularioScreenState();
}

class _FormularioScreenState extends State<FormularioScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();

  DateTime? _fechaEvento;
  String? _tipoEntrada;
  String? _zona;
  bool _aceptaTerminos = false;

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _emailCtrl.dispose();
    _telefonoCtrl.dispose();
    super.dispose();
  }

  // Abre el calendario y guarda la fecha elegida
  Future<void> _elegirFecha() async {
    final hoy = DateUtils.dateOnly(DateTime.now());
    final fecha = await showDatePicker(
      context: context,
      initialDate: _fechaEvento ?? hoy,
      firstDate: hoy,
      lastDate: DateTime(hoy.year + 1, 12, 31),
    );
    if (fecha != null) {
      setState(() => _fechaEvento = fecha);
    }
  }

  String _formatearFecha(DateTime f) {
    final dia = f.day.toString().padLeft(2, '0');
    final mes = f.month.toString().padLeft(2, '0');
    return '$dia/$mes/${f.year}';
  }

  // Se ejecuta al pulsar "Registrarme"
  Future<void> _enviar() async {
    final camposCorrectos = _formKey.currentState!.validate();
    if (!camposCorrectos) return;

    if (_fechaEvento == null) {
      await mostrarError(context, 'Elige la fecha del evento');
      return;
    }
    if (!_aceptaTerminos) {
      await mostrarError(context, 'Debes aceptar los términos y condiciones');
      return;
    }

    // Guardamos los datos en el modelo
    final registro = Registro(
      nombre: _nombreCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      telefono: _telefonoCtrl.text.trim(),
      fechaEvento: _fechaEvento!,
      tipoEntrada: _tipoEntrada!,
      zona: _zona!,
      aceptaTerminos: _aceptaTerminos,
    );

    final confirmado = await mostrarConfirmacion(context, registro);
    if (!confirmado || !mounted) return;

    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ResumenScreen(registro: registro)),
    );
  }

  // ---------- Validadores ----------

  String? _validarNombre(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Introduce tu nombre';
    }
    if (valor.trim().length < 3) {
      return 'El nombre es demasiado corto';
    }
    return null;
  }

  String? _validarEmail(String? valor) {
    final regex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.]+$');
    if (valor == null || !regex.hasMatch(valor.trim())) {
      return 'Introduce un correo válido';
    }
    return null;
  }

  String? _validarTelefono(String? valor) {
    final regex = RegExp(r'^\d{9}$');
    if (valor == null || !regex.hasMatch(valor.trim())) {
      return 'El teléfono debe tener 9 cifras';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final ancho = MediaQuery.of(context).size.width;
    final margenLateral = ancho > 600 ? 64.0 : 16.0;

    return Scaffold(
      appBar: AppBar(title: const Text('Inscripción al festival')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: margenLateral, vertical: 16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nombreCtrl,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Nombre completo',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: _validarNombre,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Correo electrónico',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: _validarEmail,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _telefonoCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Teléfono',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
                validator: _validarTelefono,
              ),
              const SizedBox(height: 12),
              // Selector de fecha
              InkWell(
                onTap: _elegirFecha,
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Fecha del evento',
                    prefixIcon: Icon(Icons.calendar_today),
                    border: OutlineInputBorder(),
                  ),
                  child: Text(
                    _fechaEvento == null
                        ? 'Pulsa para elegir'
                        : _formatearFecha(_fechaEvento!),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _tipoEntrada,
                decoration: const InputDecoration(
                  labelText: 'Tipo de entrada',
                  prefixIcon: Icon(Icons.confirmation_number),
                  border: OutlineInputBorder(),
                ),
                items: Registro.tiposEntrada
                    .map((clave) => DropdownMenuItem(
                          value: clave,
                          child: Text(nombreTipoEntrada(clave)),
                        ))
                    .toList(),
                onChanged: (valor) => setState(() => _tipoEntrada = valor),
                validator: (valor) =>
                    valor == null ? 'Elige un tipo de entrada' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _zona,
                decoration: const InputDecoration(
                  labelText: 'Zona preferida',
                  prefixIcon: Icon(Icons.event_seat),
                  border: OutlineInputBorder(),
                ),
                items: Registro.zonas
                    .map((clave) => DropdownMenuItem(
                          value: clave,
                          child: Text(nombreZona(clave)),
                        ))
                    .toList(),
                onChanged: (valor) => setState(() => _zona = valor),
                validator: (valor) => valor == null ? 'Elige una zona' : null,
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                value: _aceptaTerminos,
                onChanged: (valor) =>
                    setState(() => _aceptaTerminos = valor ?? false),
                title: const Text(
                    'Acepto los términos y la política de privacidad'),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _enviar,
                icon: const Icon(Icons.send),
                label: const Text('Registrarme'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
