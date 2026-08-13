import 'package:flutter/material.dart';

import '../models/models.dart';
import '../services/decision_service.dart';
import '../widgets/decision_form.dart';
import 'lab_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  final DecisionService service;

  const HomeScreen({super.key, required this.service});

  Future<void> create(BuildContext context) async {
    final d = await showModalBottomSheet<DecisionItem>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const DecisionFormSheet(),
    );
    if (d == null) return;
    await service.add(d);
    if (!context.mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LabScreen(service: service, decisionId: d.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Stack(
        children: [
          Positioned(
            left: 22,
            top: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Veyra',
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontWeight: FontWeight.w900),
                ),
                const Text('See the choice clearly.'),
              ],
            ),
          ),
          Positioned(
            right: 14,
            top: 10,
            child: IconButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsScreen(service: service),
                ),
              ),
              icon: const Icon(Icons.settings_outlined),
            ),
          ),
          Center(
            child: service.decisions.isEmpty
                ? FilledButton.icon(
                    onPressed: () => create(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Create your first decision'),
                  )
                : PageView.builder(
                    controller: PageController(viewportFraction: .82),
                    itemCount: service.decisions.length,
                    itemBuilder: (context, i) {
                      final d = service.decisions[i];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 110,
                          horizontal: 8,
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(34),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  LabScreen(service: service, decisionId: d.id),
                            ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(26),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Theme.of(context)
                                      .colorScheme
                                      .primaryContainer,
                                  Theme.of(context)
                                      .colorScheme
                                      .secondaryContainer,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(34),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  d.status.name.toUpperCase(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 12,
                                    letterSpacing: 1.3,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  d.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(fontWeight: FontWeight.w900),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${d.options.length} options • ${d.factors.length} factors',
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
          Positioned(
            right: 22,
            bottom: 24,
            child: FloatingActionButton(
              onPressed: () => create(context),
              child: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    ),
  );
}
