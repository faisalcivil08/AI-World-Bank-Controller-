import 'package:flutter/material.dart';

import '../models/pcsn_stage.dart';

class StagePlaceholderPage extends StatelessWidget {
  final PcsnStage stage;

  const StagePlaceholderPage({super.key, required this.stage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${stage.pcsn} ${stage.name}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(stage.pcsn, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0F1B3D))),
                const SizedBox(height: 8),
                Text(stage.name, style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text('Technical Module ID (reference only): ${stage.technicalModuleId}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
