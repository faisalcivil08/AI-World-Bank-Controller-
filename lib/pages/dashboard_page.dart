import 'package:flutter/material.dart';

import '../data/pcsn_stages.dart';
import 'stage_placeholder_page.dart';
import '../widgets/stage_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: const Text('AI World Bank Project Controllers (AWBPC)'),
        backgroundColor: const Color(0xFF0F1B3D),
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF0F1B3D)),
              child: Text('PCSN Workflow', style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
            ...pcsnStages.map(
              (s) => ListTile(
                title: Text('${s.pcsn} ${s.name}'),
                subtitle: Text('Ref: ${s.technicalModuleId}', style: const TextStyle(fontSize: 11)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => StagePlaceholderPage(stage: s)));
                },
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Step 1 Clean Flutter Foundation', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F1B3D))),
                    SizedBox(height: 6),
                    Text('PCSN controls app working order. Technical Module ID is backend/reference only.'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            ...pcsnStages.map(
              (s) => StageCard(
                stage: s,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => StagePlaceholderPage(stage: s))),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
