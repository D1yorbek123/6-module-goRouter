import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'l10n/app_localizations.dart';
import 'locale_controller.dart';
import 'providers/catalog_provider.dart';
import 'providers/home_provider.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ShopInApp());
}
class ShopInApp extends StatelessWidget {
  const ShopInApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Platzi Store darsidagidek: providerlarni MultiProvider ichida e'lon qilamiz.
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CatalogProvider()..fetchAll()),
        ChangeNotifierProvider(create: (_) => HomeProvider()..fetchProduct()),
      ],
      child: ListenableBuilder(
        listenable: LocaleController.instance,
        builder: (context, _) {
          return MaterialApp.router(
            routerConfig: appRouter,
            locale: LocaleController.instance.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
          );
        },
      ),
    );
  }
}

