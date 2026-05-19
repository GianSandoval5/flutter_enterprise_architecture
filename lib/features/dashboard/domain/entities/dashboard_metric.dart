import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';

class DashboardMetric extends Equatable {
  const DashboardMetric({
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  List<Object> get props => [title, value, icon];
}
