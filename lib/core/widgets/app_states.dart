import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../errors/app_exception.dart';
import '../l10n/tr.dart';
import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';
import 'app_button.dart';
import 'app_progress_indicator.dart';

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.compact = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool compact;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: compact ? Space.l : Space.xxxl,
            horizontal: Space.l,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: compact ? 30 : 42, color: context.colors.label3),
                const SizedBox(height: Space.m),
                Text(title, style: context.text.headline, textAlign: TextAlign.center),
                const SizedBox(height: Space.xs),
                Text(message, style: context.text.subhead, textAlign: TextAlign.center),
                if (actionLabel != null) ...[
                  const SizedBox(height: Space.l),
                  AppButton(
                    label: actionLabel!,
                    onPressed: onAction,
                    style: AppButtonStyle.tinted,
                    small: true,
                  ),
                ],
              ],
            ),
          ),
        ),
      );
}

class AppLoadingState extends StatelessWidget {
  const AppLoadingState({this.message, super.key});

  final String? message;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(Space.xxl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppProgressIndicator(),
              if (message != null) ...[
                const SizedBox(height: Space.m),
                Text(message!, style: context.text.subhead, textAlign: TextAlign.center),
              ],
            ],
          ),
        ),
      );
}

class AppErrorState extends StatelessWidget {
  const AppErrorState({required this.error, this.onRetry, super.key});

  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => AppEmptyState(
        icon: Icons.error_outline_rounded,
        title: tr('Niečo sa nepodarilo'),
        message: tr(userMessageFor(error)),
        actionLabel: onRetry == null ? null : tr('Skúsiť znova'),
        onAction: onRetry,
      );
}

/// Renders loading, error and data states of an [AsyncValue] consistently.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({required this.value, required this.builder, this.onRetry, super.key});

  final AsyncValue<T> value;
  final Widget Function(T data) builder;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => switch (value) {
        // Keep showing data while it refreshes.
        AsyncValue(hasValue: true, :final value) => builder(value as T),
        AsyncError(:final error) => AppErrorState(error: error, onRetry: onRetry),
        _ => const AppLoadingState(),
      };
}
