import 'package:flutter/material.dart';

class ProjectModel {
  const ProjectModel(
      {required this.name,
      required this.description,
      required this.stack,
      required this.highlights,
      required this.icon,
      required this.githubUrl,
      this.downloadUrl});

  final String name;
  final String description;
  final List<String> stack;
  final List<String> highlights;
  final IconData icon;
  final String? githubUrl;
  final String? downloadUrl;
}
