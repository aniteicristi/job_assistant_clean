import 'package:flutter/material.dart';
import 'package:job_assistant_clean/core/shared/presentation/components/work_in_progress_placeholder.dart';

class CompaniesPage extends StatelessWidget {
  const CompaniesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Companies')),
      drawer: Scaffold.of(context).widget.drawer,
      body: const Center(child: WorkInProgressPlaceholder()),
    );
  }
}
