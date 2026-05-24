import 'package:flutter/material.dart';

import '../models/pcsn_stage.dart';

class StageCard extends StatelessWidget {
  final PcsnStage stage;
  final VoidCallback onTap;

  const StageCard({super.key, required this.stage, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        title: Text(stage.pcsn, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F1B3D))),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(stage.name),
            Text('Technical Module ID (ref): ${stage.technicalModuleId}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
