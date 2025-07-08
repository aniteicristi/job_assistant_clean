import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/core/routing/presentation/components/auth_guarded_route_data.dart';
import 'package:job_assistant_clean/features/companies/presentation/pages/companies_page.dart';

part 'companies_route.g.dart';

@TypedGoRoute<CompaniesRoute>(path: '/companies', name: 'companies')
class CompaniesRoute extends GoRouteData
    with AuthGuardedRouteData, _$CompaniesRoute {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage(child: const CompaniesPage());
  }
}
