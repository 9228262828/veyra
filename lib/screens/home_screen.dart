import 'package:flutter/material.dart';

import '../models/models.dart';
import '../services/decision_service.dart';
import '../widgets/decision_form.dart';
import 'lab_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  final DecisionService service;

  const HomeScreen({
    super.key,
    required this.service,
  });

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
        builder: (_) => LabScreen(
          service: service,
          decisionId: d.id,
        ),
      ),
    );
  }

  void openSettings(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SettingsScreen(
          service: service,
        ),
      ),
    );
  }

  void openDecision(
      BuildContext context,
      DecisionItem decision,
      ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LabScreen(
          service: service,
          decisionId: decision.id,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            /// Main content
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 90,
                  bottom: 90,
                ),
                child: service.decisions.isEmpty
                    ? Center(
                  child: FilledButton.icon(
                    onPressed: () => create(context),
                    icon: const Icon(Icons.add),
                    label: const Text(
                      'Create your first decision',
                    ),
                  ),
                )
                    : PageView.builder(
                  controller: PageController(
                    viewportFraction: .82,
                  ),
                  itemCount: service.decisions.length,
                  itemBuilder: (context, i) {
                    final d = service.decisions[i];

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 30,
                        horizontal: 8,
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(34),
                        onTap: () => openDecision(
                          context,
                          d,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(26),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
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
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(
                                  alpha: .08,
                                ),
                                blurRadius: 28,
                                offset: const Offset(
                                  0,
                                  14,
                                ),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(
                                    alpha: .18,
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(100),
                                ),
                                child: Text(
                                  d.status.name.toUpperCase(),
                                  style: const TextStyle(
                                    fontWeight:
                                    FontWeight.w900,
                                    fontSize: 11,
                                    letterSpacing: 1.3,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                d.title,
                                maxLines: 3,
                                overflow:
                                TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                  fontWeight:
                                  FontWeight.w900,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                '${d.options.length} options • '
                                    '${d.factors.length} factors',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium,
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.touch_app_outlined,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 6),
                                  const Text(
                                    'Tap to open Decision Lab',
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            /// Header
            Positioned(
              left: 22,
              top: 18,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Veyra',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'See the choice clearly.',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium,
                  ),
                ],
              ),
            ),

            /// Settings button
            Positioned(
              right: 14,
              top: 10,
              child: Material(
                color: Colors.transparent,
                child: IconButton.filledTonal(
                  tooltip: 'Settings',
                  onPressed: () => openSettings(context),
                  icon: const Icon(
                    Icons.settings_outlined,
                  ),
                ),
              ),
            ),

            /// Add Decision button
            Positioned(
              right: 22,
              bottom: 24,
              child: FloatingActionButton(
                heroTag: 'create_decision_fab',
                onPressed: () => create(context),
                child: const Icon(Icons.add),
              ),
            ),
          ],
        ),
      ),
    );
  }
}