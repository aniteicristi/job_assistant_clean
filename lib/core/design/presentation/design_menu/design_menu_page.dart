import 'package:flutter/material.dart';
import 'package:job_assistant_clean/core/design/presentation/design_menu/fragments/badge_fragment.dart';
import 'package:job_assistant_clean/core/design/presentation/design_menu/fragments/border_radius_fragment.dart';
import 'package:job_assistant_clean/core/design/presentation/design_menu/fragments/colors_fragment.dart';
import 'package:job_assistant_clean/core/design/presentation/design_menu/fragments/typography_fragment.dart';

class DesignMenu extends StatelessWidget {
  const DesignMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Design Menu')),
      body: ListView(
        children: [
          const TypographyFragment(),
          ColorsFragment(),
          BorderRadiusFragment(),
          const BadgeFragment(),
        ],
      ),
    );
  }
}
