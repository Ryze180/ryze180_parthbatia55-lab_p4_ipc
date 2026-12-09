import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ca.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ca'),
    Locale('en'),
    Locale('es'),
  ];

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'Festival Registration'**
  String get appTitle;

  /// No description provided for @formTitle.
  ///
  /// In en, this message translates to:
  /// **'Festival sign-up'**
  String get formTitle;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get nameLabel;

  /// No description provided for @nameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get nameEmpty;

  /// No description provided for @nameShort.
  ///
  /// In en, this message translates to:
  /// **'The name is too short'**
  String get nameShort;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get emailInvalid;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneLabel;

  /// No description provided for @phoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'The phone number must have 9 digits'**
  String get phoneInvalid;

  /// No description provided for @eventDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Event date'**
  String get eventDateLabel;

  /// No description provided for @eventDateHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to choose'**
  String get eventDateHint;

  /// No description provided for @ticketTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Ticket type'**
  String get ticketTypeLabel;

  /// No description provided for @ticketTypeError.
  ///
  /// In en, this message translates to:
  /// **'Choose a ticket type'**
  String get ticketTypeError;

  /// No description provided for @zoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Preferred area'**
  String get zoneLabel;

  /// No description provided for @zoneError.
  ///
  /// In en, this message translates to:
  /// **'Choose an area'**
  String get zoneError;

  /// No description provided for @ticketGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get ticketGeneral;

  /// No description provided for @ticketVip.
  ///
  /// In en, this message translates to:
  /// **'VIP'**
  String get ticketVip;

  /// No description provided for @ticketPass.
  ///
  /// In en, this message translates to:
  /// **'3-day pass'**
  String get ticketPass;

  /// No description provided for @zoneFloor.
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get zoneFloor;

  /// No description provided for @zoneStandA.
  ///
  /// In en, this message translates to:
  /// **'Stand A'**
  String get zoneStandA;

  /// No description provided for @zoneStandB.
  ///
  /// In en, this message translates to:
  /// **'Stand B'**
  String get zoneStandB;

  /// No description provided for @zoneBox.
  ///
  /// In en, this message translates to:
  /// **'Box'**
  String get zoneBox;

  /// No description provided for @acceptTerms.
  ///
  /// In en, this message translates to:
  /// **'I accept the terms and the privacy policy'**
  String get acceptTerms;

  /// No description provided for @submitButton.
  ///
  /// In en, this message translates to:
  /// **'Sign me up'**
  String get submitButton;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Missing information'**
  String get errorTitle;

  /// No description provided for @errorNoDate.
  ///
  /// In en, this message translates to:
  /// **'Choose the event date'**
  String get errorNoDate;

  /// No description provided for @errorNoTerms.
  ///
  /// In en, this message translates to:
  /// **'You must accept the terms and conditions'**
  String get errorNoTerms;

  /// No description provided for @okButton.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get okButton;

  /// No description provided for @confirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm registration'**
  String get confirmTitle;

  /// No description provided for @confirmQuestion.
  ///
  /// In en, this message translates to:
  /// **'Is the information correct?'**
  String get confirmQuestion;

  /// No description provided for @correctButton.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get correctButton;

  /// No description provided for @confirmButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirmButton;

  /// No description provided for @summaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Registration complete'**
  String get summaryTitle;

  /// No description provided for @summaryHeader.
  ///
  /// In en, this message translates to:
  /// **'You\'re in!'**
  String get summaryHeader;

  /// No description provided for @priceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get priceLabel;

  /// No description provided for @newRegistration.
  ///
  /// In en, this message translates to:
  /// **'New registration'**
  String get newRegistration;

  /// No description provided for @languageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get languageTooltip;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ca', 'en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ca':
      return AppLocalizationsCa();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
