// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Cuttie Studio - Registro VIP';

  @override
  String get subtituloEvento => 'Desfile & Showroom Primavera';

  @override
  String get idiomaLabel => 'Idioma';

  @override
  String get nombreLabel => 'Nombre completo';

  @override
  String get nombreError => 'Por favor, introduce tu nombre';

  @override
  String get correoLabel => 'Correo electrónico';

  @override
  String get correoError => 'Introduce un correo válido (ej. ana@email.com)';

  @override
  String get fechaLabel => 'Fecha del evento';

  @override
  String get seleccionarFecha => 'Elegir fecha';

  @override
  String get fechaError => 'Debes seleccionar una fecha';

  @override
  String get categoriaLabel => 'Tipo de evento';

  @override
  String get catDesfile => 'Desfile Principal';

  @override
  String get catShowroom => 'Showroom Privado';

  @override
  String get catTaller => 'Taller de Estilismo';

  @override
  String get preferenciaLabel => 'Zona / Preferencia';

  @override
  String get prefFrontRow => 'Front Row';

  @override
  String get prefPalco => 'Palco Pastel';

  @override
  String get prefGeneral => 'Zona General';

  @override
  String get terminosLabel => 'Acepto los términos y condiciones del evento';

  @override
  String get terminosError => 'Debes aceptar los términos para continuar';

  @override
  String get botonRegistrar => 'Completar Registro';

  @override
  String get dialogoTitulo => 'Confirmar datos de registro';

  @override
  String get dialogoMensaje =>
      '¿Confirmas que tus datos son correctos para emitir tu pase VIP?';

  @override
  String get botonCancelar => 'Corregir';

  @override
  String get botonConfirmar => 'Confirmar';

  @override
  String get paseVipTitulo => 'Pase Oficial VIP';

  @override
  String get asistenteLabel => 'Asistente';

  @override
  String get volverBoton => 'Volver al formulario';
}
