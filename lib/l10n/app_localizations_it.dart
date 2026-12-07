// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Cuttie Studio - Registrazione VIP';

  @override
  String get subtituloEvento => 'Sfilata & Showroom Primavera';

  @override
  String get idiomaLabel => 'Lingua';

  @override
  String get nombreLabel => 'Nome completo';

  @override
  String get nombreError => 'Per favore, inserisci il tuo nome';

  @override
  String get correoLabel => 'Indrizzo e-mail';

  @override
  String get correoError => 'Inserisci un e-mail valida (es. ana@email.com)';

  @override
  String get fechaLabel => 'Data dell\'evento';

  @override
  String get seleccionarFecha => 'Scegli una data';

  @override
  String get fechaError => 'Devi selezionare una data';

  @override
  String get categoriaLabel => 'Tipo di evento';

  @override
  String get catDesfile => 'Sfilata Principale';

  @override
  String get catShowroom => 'Showroom Privato';

  @override
  String get catTaller => 'Workshop di Styling';

  @override
  String get preferenciaLabel => 'Zona / Preferenza';

  @override
  String get prefFrontRow => 'Prima Fila (Front Row)';

  @override
  String get prefPalco => 'Palco Pastello';

  @override
  String get prefGeneral => 'Area Generale';

  @override
  String get terminosLabel => 'Acetto i termini e condizioni dell\'evento';

  @override
  String get terminosError => 'Devi accettare i termini per continuare';

  @override
  String get botonRegistrar => 'Completa Registrazione';

  @override
  String get dialogoTitulo => 'Conferma dati di registrazione';

  @override
  String get dialogoMensaje =>
      'Confermi che i tuoi dati sono corretti per emettere il tuo pass VIP?';

  @override
  String get botonCancelar => 'Modifica';

  @override
  String get botonConfirmar => 'Conferma';

  @override
  String get paseVipTitulo => 'Pass Ufficiale VIP';

  @override
  String get asistenteLabel => 'Partecipante';

  @override
  String get volverBoton => 'Torna al modulo';
}
