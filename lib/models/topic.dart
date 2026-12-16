import 'package:material_ui/material_ui.dart';

class Topic {
  const Topic({required this.title, required this.icon, this.page});
  final String title;
  final IconData icon;
  final Widget Function(String title)? page;
}