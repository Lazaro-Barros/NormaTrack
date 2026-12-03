import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/companies/presentation/company_detail_screen.dart';
import '../features/companies/presentation/company_form_screen.dart';
import '../features/companies/presentation/company_list_screen.dart';
import '../features/companies/domain/module_type.dart';
import '../features/companies/presentation/company_labels.dart';
import '../features/controlled_products/presentation/products_screen.dart';
import '../features/controlled_products/presentation/product_stock_screen.dart';
import '../features/deadlines/presentation/dashboard_screen.dart';
import '../features/deadlines/presentation/deadline_detail_screen.dart';
import '../features/deadlines/presentation/deadline_form_screen.dart';
import '../features/companies/presentation/module_screen.dart';
import '../features/deadlines/presentation/company_deadlines_screen.dart';
import '../features/measurements/presentation/noise_launch_screen.dart';
import '../features/measurements/presentation/noise_points_screen.dart';
import '../features/measurements/domain/measurement_frequency.dart';
import '../features/measurements/presentation/waste_launch_screen.dart';
import '../features/measurements/presentation/waste_types_screen.dart';
import '../features/measurements/presentation/station_launch_screen.dart';
import '../features/measurements/presentation/station_screen.dart';
import '../features/measurements/presentation/stations_screen.dart';
import '../core/utils/date_format.dart';
import '../features/reports/presentation/report_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import 'app_shell.dart';

abstract final class AppRoutes {
  static const dashboard = '/painel';
  static const companies = '/empresas';
  static const newCompany = '/empresas/nova';
  static String company(String id) => '/empresas/$id';
  static String report(String companyId) => '${company(companyId)}/relatorio';
  static String editCompany(String id) => '/empresas/$id/editar';
  static String module(String companyId, ModuleType module) =>
      '/empresas/$companyId/modulos/${module.slug}';
  static String products(String companyId) =>
      '${module(companyId, ModuleType.controlledProducts)}/produtos';
  static String product(String companyId, String productId) =>
      '${products(companyId)}/$productId';
  static String deadlines(String companyId) => '${company(companyId)}/prazos';
  static String newDeadline(String companyId) => '${deadlines(companyId)}/novo';
  static String deadline(String companyId, String id) =>
      '${deadlines(companyId)}/$id';
  static String editDeadline(String companyId, String id) =>
      '${deadline(companyId, id)}/editar';

  /// Lançamento de ruídos; [week] abre a semana que contém a data.
  static String noise(String companyId, {DateTime? week}) =>
      '${module(companyId, ModuleType.environmental)}/ruidos'
      '${week == null ? '' : '?semana=${isoDate(week)}'}';
  static String noisePoints(String companyId) =>
      '${module(companyId, ModuleType.environmental)}/ruidos/pontos';

  /// Lançamento de resíduos da [frequency]; [period] abre o período que
  /// contém a data.
  static String waste(
    String companyId, {
    MeasurementFrequency frequency = MeasurementFrequency.weekly,
    DateTime? period,
  }) =>
      '${module(companyId, ModuleType.environmental)}/residuos'
      '?frequencia=${frequency == MeasurementFrequency.monthly ? 'mensal' : 'semanal'}'
      '${period == null ? '' : '&periodo=${isoDate(period)}'}';

  /// Frequência da query `frequencia` dos resíduos: `mensal` ou semanal.
  static MeasurementFrequency frequencyFromSlug(String? slug) =>
      slug == 'mensal'
      ? MeasurementFrequency.monthly
      : MeasurementFrequency.weekly;

  static String wasteTypes(String companyId) =>
      '${module(companyId, ModuleType.environmental)}/residuos/tipos';

  /// Estações de ETE e ETA da empresa.
  static String stations(String companyId) =>
      '${module(companyId, ModuleType.environmental)}/estacoes';
  static String station(String companyId, String stationId) =>
      '${stations(companyId)}/$stationId';

  /// Lançamento de uma estação; [period] abre o período que contém a data.
  static String stationLaunch(
    String companyId,
    String stationId, {
    DateTime? period,
  }) =>
      '${module(companyId, ModuleType.environmental)}/medicao/$stationId'
      '${period == null ? '' : '?periodo=${isoDate(period)}'}';
  static const settings = '/ajustes';
}

final routerProvider = Provider<GoRouter>((ref) {
  final router = createAppRouter();
  ref.onDispose(router.dispose);
  return router;
});

/// Barra inferior com três ramos. Telas internas usam o navigator raiz e
/// cobrem a barra.
GoRouter createAppRouter({String initialLocation = AppRoutes.dashboard}) {
  final rootKey = GlobalKey<NavigatorState>();
  return GoRouter(
    navigatorKey: rootKey,
    initialLocation: initialLocation,
    routes: [
      StatefulShellRoute(
        builder: (context, state, shell) => shell,
        navigatorContainerBuilder: (context, shell, branches) =>
            AppShell(shell: shell, branches: branches),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.dashboard,
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.companies,
                builder: (context, state) => const CompanyListScreen(),
                // `nova` antes de `:id`. No navigator raiz: cobrem a barra.
                routes: [
                  GoRoute(
                    path: 'nova',
                    parentNavigatorKey: rootKey,
                    builder: (context, state) => const CompanyFormScreen(),
                  ),
                  GoRoute(
                    path: ':id',
                    parentNavigatorKey: rootKey,
                    builder: (context, state) => CompanyDetailScreen(
                      companyId: state.pathParameters['id']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'editar',
                        parentNavigatorKey: rootKey,
                        builder: (context, state) => CompanyFormScreen(
                          companyId: state.pathParameters['id'],
                        ),
                      ),
                      GoRoute(
                        path: 'relatorio',
                        parentNavigatorKey: rootKey,
                        builder: (context, state) => ReportScreen(
                          companyId: state.pathParameters['id']!,
                        ),
                      ),
                      GoRoute(
                        path: 'prazos',
                        parentNavigatorKey: rootKey,
                        builder: (context, state) => CompanyDeadlinesScreen(
                          companyId: state.pathParameters['id']!,
                        ),
                        // `novo` antes de `:prazo`.
                        routes: [
                          GoRoute(
                            path: 'novo',
                            parentNavigatorKey: rootKey,
                            builder: (context, state) => DeadlineFormScreen(
                              companyId: state.pathParameters['id']!,
                            ),
                          ),
                          GoRoute(
                            path: ':prazo',
                            parentNavigatorKey: rootKey,
                            builder: (context, state) => DeadlineDetailScreen(
                              companyId: state.pathParameters['id']!,
                              deadlineId: state.pathParameters['prazo']!,
                            ),
                            routes: [
                              GoRoute(
                                path: 'editar',
                                parentNavigatorKey: rootKey,
                                builder: (context, state) => DeadlineFormScreen(
                                  companyId: state.pathParameters['id']!,
                                  deadlineId: state.pathParameters['prazo'],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      GoRoute(
                        path: 'modulos/:modulo',
                        parentNavigatorKey: rootKey,
                        builder: (context, state) => ModuleScreen(
                          companyId: state.pathParameters['id']!,
                          slug: state.pathParameters['modulo']!,
                        ),
                        routes: [
                          GoRoute(
                            path: 'produtos',
                            parentNavigatorKey: rootKey,
                            builder: (context, state) => ProductsScreen(
                              companyId: state.pathParameters['id']!,
                              slug: state.pathParameters['modulo']!,
                            ),
                            routes: [
                              GoRoute(
                                path: ':produto',
                                parentNavigatorKey: rootKey,
                                builder: (context, state) => ProductStockScreen(
                                  companyId: state.pathParameters['id']!,
                                  slug: state.pathParameters['modulo']!,
                                  productId: state.pathParameters['produto']!,
                                ),
                              ),
                            ],
                          ),
                          GoRoute(
                            path: 'ruidos',
                            parentNavigatorKey: rootKey,
                            builder: (context, state) => NoiseLaunchScreen(
                              companyId: state.pathParameters['id']!,
                              slug: state.pathParameters['modulo']!,
                              week: state.uri.queryParameters['semana'],
                            ),
                            routes: [
                              GoRoute(
                                path: 'pontos',
                                parentNavigatorKey: rootKey,
                                builder: (context, state) => NoisePointsScreen(
                                  companyId: state.pathParameters['id']!,
                                  slug: state.pathParameters['modulo']!,
                                ),
                              ),
                            ],
                          ),
                          GoRoute(
                            path: 'residuos',
                            parentNavigatorKey: rootKey,
                            builder: (context, state) => WasteLaunchScreen(
                              companyId: state.pathParameters['id']!,
                              slug: state.pathParameters['modulo']!,
                              frequency:
                                  state.uri.queryParameters['frequencia'],
                              period: state.uri.queryParameters['periodo'],
                            ),
                            routes: [
                              GoRoute(
                                path: 'tipos',
                                parentNavigatorKey: rootKey,
                                builder: (context, state) => WasteTypesScreen(
                                  companyId: state.pathParameters['id']!,
                                  slug: state.pathParameters['modulo']!,
                                ),
                              ),
                            ],
                          ),
                          GoRoute(
                            path: 'medicao/:estacao',
                            parentNavigatorKey: rootKey,
                            builder: (context, state) => StationLaunchScreen(
                              companyId: state.pathParameters['id']!,
                              slug: state.pathParameters['modulo']!,
                              stationId: state.pathParameters['estacao']!,
                              period: state.uri.queryParameters['periodo'],
                            ),
                          ),
                          GoRoute(
                            path: 'estacoes',
                            parentNavigatorKey: rootKey,
                            builder: (context, state) => StationsScreen(
                              companyId: state.pathParameters['id']!,
                              slug: state.pathParameters['modulo']!,
                            ),
                            routes: [
                              GoRoute(
                                path: ':estacao',
                                parentNavigatorKey: rootKey,
                                builder: (context, state) => StationScreen(
                                  companyId: state.pathParameters['id']!,
                                  slug: state.pathParameters['modulo']!,
                                  stationId: state.pathParameters['estacao']!,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.settings,
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
