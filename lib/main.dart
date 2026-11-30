import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'app/app.dart';
import 'core/config/app_config.dart';

void main() {
  Intl.defaultLocale = AppConfig.intlLocale;
  runApp(const ProviderScope(child: OrganizadorFinancasApp()));
}
