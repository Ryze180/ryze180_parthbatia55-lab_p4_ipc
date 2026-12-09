// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get appTitle => 'Registre Festival';

  @override
  String get formTitle => 'Inscripció al festival';

  @override
  String get nameLabel => 'Nom complet';

  @override
  String get nameEmpty => 'Introdueix el teu nom';

  @override
  String get nameShort => 'El nom és massa curt';

  @override
  String get emailLabel => 'Correu electrònic';

  @override
  String get emailInvalid => 'Introdueix un correu vàlid';

  @override
  String get phoneLabel => 'Telèfon';

  @override
  String get phoneInvalid => 'El telèfon ha de tindre 9 xifres';

  @override
  String get eventDateLabel => 'Data de l\'esdeveniment';

  @override
  String get eventDateHint => 'Prem per a triar';

  @override
  String get ticketTypeLabel => 'Tipus d\'entrada';

  @override
  String get ticketTypeError => 'Tria un tipus d\'entrada';

  @override
  String get zoneLabel => 'Zona preferida';

  @override
  String get zoneError => 'Tria una zona';

  @override
  String get ticketGeneral => 'General';

  @override
  String get ticketVip => 'VIP';

  @override
  String get ticketPass => 'Abonament 3 dies';

  @override
  String get zoneFloor => 'Pista';

  @override
  String get zoneStandA => 'Graderia A';

  @override
  String get zoneStandB => 'Graderia B';

  @override
  String get zoneBox => 'Llotja';

  @override
  String get acceptTerms => 'Accepte els termes i la política de privacitat';

  @override
  String get submitButton => 'Registrar-me';

  @override
  String get errorTitle => 'Falten dades';

  @override
  String get errorNoDate => 'Tria la data de l\'esdeveniment';

  @override
  String get errorNoTerms => 'Has d\'acceptar els termes i condicions';

  @override
  String get okButton => 'D\'acord';

  @override
  String get confirmTitle => 'Confirmar registre';

  @override
  String get confirmQuestion => 'Les dades són correctes?';

  @override
  String get correctButton => 'Corregir';

  @override
  String get confirmButton => 'Confirmar';

  @override
  String get summaryTitle => 'Registre completat';

  @override
  String get summaryHeader => 'Ja estàs dins!';

  @override
  String get priceLabel => 'Preu';

  @override
  String get newRegistration => 'Nou registre';

  @override
  String get languageTooltip => 'Canviar idioma';
}
