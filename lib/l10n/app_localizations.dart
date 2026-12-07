import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_it.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('it'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'Cuttie Studio - Registro VIP'**
  String get appTitle;

  /// No description provided for @subtituloEvento.
  ///
  /// In es, this message translates to:
  /// **'Desfile & Showroom Primavera'**
  String get subtituloEvento;

  /// No description provided for @idiomaLabel.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get idiomaLabel;

  /// No description provided for @nombreLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre completo'**
  String get nombreLabel;

  /// No description provided for @nombreError.
  ///
  /// In es, this message translates to:
  /// **'Por favor, introduce tu nombre'**
  String get nombreError;

  /// No description provided for @correoLabel.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get correoLabel;

  /// No description provided for @correoError.
  ///
  /// In es, this message translates to:
  /// **'Introduce un correo válido (ej. ana@email.com)'**
  String get correoError;

  /// No description provided for @fechaLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha del evento'**
  String get fechaLabel;

  /// No description provided for @seleccionarFecha.
  ///
  /// In es, this message translates to:
  /// **'Elegir fecha'**
  String get seleccionarFecha;

  /// No description provided for @fechaError.
  ///
  /// In es, this message translates to:
  /// **'Debes seleccionar una fecha'**
  String get fechaError;

  /// No description provided for @categoriaLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo de evento'**
  String get categoriaLabel;

  /// No description provided for @catDesfile.
  ///
  /// In es, this message translates to:
  /// **'Desfile Principal'**
  String get catDesfile;

  /// No description provided for @catShowroom.
  ///
  /// In es, this message translates to:
  /// **'Showroom Privado'**
  String get catShowroom;

  /// No description provided for @catTaller.
  ///
  /// In es, this message translates to:
  /// **'Taller de Estilismo'**
  String get catTaller;

  /// No description provided for @preferenciaLabel.
  ///
  /// In es, this message translates to:
  /// **'Zona / Preferencia'**
  String get preferenciaLabel;

  /// No description provided for @prefFrontRow.
  ///
  /// In es, this message translates to:
  /// **'Front Row'**
  String get prefFrontRow;

  /// No description provided for @prefPalco.
  ///
  /// In es, this message translates to:
  /// **'Palco Pastel'**
  String get prefPalco;

  /// No description provided for @prefGeneral.
  ///
  /// In es, this message translates to:
  /// **'Zona General'**
  String get prefGeneral;

  /// No description provided for @terminosLabel.
  ///
  /// In es, this message translates to:
  /// **'Acepto los términos y condiciones del evento'**
  String get terminosLabel;

  /// No description provided for @terminosError.
  ///
  /// In es, this message translates to:
  /// **'Debes aceptar los términos para continuar'**
  String get terminosError;

  /// No description provided for @botonRegistrar.
  ///
  /// In es, this message translates to:
  /// **'Completar Registro'**
  String get botonRegistrar;

  /// No description provided for @dialogoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Confirmar datos de registro'**
  String get dialogoTitulo;

  /// No description provided for @dialogoMensaje.
  ///
  /// In es, this message translates to:
  /// **'¿Confirmas que tus datos son correctos para emitir tu pase VIP?'**
  String get dialogoMensaje;

  /// No description provided for @botonCancelar.
  ///
  /// In es, this message translates to:
  /// **'Corregir'**
  String get botonCancelar;

  /// No description provided for @botonConfirmar.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get botonConfirmar;

  /// No description provided for @paseVipTitulo.
  ///
  /// In es, this message translates to:
  /// **'Pase Oficial VIP'**
  String get paseVipTitulo;

  /// No description provided for @asistenteLabel.
  ///
  /// In es, this message translates to:
  /// **'Asistente'**
  String get asistenteLabel;

  /// No description provided for @volverBoton.
  ///
  /// In es, this message translates to:
  /// **'Volver al formulario'**
  String get volverBoton;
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
      <String>['en', 'es', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'it':
      return AppLocalizationsIt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
