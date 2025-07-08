import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/features/companies/presentation/routes/companies_route.dart';
import 'package:job_assistant_clean/features/home/presentation/pages/home_scaffold_page.dart';
import 'package:job_assistant_clean/features/profile/presentation/routing/profile_route.dart';

part 'home_route.g.dart';

@TypedStatefulShellRoute<HomeRoute>(
  branches: [
    TypedStatefulShellBranch<CompaniesBranch>(
      routes: [
        TypedGoRoute<CompaniesRoute>(path: '/companies', name: 'companies'),
      ],
    ),
    TypedStatefulShellBranch<ProfileBranch>(
      routes: [TypedGoRoute<ProfileRoute>(path: '/profile', name: 'profile')],
    ),
  ],
)
class HomeRoute extends StatefulShellRouteData {
  const HomeRoute();

  static const String $restorationScopeId = 'shell';

  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    StatefulNavigationShell navigationShell,
  ) {
    return HomeScaffoldPage(navigationShell: navigationShell);
  }
}

class CompaniesBranch extends StatefulShellBranchData {
  const CompaniesBranch();
}

class ProfileBranch extends StatefulShellBranchData {
  const ProfileBranch();
}
