// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Cuttie Studio - VIP Registration';

  @override
  String get subtituloEvento => 'Spring Runaway & Showroom';

  @override
  String get idiomaLabel => 'Language';

  @override
  String get nombreLabel => 'Full name';

  @override
  String get nombreError => 'Please enter your full name';

  @override
  String get correoLabel => 'Email address';

  @override
  String get correoError => 'Enter a valid email (e. g. ana@email.com)';

  @override
  String get fechaLabel => 'Event date';

  @override
  String get seleccionarFecha => 'Pick a date';

  @override
  String get fechaError => 'You must select an event date';

  @override
  String get categoriaLabel => 'Event type';

  @override
  String get catDesfile => 'Main Runaway Show';

  @override
  String get catShowroom => 'Private Showroom';

  @override
  String get catTaller => 'Styling Workshop';

  @override
  String get preferenciaLabel => 'Seating / Preference';

  @override
  String get prefFrontRow => 'Front Row';

  @override
  String get prefPalco => 'Pastel Box';

  @override
  String get prefGeneral => 'General Area';

  @override
  String get terminosLabel => 'I accept the event terms and conditions';

  @override
  String get terminosError => 'You must accept the terms and conditions';

  @override
  String get botonRegistrar => 'Complete Registration';

  @override
  String get dialogoTitulo => 'Confirm registration details';

  @override
  String get dialogoMensaje =>
      'Do you confirm your details are correct to issue your VIP pass?';

  @override
  String get botonCancelar => 'Edit';

  @override
  String get botonConfirmar => 'Confirm';

  @override
  String get paseVipTitulo => 'Official VIP Pass';

  @override
  String get asistenteLabel => 'Attendee';

  @override
  String get volverBoton => 'Back to form';
}
