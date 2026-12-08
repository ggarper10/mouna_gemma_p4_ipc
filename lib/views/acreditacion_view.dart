import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/registro_model.dart';

class AcreditacionView extends StatelessWidget {
  final RegistroEvento registro;

  const AcreditacionView({super.key, required this.registro});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 240, 246),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 243, 232, 255),
        title: Text(
          l10n.paseVipTitulo,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 123, 44, 191),
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color.fromARGB(255, 123, 44, 191),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18.0),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 760),
            padding: const EdgeInsets.all(22.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: const Color.fromARGB(255, 255, 143, 171),
                width: 2.5,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromARGB(40, 123, 44, 191),
                  blurRadius: 12,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _construirBloquePerfil(l10n, 110.0),
                const SizedBox(height: 22),
                _construirBloqueDatos(context, l10n),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _construirBloquePerfil(AppLocalizations l10n, double tamanoFoto) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 255, 143, 171),
                Color.fromARGB(255, 155, 93, 229),
              ],
            ),
          ),
          child: ClipOval(
            child: Image.network(
              registro.fotoPerfilUrl,
              width: tamanoFoto,
              height: tamanoFoto,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: tamanoFoto,
                height: tamanoFoto,
                color: const Color.fromARGB(255, 243, 232, 255),
                child: const Icon(
                  Icons.person_rounded,
                  size: 56,
                  color: Color.fromARGB(255, 123, 44, 191),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 255, 243, 176),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'CUTTIE STUDIO VIP 🎀',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Color.fromARGB(255, 123, 44, 191),
              letterSpacing: 1.1,
            ),
          ),
        ),
      ],
    );
  }

  Widget _construirBloqueDatos(BuildContext context, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        _filaDato(Icons.person_outline, l10n.asistenteLabel, registro.nombre),
        _filaDato(Icons.email_outlined, l10n.correoLabel, registro.correo),
        _filaDato(Icons.calendar_today_outlined, l10n.fechaLabel, registro.fechaEvento),
        _filaDato(Icons.auto_awesome_outlined, l10n.categoriaLabel, registro.categoria),
        _filaDato(Icons.stars_rounded, l10n.preferenciaLabel, registro.preferencia),
        const SizedBox(height: 18),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 123, 44, 191),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_rounded),
          label: Text(
            l10n.volverBoton,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ),
      ],
    );
  }

  Widget _filaDato(IconData icono, String etiqueta, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(icono, color: const Color.fromARGB(255, 255, 143, 171), size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  etiqueta,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  valor,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 123, 44, 191),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}