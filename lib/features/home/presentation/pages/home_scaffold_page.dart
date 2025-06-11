import 'package:flutter/material.dart';
import 'package:job_assistant_clean/core/shared/presentation/components/work_in_progress_placeholder.dart';

class HomeScaffoldPage extends StatelessWidget {
  const HomeScaffoldPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: const Center(child: WorkInProgressPlaceholder()),
    );
  }
}
