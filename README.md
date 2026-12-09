# Registro Festival - Práctica 4 IPC

App en Flutter para inscribirse en un festival de música.
Práctica 4 de Interfaces Persona Computador (UPV).

Autores: Anas Tahiri Tahiri y Mohammed Ali Akherraz

## Funcionalidades

- **Formulario de inscripción** con nombre, correo, teléfono, fecha del evento,
  tipo de entrada (desplegable), zona preferida (desplegable) y casilla para
  aceptar los términos. Todos los campos se validan.
- **Diálogos modales**: uno para avisar de errores y otro para confirmar los
  datos antes de terminar el registro.
- **Pantalla de resumen** con foto de perfil y todos los datos introducidos.
- **Responsive**: la pantalla de resumen usa `OrientationBuilder` y `MediaQuery`.
  En vertical se muestra en columna y en horizontal la foto queda a la izquierda
  y los datos a la derecha. El tamaño de la foto y los márgenes se adaptan al
  tamaño de la pantalla.
- **Internacionalización** en 3 idiomas (español, inglés y valenciano) con
  ficheros `.arb`. El idioma se cambia desde el botón de la barra superior del
  formulario.

## Estructura

```
lib/
├── main.dart                  # MaterialApp y gestión del idioma
├── models/
│   └── registro.dart          # Clase modelo con los datos del registro
├── screens/
│   ├── formulario_screen.dart # Pantalla principal (formulario)
│   └── resumen_screen.dart    # Pantalla con la información del registro
├── widgets/
│   └── dialogos.dart          # Diálogos de confirmación y de error
├── utils/
│   └── etiquetas.dart         # Textos de los valores de los desplegables
├── l10n/                      # Traducciones (.arb)
└── generated/l10n/            # Código generado con flutter gen-l10n
assets/images/avatar.png       # Foto de perfil de ejemplo
```

## Cómo ejecutarla

```bash
flutter pub get
flutter gen-l10n
flutter run
```
