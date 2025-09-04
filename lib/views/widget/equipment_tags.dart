import 'package:flutter/material.dart';

class EquipmentTags extends StatelessWidget {
  final List<String> equipments;

  const EquipmentTags({super.key, required this.equipments});

  @override
  Widget build(BuildContext context) {
    if (equipments.isEmpty) return const SizedBox.shrink();
    return Wrap(
      spacing: 6,
      children: equipments.map((e) => Chip(label: Text(e))).toList(),
    );
  }
}
