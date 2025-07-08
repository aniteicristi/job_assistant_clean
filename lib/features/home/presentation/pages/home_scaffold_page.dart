import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/features/home/presentation/riverpod/notifiers/home_notifier.dart';
import 'package:job_assistant_clean/features/login/presentation/routes/login_route.dart';

class HomeScaffoldPage extends ConsumerWidget {
  const HomeScaffoldPage({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeNotifier = ref.watch(homeNotifierProvider.notifier);
    return Scaffold(
      drawer: Drawer(
        child: SafeArea(
          child: Builder(
            builder: (context) {
              return Column(
                children: [
                  ListTile(
                    title: const Text('Companies'),
                    leading: const Icon(Icons.business),
                    selected: navigationShell.currentIndex == 0,
                    onTap: () {
                      Scaffold.of(context).closeDrawer();
                      navigationShell.goBranch(0);
                    },
                  ),
                  const Divider(),
                  ListTile(
                    title: const Text('Logout'),
                    leading: const Icon(Icons.logout),
                    onTap: () {
                      Scaffold.of(context).closeDrawer();
                      homeNotifier.logout();
                      LoginRoute().go(context);
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
      body: navigationShell,
    );
  }
}
