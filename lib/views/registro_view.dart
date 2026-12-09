import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/registro_model.dart';
import 'acreditacion_view.dart';

//ENUMS PARA DESPLEGABLES
enum CategoriaEvento { desfilePrincipal, showroomPrivado, tallerEstilismo}
enum PreferenciaZona { frontRow, palcoPastel, zonaGeneral}

class RegistroView extends StatefulWidget {
  final Locale localeActual;
  final void Function(Locale) onCambiarIdioma;

  const RegistroView({
    super.key,
    required this.localeActual,
    required this.onCambiarIdioma
    });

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

  //MOSTRAMOS TEXTOS TRADUCIDOS
  String _textoCategoria(CategoriaEvento cat, AppLocalizations loc) {
    switch (cat) {
      case CategoriaEvento.desfilePrincipal:
        return loc.catDesfile;
      case CategoriaEvento.showroomPrivado:
        return loc.catShowroom;
      case CategoriaEvento.tallerEstilismo:
        return loc.catTaller;
    }
  }

  String _textoPreferencia(PreferenciaZona pref, AppLocalizations loc){
    switch (pref){
      case PreferenciaZona.frontRow:
        return loc.prefFrontRow;
      case PreferenciaZona.palcoPastel:
        return loc.prefPalco;
      case PreferenciaZona.zonaGeneral:
        return loc.prefGeneral;
    }
  }

  //DIÁLOGO MODAL DE CONFIRMACIÓN
  Future<void> _mostrarDialogoConfirmacion(AppLocalizations loc) async{
    final bool? confirmado = await showDialog<bool>(
      context: context,
      barrierDismissible: false, //obliga a pulsar un botón para cerrar el modal
      builder: (context) => AlertDialog(
        title: Text(loc.dialogoTitulo),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(loc.dialogoMensaje),
            const SizedBox(height: 12),
            Text('👤 ${loc.nombreLabel}: $_nombre'),
            Text('✉️ ${loc.correoLabel}: $_correo'),
            Text('📅 ${loc.fechaLabel}: ${_fechaEvento!.day}/${_fechaEvento!.month}/${_fechaEvento!.year}'),
            Text('👗 ${loc.categoriaLabel}: ${_textoCategoria(_categoriaSeleccionada!, loc)}'),
            Text('✨ ${loc.preferenciaLabel}: ${_textoPreferencia(_preferenciaSeleccionada!, loc)}'),
          ],
        ),
        //botones de acción del diálogo
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(loc.botonCancelar),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(loc.botonConfirmar),
          )
        ]
      )
    );

    //si pulsa confirmar creamos el objeto modelo y navegamos al pase VIP
    if(confirmado == true && mounted){
      final nuevoRegistro = RegistroEvento(
        nombre: _nombre!,
        correo: _correo!,
        fechaEvento: '${_fechaEvento!.day}/${_fechaEvento!.month}/${_fechaEvento!.year}',
        categoria: _textoCategoria(_categoriaSeleccionada!, loc),
        preferencia: _textoPreferencia(_preferenciaSeleccionada!, loc),
        aceptaTerminos: _aceptaTerminos,
      );

      //navegamos a la pantalla de acreditación pasando los datos
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AcreditacionView(registro: nuevoRegistro),
        ),
      );
    }
  }


  //Interfaz del formulario
  @override
  Widget build(BuildContext context){
    final loc = AppLocalizations.of(context)!; //cargamos las traducciones activas

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 240, 246),

      //BARRA SUPERIOR CON SELECTOR DE IDIOMA
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 243, 232, 255),
        title: Text(
          loc.appTitle,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Color.fromARGB(255, 123, 44, 191),
          )
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Tooltip(
              message: loc.idiomaLabel,
              child: DropdownButton<String>(
                value:widget.localeActual.languageCode,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(value: 'es', child: Text('🇪🇸 ES')),
                  DropdownMenuItem(value: 'en', child: Text('🇬🇧 EN')),
                  DropdownMenuItem(value: 'it', child: Text('🇮🇹 IT')),
                ],
                onChanged: (codigoIdioma) {
                  if (codigoIdioma != null){
                    widget.onCambiarIdioma(Locale(codigoIdioma));// cambia el idioma
                  }
                }
              )
            )
          )
        ]
      ),

      //FORMULARIO DE REGISTRO
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '🎀 ${loc.subtituloEvento}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color.fromARGB(255, 123, 44, 191),
                )
              ),
              const SizedBox(height: 20),

              //NOMBRE
              TextFormField(
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  labelText: loc.nombreLabel,
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.person, color: Color.fromARGB(255, 255, 143, 171)),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) return loc.nombreError; //comrueba que no está vacío
                  return null;
                },
                onSaved: (value) => _nombre = value, //guarda el nombre al validar
              ),
              const SizedBox(height: 15),

              //CORREO ELECTRÓNICO
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: loc.correoLabel,
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.email, color: Color.fromARGB(255, 255, 143, 171)),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) return loc.correoError;
                  if (!value!.contains('@')) return loc.correoError; //combrueba q tenga @
                  return null;
                },
                onSaved: (value) => _correo = value, //guarda al validar
              ),
              const SizedBox(height: 15),

              //FECHA DEL EVENTO
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color.fromARGB(255, 123, 44, 191),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                icon: const Icon(Icons.calendar_today, color: Color.fromARGB(255, 255, 143, 171)),
                label: Text(
                  _fechaEvento == null
                      ? '${loc.fechaLabel}: ${loc.seleccionarFecha}'
                      : '${loc.fechaLabel}: ${_fechaEvento!.day}/${_fechaEvento!.month}/${_fechaEvento!.year}',
                ),
                //abre el calendario de forma asíncrona
                onPressed: () async {
                  final DateTime? date = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2099),
                  );
                  if (date != null) {
                    setState(() {
                      _fechaEvento = date; //actualiza la fecha seleccionada
                    });
                  }
                },
              ),
              const SizedBox(height: 15),

              // DESPLEGABLE CATEGORÍA
              DropdownButtonFormField<CategoriaEvento>(
                initialValue: _categoriaSeleccionada,
                decoration: InputDecoration(
                  labelText: loc.categoriaLabel,
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.checkroom, color: Color.fromARGB(255, 255, 143, 171)),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
                items: CategoriaEvento.values
                    .map((CategoriaEvento cat) => DropdownMenuItem<CategoriaEvento>(
                          value: cat,
                          child: Text(_textoCategoria(cat, loc)),
                        ))
                    .toList(),
                onChanged: (cat) {
                  setState(() {
                    _categoriaSeleccionada = cat;
                  });
                },
                onSaved: (cat) => _categoriaSeleccionada = cat,
                validator: (cat) {
                  if (cat == null) return loc.categoriaLabel; //obliga a elegir una opción
                  return null;
                },
              ),
              const SizedBox(height: 15),

              //DESPLEGABLE PREFERENCIA DE ZONA
              DropdownButtonFormField<PreferenciaZona>(
                initialValue: _preferenciaSeleccionada,
                decoration: InputDecoration(
                  labelText: loc.preferenciaLabel,
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.star, color: Color.fromARGB(255, 255, 143, 171)),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
                items: PreferenciaZona.values
                    .map((PreferenciaZona pref) => DropdownMenuItem<PreferenciaZona>(
                          value: pref,
                          child: Text(_textoPreferencia(pref, loc)),
                        ))
                    .toList(),
                onChanged: (pref) {
                  setState(() {
                    _preferenciaSeleccionada = pref;
                  });
                },
                onSaved: (pref) => _preferenciaSeleccionada = pref,
                validator: (pref) {
                  if (pref == null) return loc.preferenciaLabel;//obliga a elegir una zona
                  return null;
                },
              ),
              const SizedBox(height: 15),

              //CHECKBOX TÉRMINOS
              CheckboxListTile(
                title: Text(loc.terminosLabel),
                value: _aceptaTerminos,
                activeColor: const Color.fromARGB(255, 123, 44, 191),
                controlAffinity: ListTileControlAffinity.leading,
                onChanged: (value) {
                  setState(() {
                    _aceptaTerminos = value ?? false;//cambia el estado del checkbox
                  });
                },
              ),
              const SizedBox(height: 20),

              //BOTÓN DE ENVÍO
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 123, 44, 191),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () {
                  final formState = _formKey.currentState;
                  //valida los cambos del formulario
                  if (formState?.validate() ?? false) {
                    //cumprueba q haya fecha seleccionada
                    if (_fechaEvento == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(loc.fechaError)),
                      );
                      return;
                    }
                    //comprueba que se acepten los términos
                    if (!_aceptaTerminos) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(loc.terminosError)),
                      );
                      return;
                    }
                    formState!.save();//guarda los datos en las variables de estado
                    _mostrarDialogoConfirmacion(loc);//abre diálogo modal
                  }
                },
                child: Text(
                  loc.botonRegistrar,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}