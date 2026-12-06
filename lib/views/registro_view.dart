import 'package:flutter/material.dart';

//ENUMS PARA DESPLEGABLES
enum CategoriaEvento { desfilePrincipal, showroomPrivado, tallerEstilismo}
enum PreferenciaZona { frontRow, palcoPastel, zonaGeneral}

class RegistroView extends StatefulWidget {
  const RegistroView({super.key});

  @override
  State<RegistroView> createState() => _RegistroViewState();
}

class _RegistroViewState extends State<RegistroView> {
  final _formKey = GlobalKey<FormState>(); //Llave formulario

  //VARIABLES DE ESTADO PARA GUARDAR DATOS
  String? _nombre;
  String? _correo;
  DateTime? _fechaEvento;
  CategoriaEvento? _categoriaSeleccionada;
  PreferenciaZona? _preferenciaSeleccionada;
  bool _aceptaTerminos = false;
  String _idiomaActual = 'ES';

  //MOSTRAMOS NOMBRES DE LOS ENUMS EN PANTALLA
  String _textoCategoria(CategoriaEvento cat) {
    switch (cat) {
      case CategoriaEvento.desfilePrincipal:
        return 'Desfile Principal';
      case CategoriaEvento.showroomPrivado:
        return 'Showroom Privado';
      case CategoriaEvento.tallerEstilismo:
        return'Taller de Estilismo';
    }
  }

  String _textoPreferencia(PreferenciaZona pref){
    switch (pref){
      case PreferenciaZona.frontRow:
        return 'Front Row';
      case PreferenciaZona.palcoPastel:
        return 'Palco Pastel';
      case PreferenciaZona.zonaGeneral:
        return 'Zona General';
    }
  }






  
}