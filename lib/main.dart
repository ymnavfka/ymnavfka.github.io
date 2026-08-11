import 'package:flutter/material.dart';

import 'app.dart';
import 'core/browser_prefs.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(PortfolioApp(settings: restoreSettings()));
}
