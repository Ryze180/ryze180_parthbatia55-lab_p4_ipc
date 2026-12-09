// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Registro Festival';

  @override
  String get formTitle => 'Inscripción al festival';

  @override
  String get nameLabel => 'Nombre completo';

  @override
  String get nameEmpty => 'Introduce tu nombre';

  @override
  String get nameShort => 'El nombre es demasiado corto';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get emailInvalid => 'Introduce un correo válido';

  @override
  String get phoneLabel => 'Teléfono';

  @override
  String get phoneInvalid => 'El teléfono debe tener 9 cifras';

  @override
  String get eventDateLabel => 'Fecha del evento';

  @override
  String get eventDateHint => 'Pulsa para elegir';

  @override
  String get ticketTypeLabel => 'Tipo de entrada';

  @override
  String get ticketTypeError => 'Elige un tipo de entrada';

  @override
  String get zoneLabel => 'Zona preferida';

  @override
  String get zoneError => 'Elige una zona';

  @override
  String get ticketGeneral => 'General';

  @override
  String get ticketVip => 'VIP';

  @override
  String get ticketPass => 'Abono 3 días';

  @override
  String get zoneFloor => 'Pista';

  @override
  String get zoneStandA => 'Grada A';

  @override
  String get zoneStandB => 'Grada B';

  @override
  String get zoneBox => 'Palco';

  @override
  String get acceptTerms => 'Acepto los términos y la política de privacidad';

  @override
  String get submitButton => 'Registrarme';

  @override
  String get errorTitle => 'Faltan datos';

  @override
  String get errorNoDate => 'Elige la fecha del evento';

  @override
  String get errorNoTerms => 'Debes aceptar los términos y condiciones';

  @override
  String get okButton => 'Vale';

  @override
  String get confirmTitle => 'Confirmar registro';

  @override
  String get confirmQuestion => '¿Los datos son correctos?';

  @override
  String get correctButton => 'Corregir';

  @override
  String get confirmButton => 'Confirmar';

  @override
  String get summaryTitle => 'Registro completado';

  @override
  String get summaryHeader => '¡Ya estás dentro!';

  @override
  String get priceLabel => 'Precio';

  @override
  String get newRegistration => 'Nuevo registro';

  @override
  String get languageTooltip => 'Cambiar idioma';
}
