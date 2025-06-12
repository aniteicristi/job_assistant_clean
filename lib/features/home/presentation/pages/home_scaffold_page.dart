import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/core/routing/presentation/app_routes.dart';
import 'package:job_assistant_clean/features/home/presentation/riverpod/notifiers/home_notifier.dart';

class HomeScaffoldPage extends ConsumerWidget {
  const HomeScaffoldPage({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeNotifier = ref.watch(homeNotifierProvider.notifier);
    return Scaffold(
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              Builder(
                builder: (context) {
                  return ListTile(
                    title: const Text('Companies'),
                    leading: const Icon(Icons.business),
                    selected: navigationShell.currentIndex == 0,
                    onTap: () {
                      navigationShell.goBranch(0);
                      Scaffold.of(context).closeDrawer();
                    },
                  );
                },
              ),
              const Divider(),
              ListTile(
                title: const Text('Logout'),
                leading: const Icon(Icons.logout),
                onTap: () {
                  homeNotifier.logout();
                  Scaffold.of(context).closeDrawer();
                  LoginRoute().go(context);
                },
              ),
            ],
          ),
        ),
      ),
      body: navigationShell,
    );
  }
}
