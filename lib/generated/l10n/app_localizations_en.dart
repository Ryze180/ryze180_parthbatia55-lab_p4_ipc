// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Festival Registration';

  @override
  String get formTitle => 'Festival sign-up';

  @override
  String get nameLabel => 'Full name';

  @override
  String get nameEmpty => 'Enter your name';

  @override
  String get nameShort => 'The name is too short';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailInvalid => 'Enter a valid email';

  @override
  String get phoneLabel => 'Phone';

  @override
  String get phoneInvalid => 'The phone number must have 9 digits';

  @override
  String get eventDateLabel => 'Event date';

  @override
  String get eventDateHint => 'Tap to choose';

  @override
  String get ticketTypeLabel => 'Ticket type';

  @override
  String get ticketTypeError => 'Choose a ticket type';

  @override
  String get zoneLabel => 'Preferred area';

  @override
  String get zoneError => 'Choose an area';

  @override
  String get ticketGeneral => 'General';

  @override
  String get ticketVip => 'VIP';

  @override
  String get ticketPass => '3-day pass';

  @override
  String get zoneFloor => 'Floor';

  @override
  String get zoneStandA => 'Stand A';

  @override
  String get zoneStandB => 'Stand B';

  @override
  String get zoneBox => 'Box';

  @override
  String get acceptTerms => 'I accept the terms and the privacy policy';

  @override
  String get submitButton => 'Sign me up';

  @override
  String get errorTitle => 'Missing information';

  @override
  String get errorNoDate => 'Choose the event date';

  @override
  String get errorNoTerms => 'You must accept the terms and conditions';

  @override
  String get okButton => 'OK';

  @override
  String get confirmTitle => 'Confirm registration';

  @override
  String get confirmQuestion => 'Is the information correct?';

  @override
  String get correctButton => 'Edit';

  @override
  String get confirmButton => 'Confirm';

  @override
  String get summaryTitle => 'Registration complete';

  @override
  String get summaryHeader => 'You\'re in!';

  @override
  String get priceLabel => 'Price';

  @override
  String get newRegistration => 'New registration';

  @override
  String get languageTooltip => 'Change language';
}
