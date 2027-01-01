import 'package:flutter/foundation.dart';

/// Identifiers for managed backend AI engines (NO client-side API keys).
enum AiEngineId {
  auto,
  claude,
  openai,
  gemini;

  String get shortLabel => switch (this) {
        AiEngineId.auto => 'Auto',
        AiEngineId.claude => 'Claude',
        AiEngineId.openai => 'GPT',
        AiEngineId.gemini => 'Gemini',
      };
}

/// Option displayed on Screen 11 (AI Engine Selector).
@immutable
class AiEngineOption {
  const AiEngineOption({
    required this.id,
    required this.name,
    required this.description,
    this.isOnline = true,
  });

  final AiEngineId id;
  final String name;
  final String description;
  final bool isOnline;

  static const all = <AiEngineOption>[
    AiEngineOption(
      id: AiEngineId.auto,
      name: 'Auto (Best)',
      description: 'Picks the best available engine for each task.',
    ),
    AiEngineOption(
      id: AiEngineId.claude,
      name: 'Anthropic Claude',
      description: 'Careful long-form writing and nuanced edits.',
    ),
    AiEngineOption(
      id: AiEngineId.openai,
      name: 'OpenAI GPT',
      description: 'Fast, balanced tailoring and structured drafts.',
    ),
    AiEngineOption(
      id: AiEngineId.gemini,
      name: 'Google Gemini',
      description: 'Quick scanning of longer job descriptions.',
    ),
  ];
}
