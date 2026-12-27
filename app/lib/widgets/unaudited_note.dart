import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/theme.dart';
import '../theme/tokens.dart';

/// Says that Kilonova has not been audited. Shown wherever someone is about
/// to put a wallet in it, and in About.
class UnauditedNote extends StatelessWidget {
  const UnauditedNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.warning_amber_outlined,
          color: context.kn.textSecondary,
          size: 20,
        ),
        const SizedBox(width: KnSpace.sm),
        Expanded(
          child: Text(
            AppLocalizations.of(context).aboutUnaudited,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
