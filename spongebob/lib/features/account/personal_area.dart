import 'package:spongebob/features/sensor/sensor_screen.dart';
import 'package:flutter/material.dart';
import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/data/demo_products.dart';
import 'package:spongebob/data/personal_store.dart';
import 'package:spongebob/features/account/account.dart';
import 'package:spongebob/features/account/personal_editor.dart';
import 'package:spongebob/features/home/home_screen.dart';
import 'package:spongebob/features/household/household_screen.dart';
import 'package:spongebob/features/household/widgets/preference_row.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/gradient_button.dart';
import 'package:spongebob/shared/widgets/icon_list_row.dart';
import 'package:spongebob/shared/widgets/screen_header.dart';
import 'package:spongebob/shared/widgets/section_header.dart';
import 'package:spongebob/shared/widgets/water_dial.dart';

// Mounted with a UID key. No snapshots or listeners survive an account switch.
class PersonalArea extends StatefulWidget {
  const PersonalArea({
    super.key,
    required this.uid,
    required this.accounts,
    required this.index,
    required this.onOpenProfile,
    required this.onCloseProfile,
  });
  final String uid;
  final Accounts accounts;
  final int index;
  final VoidCallback onOpenProfile, onCloseProfile;
  @override
  State<PersonalArea> createState() => _PersonalAreaState();
}

class _PersonalAreaState extends State<PersonalArea> {
  late final store = widget.accounts.store(widget.uid);
  late Stream<Fields> profile = store.profile;
  int limit = 30;
  late Stream<List<Measurement>> history = store.history(limit);

  Future<void> write(Future<void> operation) async {
    try {
      await operation;
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not save changes. Please try again.'),
          ),
        );
      }
    }
  }

  void edit(EditorMode mode, Fields data, {Map<String, num>? sample}) =>
      showModalBottomSheet<void>(
        context: context,
        useSafeArea: true,
        isScrollControlled: true,
        builder: (_) => PersonalEditor(
          store: store,
          mode: mode,
          data: data,
          sample: sample,
        ),
      );
  Widget get retry => TextButton(
    onPressed: () => setState(() {
      profile = store.profile;
      history = store.history(limit);
    }),
    child: const Text('Unable to load your data. Retry'),
  );
  @override
  Widget build(BuildContext context) => StreamBuilder<Fields>(
    stream: profile,
    builder: (context, p) => StreamBuilder<List<Measurement>>(
      stream: history,
      builder: (context, h) {
        final readings = h.data ?? <Measurement>[];
        final data = p.data ?? {};
        final loading = p.hasError
            ? retry
            : const Center(child: CircularProgressIndicator());
        if (widget.index == 4) {
          return HouseholdScreen(
            onBack: widget.onCloseProfile,
            personal: p.hasData ? household(data) : loading,
          );
        }
        return SafeArea(
          bottom: false,
          child: ListView(
            key: ValueKey(widget.index),
            padding: const EdgeInsets.all(20),
            children: [
              ScreenHeader(
                caption: data['household'] as String? ?? 'TapLine',
                title: ['My water', 'Plan', 'Trends', 'Shelf'][widget.index],
                onOpenProfile: widget.onOpenProfile,
              ),
              const SizedBox(height: 24),
              if (!p.hasData)
                loading
              else if (widget.index == 3)
                ...shelf(data)
              else if (widget.index == 1)
                ...plan(data)
              else if (h.hasError)
                retry
              else if (!h.hasData)
                const Center(child: CircularProgressIndicator())
              else ...[
                if (widget.index == 0)
                  ...home(readings.firstOrNull, data)
                else ...[
                  if (readings.isEmpty)
                    const AppCard(
                      child: Text(
                        'Save your first reading to start tracking changes.',
                      ),
                    )
                  else ...[
                    if (readings.length > 1) ...[
                      summary(readings),
                      const SizedBox(height: 20),
                    ],
                    const SectionHeader(label: 'Reading history'),
                    for (final row in readings) ...[
                      const SizedBox(height: 14),
                      details(row),
                    ],
                    if (readings.length == limit)
                      TextButton(
                        onPressed: () => setState(() {
                          limit += 30;
                          history = store.history(limit);
                        }),
                        child: const Text('Show older readings'),
                      ),
                  ],
                ],
              ],
            ],
          ),
        );
      },
    ),
  );

  String date(Measurement r) {
    final time = r.recorded;
    if (time == null) return 'Syncing…';
    final format = MaterialLocalizations.of(context);
    return '${format.formatMediumDate(time)} · ${format.formatTimeOfDay(TimeOfDay.fromDateTime(time))}';
  }

  Widget details(Measurement r) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(r.tap, style: AppText.title),
        Text(date(r), style: AppText.sub),
        const SizedBox(height: 12),
        for (final (label, value) in [
          if (r.score != null) ('Score', '${r.score}/100'),
          ('Hardness', '${r.hardness} ppm'),
          ('Chlorine', '${r.chlorine} mg/L'),
          ('pH', '${r.ph}'),
          ('Dissolved solids', '${r.tds} ppm'),
        ])
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                Expanded(child: Text(label, style: AppText.body)),
                Flexible(child: Text(value, style: AppText.cardTitle)),
              ],
            ),
          ),
      ],
    ),
  );

  Widget summary(List<Measurement> readings) {
    final tap = readings.first.tap;
    final same = readings
        .where((r) => r.tap == tap)
        .take(7)
        .toList()
        .reversed
        .toList();
    final max = same.fold<num>(1, (n, r) => n > r.hardness ? n : r.hardness);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Hardness · $tap', style: AppText.title),
          Text('Last ${same.length} readings · ppm', style: AppText.body),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final r in same)
                Expanded(
                  child: Column(
                    children: [
                      FittedBox(
                        child: Text('${r.hardness}', style: AppText.sub),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        width: 20,
                        height: 4 + 88 * r.hardness / max,
                        decoration: BoxDecoration(
                          gradient: AppColors.brandGradientDiagonal,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> home(Measurement? r, Fields data) {
    void detail() {
      if (r != null) {
        showModalBottomSheet<void>(
          context: context,
          builder: (_) => SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: details(r),
            ),
          ),
        );
      }
    }

    return [
      if (r == null) ...[
        const SizedBox(height: 30),
        const Icon(
          Icons.water_drop_outlined,
          size: 88,
          color: AppColors.violet,
        ),
        const SizedBox(height: 20),
        const Text(
          'Your first reading',
          textAlign: TextAlign.center,
          style: AppText.title,
        ),
        const Text(
          'Enter measurements from your water test.',
          textAlign: TextAlign.center,
          style: AppText.body,
        ),
      ] else ...[
        if (r.score != null)
          WaterDial(score: r.score!, onTap: detail)
        else
          const Icon(
            Icons.water_drop_rounded,
            size: 82,
            color: AppColors.violet,
          ),
        const SizedBox(height: 20),
        Text(r.tap, style: AppText.title, textAlign: TextAlign.center),
        Text(date(r), style: AppText.body, textAlign: TextAlign.center),
      ],
      const SizedBox(height: 24),
      GradientButton(
        label: 'New reading',
        icon: Icons.add,
        onPressed: () => edit(EditorMode.reading, data),
      ),
      SensorButton(
        onImport: (sample) => edit(EditorMode.reading, data, sample: sample),
      ),
      if (r != null) ...[
        const SizedBox(height: 20),
        SectionHeader(
          label: 'Latest results',
          actionLabel: 'See all',
          onAction: detail,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: ReadingMetric(
                icon: Icons.diamond_outlined,
                color: const Color(0xFFFF772A),
                highlight: const Color(0xFFFFDD73),
                label: 'Hardness',
                value: '${r.hardness}',
                unit: 'ppm',
                onTap: detail,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ReadingMetric(
                icon: Icons.science_outlined,
                color: const Color(0xFF009794),
                highlight: const Color(0xFF65FDC3),
                label: 'Chlorine',
                value: '${r.chlorine}',
                unit: 'mg/L',
                onTap: detail,
              ),
            ),
          ],
        ),
      ],
    ];
  }

  List<Widget> plan(Fields data) => [
    SectionHeader(
      label: 'My routine',
      actionLabel: 'Edit',
      onAction: () => edit(EditorMode.routine, data),
    ),
    const SizedBox(height: 10),
    AppCard(
      child: Text(
        data['routine'] ?? 'Add your daily water routine here.',
        style: AppText.body,
      ),
    ),
    const SizedBox(height: 22),
    const SectionHeader(label: 'Saved products'),
    if ((data['products'] as List? ?? []).isEmpty)
      const Text('Bookmark products on the Shelf.', style: AppText.body),
    ...shelf(data, savedOnly: true),
  ];

  List<Widget> shelf(Fields data, {bool savedOnly = false}) {
    final saved = data['products'] as List? ?? [];
    return [
      for (final selected in [true, if (!savedOnly) false]) ...[
        if (!savedOnly)
          SectionHeader(
            label: selected ? 'Saved · ${saved.length}' : 'Explore',
          ),
        if (selected && saved.isEmpty && !savedOnly)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Text(
              'Tap a bookmark to save a product.',
              style: AppText.body,
            ),
          ),
        for (final item in DemoProducts.shelf.where(
          (p) => saved.contains(p.id) == selected,
        ))
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: AppCard(
              padding: EdgeInsets.zero,
              child: IconListRow(
                icon: Icons.local_drink_outlined,
                title: item.name,
                subtitle: '${item.brand} · ${item.size}',
                trailing: IconButton(
                  tooltip: selected
                      ? 'Remove ${item.name}'
                      : 'Save ${item.name}',
                  icon: Icon(
                    selected ? Icons.bookmark : Icons.bookmark_border,
                    color: AppColors.violetDeep,
                  ),
                  onPressed: () => write(store.bookmark(item.id, !selected)),
                ),
              ),
            ),
          ),
      ],
    ];
  }

  Widget household(Fields data) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SectionHeader(
        label: 'Household',
        actionLabel: 'Edit',
        onAction: () => edit(EditorMode.household, data),
      ),
      const SizedBox(height: 10),
      AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(data['household'] ?? 'Set up your home', style: AppText.title),
            const SizedBox(height: 12),
            Text(
              'Members · ${data["members"] ?? "None added"}',
              style: AppText.body,
            ),
            const SizedBox(height: 8),
            Text('Taps · ${data["taps"] ?? "None added"}', style: AppText.body),
          ],
        ),
      ),
      const SizedBox(height: 24),
      SensorButton(
        onImport: (sample) => edit(EditorMode.reading, data, sample: sample),
      ),
      const SectionHeader(label: 'Preferences'),
      const SizedBox(height: 10),
      AppCard(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            for (final (key, title, subtitle) in [
              ('alerts', 'Hard water alerts', 'When hardness changes'),
              ('digest', 'Weekly digest', 'A summary of readings'),
              ('sharing', 'Share zone data', 'Allow anonymous averages'),
            ])
              PreferenceRow(
                title: title,
                subtitle: subtitle,
                value: data[key] ?? false,
                onChanged: (v) => write(store.update({key: v})),
              ),
          ],
        ),
      ),
      const SizedBox(height: 14),
      const Text(
        'Preferences are saved. Notifications and data sharing are not active yet.',
        style: AppText.sub,
      ),
    ],
  );
}
