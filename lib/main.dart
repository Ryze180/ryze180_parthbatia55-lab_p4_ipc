import 'package:material_ui/material_ui.dart';

import 'generated/l10n/app_localizations.dart';
import 'screens/formulario_screen.dart';

void main() {
  runApp(const MyApp());
}

// Es StatefulWidget porque tiene que guardar el idioma elegido
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale _idioma = const Locale('es'); // idioma inicial

  // Se llama desde el formulario cuando el usuario cambia de idioma
  void _cambiarIdioma(Locale nuevoIdioma) {
    setState(() {
      _idioma = nuevoIdioma;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Registro Festival',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
      ),
      locale: _idioma,
      // Idiomas de la app (es, en, ca) generados a partir de los .arb
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: FormularioScreen(onCambiarIdioma: _cambiarIdioma),
    );
  }
}
