import 'package:material_ui/material_ui.dart';

import '../generated/l10n/app_localizations.dart';
import '../models/registro.dart';
import '../utils/etiquetas.dart';
import '../widgets/dialogos.dart';
import 'resumen_screen.dart';

// Pantalla principal: formulario de inscripción al festival
class FormularioScreen extends StatefulWidget {
  // Función que recibe de MyApp para cambiar el idioma de toda la app
  final void Function(Locale) onCambiarIdioma;

  const FormularioScreen({super.key, required this.onCambiarIdioma});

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
    final t = AppLocalizations.of(context);
    final camposCorrectos = _formKey.currentState!.validate();
    if (!camposCorrectos) return;

    if (_fechaEvento == null) {
      await mostrarError(context, t.errorNoDate);
      return;
    }
    if (!_aceptaTerminos) {
      await mostrarError(context, t.errorNoTerms);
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
    final t = AppLocalizations.of(context);
    if (valor == null || valor.trim().isEmpty) {
      return t.nameEmpty;
    }
    if (valor.trim().length < 3) {
      return t.nameShort;
    }
    return null;
  }

  String? _validarEmail(String? valor) {
    final t = AppLocalizations.of(context);
    final regex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.]+$');
    if (valor == null || !regex.hasMatch(valor.trim())) {
      return t.emailInvalid;
    }
    return null;
  }

  String? _validarTelefono(String? valor) {
    final t = AppLocalizations.of(context);
    final regex = RegExp(r'^\d{9}$');
    if (valor == null || !regex.hasMatch(valor.trim())) {
      return t.phoneInvalid;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final ancho = MediaQuery.of(context).size.width;
    final margenLateral = ancho > 600 ? 64.0 : 16.0;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.formTitle),
        actions: [
          // Menú para elegir uno de los 3 idiomas
          PopupMenuButton<Locale>(
            icon: const Icon(Icons.language),
            tooltip: t.languageTooltip,
            onSelected: widget.onCambiarIdioma,
            itemBuilder: (context) => const [
              PopupMenuItem(value: Locale('es'), child: Text('Español')),
              PopupMenuItem(value: Locale('en'), child: Text('English')),
              PopupMenuItem(value: Locale('ca'), child: Text('Valencià')),
            ],
          ),
        ],
      ),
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
                decoration: InputDecoration(
                  labelText: t.nameLabel,
                  prefixIcon: const Icon(Icons.person),
                  border: const OutlineInputBorder(),
                ),
                validator: _validarNombre,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: t.emailLabel,
                  prefixIcon: const Icon(Icons.email),
                  border: const OutlineInputBorder(),
                ),
                validator: _validarEmail,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _telefonoCtrl,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: t.phoneLabel,
                  prefixIcon: const Icon(Icons.phone),
                  border: const OutlineInputBorder(),
                ),
                validator: _validarTelefono,
              ),
              const SizedBox(height: 12),
              // Selector de fecha
              InkWell(
                onTap: _elegirFecha,
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: t.eventDateLabel,
                    prefixIcon: const Icon(Icons.calendar_today),
                    border: const OutlineInputBorder(),
                  ),
                  child: Text(
                    _fechaEvento == null
                        ? t.eventDateHint
                        : _formatearFecha(_fechaEvento!),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _tipoEntrada,
                decoration: InputDecoration(
                  labelText: t.ticketTypeLabel,
                  prefixIcon: const Icon(Icons.confirmation_number),
                  border: const OutlineInputBorder(),
                ),
                items: Registro.tiposEntrada
                    .map((clave) => DropdownMenuItem(
                          value: clave,
                          child: Text(nombreTipoEntrada(t, clave)),
                        ))
                    .toList(),
                onChanged: (valor) => setState(() => _tipoEntrada = valor),
                validator: (valor) =>
                    valor == null ? t.ticketTypeError : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _zona,
                decoration: InputDecoration(
                  labelText: t.zoneLabel,
                  prefixIcon: const Icon(Icons.event_seat),
                  border: const OutlineInputBorder(),
                ),
                items: Registro.zonas
                    .map((clave) => DropdownMenuItem(
                          value: clave,
                          child: Text(nombreZona(t, clave)),
                        ))
                    .toList(),
                onChanged: (valor) => setState(() => _zona = valor),
                validator: (valor) => valor == null ? t.zoneError : null,
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                value: _aceptaTerminos,
                onChanged: (valor) =>
                    setState(() => _aceptaTerminos = valor ?? false),
                title: Text(t.acceptTerms),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _enviar,
                icon: const Icon(Icons.send),
                label: Text(t.submitButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
