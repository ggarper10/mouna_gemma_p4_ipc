import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';
import 'views/registro_view.dart';

void main() {
  runApp(const MyApp());
}

//STATEFULWIDGET PARA REDIBUJAR LA APP AL CAMBIAR EL IDIOMA
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale _locale = const Locale('es'); //idioma inicial de la app (español)

  //FUNCIÓN PARA CAMBIAR IDIOMA DESDE EL APPBAR
  void _cambiarIdioma(Locale nuevoLocale){
    setState(() {
      _locale = nuevoLocale;
    });
  }


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cuttie Studio P4',
      //CONFIGURACIÓN DE IDIOMAS
      locale: _locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      //TEMA Y COLORES DE LA APP
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 123, 44, 191)),
        useMaterial3: true,
      ),
      home: RegistroView(localeActual: _locale, onCambiarIdioma: _cambiarIdioma)
    );
  }
}
