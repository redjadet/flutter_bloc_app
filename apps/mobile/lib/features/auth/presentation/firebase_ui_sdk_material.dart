// Bridge for FirebaseUI widgets that still require SDK `material` types (e.g.
// [ProfileScreen.appBar]). The canonical UI import is `material_ui`; this
// export is analyzer-excluded so `flutter analyze` stays green after SDK bumps.
library;

export 'package:flutter/material.dart' show AppBar;
