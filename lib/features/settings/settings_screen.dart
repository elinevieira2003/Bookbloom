import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/palette.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/app_logo.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/language_picker.dart';
import '../../core/widgets/messenger.dart';
import '../../l10n/generated/app_localizations.dart';
import '../focus/focus_session.dart';
import '../focus/plant_labels.dart';
import '../focus/plant_painter.dart';
import '../help/tour/tour_anchor.dart';
import 'settings_notifier.dart';

/// Settings (spec §8.7): appearance (theme, color, font, text size),
/// language, focus, help & about. Every change applies at once.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final theme = Theme.of(context);

    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 8),
      child: Semantics(
        header: true,
        child: Text(text, style: theme.textTheme.titleLarge),
      ),
    );
    Widget label(String text) => Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(text, style: theme.textTheme.titleSmall),
    );

    return AppScaffold(
      title: l10n.navSettings,
      helpSection: 'settings',
      body: Align(
        alignment: AlignmentDirectional.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            // Build the whole (short) page, so the guided tour can find
            // and scroll to any part of it.
            scrollCacheExtent: const ScrollCacheExtent.pixels(4000),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            children: [
              heading(l10n.settingsAppearance),
              Text(l10n.settingsThemeMode, style: theme.textTheme.titleSmall),
              const SizedBox(height: 8),
              TourAnchor(
                id: 'settings.appearance',
                child: SegmentedButton<ThemeMode>(
                  segments: [
                    ButtonSegment(
                      value: ThemeMode.system,
                      icon: const Icon(Icons.brightness_auto_rounded),
                      label: Text(l10n.themeSystem),
                    ),
                    ButtonSegment(
                      value: ThemeMode.light,
                      icon: const Icon(Icons.light_mode_rounded),
                      label: Text(l10n.themeLight),
                    ),
                    ButtonSegment(
                      value: ThemeMode.dark,
                      icon: const Icon(Icons.dark_mode_rounded),
                      label: Text(l10n.themeDark),
                    ),
                  ],
                  selected: {settings.themeMode},
                  onSelectionChanged: (s) => notifier.setThemeMode(s.first),
                ),
              ),
              label(l10n.settingsColorTheme),
              Wrap(
                spacing: 4,
                runSpacing: 12,
                children: [
                  for (final preset in SeedPreset.values)
                    _ColorOption(
                      preset: preset,
                      label: _colorName(l10n, preset),
                      selected: settings.seed == preset,
                      onTap: () => notifier.setSeed(preset),
                    ),
                ],
              ),
              label(l10n.settingsFont),
              _FontPicker(
                selected: settings.font,
                onSelected: notifier.setFont,
              ),
              label(l10n.settingsTextSize),
              _TextSizeControl(
                value: settings.textScale,
                onChanged: notifier.setTextScale,
              ),
              const SizedBox(height: 16),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: OutlinedButton.icon(
                  onPressed: settings.hasDefaultAppearance
                      ? null
                      : () {
                          final before = notifier.resetAppearance();
                          showAppSnackBar(
                            l10n.settingsResetDone,
                            actionLabel: l10n.undo,
                            onAction: () => notifier.restoreAppearance(before),
                          );
                        },
                  icon: const Icon(Icons.restart_alt_rounded),
                  label: Text(l10n.settingsResetAppearance),
                ),
              ),
              heading(l10n.settingsLanguage),
              const LanguageTile(),
              heading(l10n.navFocus),
              Text(
                l10n.settingsDefaultPlant,
                style: theme.textTheme.titleSmall,
              ),
              const SizedBox(height: 4),
              Text(
                l10n.settingsDefaultPlantHint,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              SegmentedButton<PlantType>(
                showSelectedIcon: false,
                segments: [
                  for (final p in PlantType.values)
                    ButtonSegment(
                      value: p,
                      icon: PlantView(
                        type: p,
                        growth: 4,
                        size: 24,
                        showGround: false,
                        semanticLabel: '',
                      ),
                      label: Text(plantName(l10n, p)),
                    ),
                ],
                selected: {settings.defaultPlant},
                onSelectionChanged: (s) => notifier.setDefaultPlant(s.first),
              ),
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: settings.finishAlert,
                onChanged: notifier.setFinishAlert,
                secondary: const Icon(Icons.notifications_active_outlined),
                title: Text(l10n.settingsFinishAlert),
                subtitle: Text(l10n.settingsFinishAlertHint),
              ),
              heading(l10n.settingsHelpAbout),
              TourAnchor(
                id: 'settings.replay',
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.replay_rounded),
                  title: Text(l10n.settingsReplayTutorial),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/onboarding?replay=1'),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.help_outline_rounded),
                title: Text(l10n.helpTitle),
                subtitle: Text(l10n.settingsHelpHint),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.push('/help/settings'),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.info_outline_rounded),
                title: Text(l10n.settingsAbout(kAppName)),
                subtitle: Text(l10n.aboutVersion(kAppVersion)),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _showAbout(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _showAbout(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  showDialog<void>(
    context: context,
    builder: (context) {
      final theme = Theme.of(context);
      return AlertDialog(
        scrollable: true,
        icon: const AppLogo(size: 72),
        title: Text(kAppName, textAlign: TextAlign.center),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.aboutVersion(kAppVersion),
                style: theme.textTheme.labelLarge,
              ),
              const SizedBox(height: 12),
              Text(l10n.aboutDescription, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(
                l10n.aboutCourse,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 16),
              Text(l10n.aboutMembers, style: theme.textTheme.titleSmall),
              const SizedBox(height: 4),
              for (final m in kGroupMembers) Text(m),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.close),
          ),
        ],
      );
    },
  );
}

/// The four fonts, each written in itself; the chosen one has a check.
class _FontPicker extends StatelessWidget {
  const _FontPicker({required this.selected, required this.onSelected});

  final AppFont selected;
  final ValueChanged<AppFont> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (final font in AppFont.values)
            ListTile(
              selected: font == selected,
              onTap: () => onSelected(font),
              title: Text(
                fontLabel(font),
                style: fontPreview(font, theme.textTheme.titleMedium),
              ),
              subtitle: font == AppFont.lora ? Text(l10n.fontDefault) : null,
              trailing: font == selected
                  ? const Icon(Icons.check_circle_rounded)
                  : const Icon(Icons.circle_outlined),
            ),
        ],
      ),
    );
  }
}

/// Text size slider (85%–140%) with smaller/larger buttons and a sample
/// sentence. The sample follows the slider while dragging; the app changes
/// when the finger lifts, so the page doesn't jump under it.
class _TextSizeControl extends StatefulWidget {
  const _TextSizeControl({required this.value, required this.onChanged});

  final double value;
  final ValueChanged<double> onChanged;

  @override
  State<_TextSizeControl> createState() => _TextSizeControlState();
}

class _TextSizeControlState extends State<_TextSizeControl> {
  double? _dragging;

  static const _step = 0.05;

  void _nudge(double delta) => widget.onChanged(
    (widget.value + delta)
        .clamp(AppSettings.minTextScale, AppSettings.maxTextScale)
        .toDouble(),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final value = _dragging ?? widget.value;
    final percent = (value * 100).round();
    // The app already applies the saved size; while dragging, the sample
    // shows the new size relative to it.
    final ratio = value / widget.value;
    final scaler = MediaQuery.textScalerOf(context);

    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 16),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: l10n.settingsTextSmaller,
                  onPressed: widget.value > AppSettings.minTextScale
                      ? () => _nudge(-_step)
                      : null,
                  icon: const Icon(Icons.text_decrease_rounded),
                ),
                Expanded(
                  child: Slider(
                    value: value,
                    min: AppSettings.minTextScale,
                    max: AppSettings.maxTextScale,
                    divisions: 11,
                    label: l10n.settingsTextSizeValue(percent),
                    semanticFormatterCallback: (v) =>
                        l10n.settingsTextSizeValue((v * 100).round()),
                    onChanged: (v) => setState(() => _dragging = v),
                    onChangeEnd: (v) {
                      setState(() => _dragging = null);
                      widget.onChanged(v);
                    },
                  ),
                ),
                IconButton(
                  tooltip: l10n.settingsTextLarger,
                  onPressed: widget.value < AppSettings.maxTextScale
                      ? () => _nudge(_step)
                      : null,
                  icon: const Icon(Icons.text_increase_rounded),
                ),
              ],
            ),
            Text(
              l10n.settingsTextSizeValue(percent),
              style: theme.textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.linear(scaler.scale(14) / 14 * ratio),
                ),
                child: Text(
                  l10n.settingsTextSample,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.4),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _colorName(AppLocalizations l10n, SeedPreset preset) => switch (preset) {
  SeedPreset.brown => l10n.colorBrown,
  SeedPreset.wine => l10n.colorWine,
  SeedPreset.petrol => l10n.colorPetrol,
  SeedPreset.rust => l10n.colorRust,
};

/// A round color swatch with its name; the chosen one shows a check mark.
class _ColorOption extends StatelessWidget {
  const _ColorOption({
    required this.preset,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final SeedPreset preset;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = AppTheme.lightScheme(preset).primary;
    final onColor =
        ThemeData.estimateBrightnessForColor(color) == Brightness.dark
        ? Colors.white
        : Colors.black;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: SizedBox(
            width: 72,
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected
                          ? theme.colorScheme.onSurface
                          : Colors.transparent,
                      width: 3,
                    ),
                  ),
                  child: selected
                      ? Icon(Icons.check_rounded, color: onColor)
                      : null,
                ),
                const SizedBox(height: 6),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: selected ? FontWeight.w700 : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
