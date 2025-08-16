import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'core/constants/app_constants.dart';
import 'core/localization/app_localizations.dart';
import 'core/localization/bloc/language_bloc.dart';
import 'features/products/presentation/bloc/products_bloc.dart';
import 'features/cart/presentation/bloc/cart_bloc.dart';
import 'features/products/data/repositories/products_repository_impl.dart';
import 'features/cart/data/repositories/cart_repository_impl.dart';
import 'shared/services/api_service.dart';
import 'shared/services/storage_service.dart';
import 'shared/services/theme_service.dart';
import 'features/products/presentation/pages/home_page.dart';
import 'features/cart/presentation/pages/cart_page.dart';
import 'features/products/presentation/pages/product_detail_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  
  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;
  
  const MyApp({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<StorageService>(
          create: (context) => StorageServiceImpl(prefs),
        ),
        RepositoryProvider<ApiService>(
          create: (context) => ApiServiceImpl(client: http.Client()),
        ),
        RepositoryProvider<ProductsRepositoryImpl>(
          create: (context) => ProductsRepositoryImpl(
            apiService: context.read<ApiService>(),
            storageService: context.read<StorageService>(),
          ),
        ),
        RepositoryProvider<CartRepositoryImpl>(
          create: (context) => CartRepositoryImpl(
            storageService: context.read<StorageService>(),
          ),
        ),
      ],
              child: MultiBlocProvider(
          providers: [
            BlocProvider<LanguageBloc>(
              create: (context) => LanguageBloc()..add(LoadLanguage()),
            ),
            BlocProvider<ProductsBloc>(
              create: (context) => ProductsBloc(
                repository: context.read<ProductsRepositoryImpl>(),
              )..add(LoadProducts()),
            ),
            BlocProvider<CartBloc>(
              create: (context) => CartBloc(
                repository: context.read<CartRepositoryImpl>(),
              )..add(LoadCart()),
            ),
          ],
        child: ChangeNotifierProvider(
          create: (context) => ThemeService(),
          child: Consumer<ThemeService>(
            builder: (context, themeService, child) {
              return BlocBuilder<LanguageBloc, LanguageState>(
                builder: (context, languageState) {
                  return MaterialApp.router(
                    title: AppConstants.appName,
                    themeMode: themeService.themeMode,
                    theme: _buildLightTheme(),
                    darkTheme: _buildDarkTheme(),
                    locale: languageState is LanguageLoaded ? languageState.locale : null,
                    localizationsDelegates: AppLocalizations.localizationsDelegates,
                    supportedLocales: AppLocalizations.supportedLocales,
                    routerConfig: _buildRouter(),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  ThemeData _buildLightTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Color(AppConstants.primaryColorValue),
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  ThemeData _buildDarkTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Color(AppConstants.primaryColorValue),
        brightness: Brightness.dark,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  GoRouter _buildRouter() {
    return GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          name: 'home',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: '/cart',
          name: 'cart',
          builder: (context, state) => const CartPage(),
        ),
        GoRoute(
          path: '/product/:id',
          name: 'product_detail',
          builder: (context, state) {
            final productId = int.parse(state.pathParameters['id']!);
            return ProductDetailPage(productId: productId);
          },
        ),

      ],
    );
  }
}
