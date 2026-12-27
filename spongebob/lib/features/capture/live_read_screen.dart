import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/data/demo_readings.dart';
import 'package:spongebob/features/capture/live_read_state.dart';
import 'package:spongebob/features/capture/widgets/capture_stat_tile.dart';
import 'package:spongebob/features/capture/widgets/channel_row.dart';
import 'package:spongebob/features/capture/widgets/sampling_waveform.dart';
import 'package:spongebob/navigation/app_routes.dart';
import 'package:spongebob/shared/widgets/progress_bars.dart';
import 'package:spongebob/shared/widgets/top_bar.dart';

/// Live read — the dark capture screen shown while the probe is in the water.
class LiveReadScreen extends StatefulWidget {
  const LiveReadScreen({super.key});

  @override
  State<LiveReadScreen> createState() => _LiveReadScreenState();
}

class _LiveReadScreenState extends State<LiveReadScreen> {
  /// The concept catches the read at 23 s, so the demo starts there.
  int _elapsed = 23;
  bool _fastSample = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(
      Duration(milliseconds: _fastSample ? 260 : 1000),
      (_) => _tick(),
    );
  }

  void _tick() {
    setState(() => _elapsed++);
    if (LiveReadState.at(_elapsed).isComplete) _finish();
  }

  void _finish() {
    _timer?.cancel();
    if (!mounted) return;
    HapticFeedback.mediumImpact();
    AppRoutes.openResult(context, replace: true);
  }

  void _toggleFastSample() {
    setState(() => _fastSample = !_fastSample);
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    final state = LiveReadState.at(_elapsed);

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimens.gutter),
          child: Column(
            children: [
              const SizedBox(height: AppDimens.sm),
              TopBar(
                dark: true,
                leading: CircleIconButton(
                  icon: Icons.close_rounded,
                  dark: true,
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                caption:
                    '${DemoReadings.latest.readLabel} · ${DemoReadings.latest.tap.split(' ').first}',
                trailing: CircleIconButton(
                  icon: Icons.bolt_rounded,
                  dark: true,
                  background: _fastSample
                      ? AppColors.mint.withValues(alpha: 0.22)
                      : AppColors.darkSurface,
                  foreground: AppColors.mint,
                  onTap: _toggleFastSample,
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: AppDimens.lg),
                      _Timer(label: state.timerLabel),
                      const SizedBox(height: AppDimens.sm),
                      Text(
                        'SAMPLING',
                        textAlign: TextAlign.center,
                        style: AppText.label.copyWith(
                          color: AppColors.darkMuted,
                          letterSpacing: 2.4,
                        ),
                      ),
                      const SizedBox(height: AppDimens.lg),
                      const SamplingWaveform(),
                      const SizedBox(height: AppDimens.lg),
                      Row(
                        children: [
                          Expanded(
                            child: CaptureStatTile(
                              label: 'Temp',
                              value: state.temperatureC.toStringAsFixed(1),
                              unit: '°C',
                            ),
                          ),
                          const SizedBox(width: AppDimens.sm),
                          Expanded(
                            child: CaptureStatTile(
                              label: 'Drift',
                              value: state.driftC.toStringAsFixed(1),
                              unit: '°C',
                            ),
                          ),
                          const SizedBox(width: AppDimens.sm),
                          Expanded(
                            child: CaptureStatTile(
                              label: 'Depth',
                              value: '${state.depthMm}',
                              unit: 'mm',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppDimens.ms),
                      _SampleWindow(state: state),
                      const SizedBox(height: AppDimens.lg),
                      Text(
                        'CHANNELS · ${state.lockedCount} LOCKED',
                        style: AppText.label.copyWith(
                          color: AppColors.darkMuted,
                        ),
                      ),
                      const SizedBox(height: AppDimens.xs),
                      for (var i = 0; i < state.channels.length; i++) ...[
                        if (i > 0)
                          const Divider(
                            color: AppColors.darkHairline,
                            height: 1,
                          ),
                        ChannelRow(channel: state.channels[i]),
                      ],
                      const SizedBox(height: AppDimens.md),
                    ],
                  ),
                ),
              ),
              _HoldStillPill(secondsLeft: state.secondsLeft, onTap: _finish),
              const SizedBox(height: AppDimens.md),
            ],
          ),
        ),
      ),
    );
  }
}

class _Timer extends StatelessWidget {
  const _Timer({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => AppColors.mintGradient.createShader(bounds),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 62,
          fontWeight: FontWeight.w800,
          letterSpacing: -2,
          height: 1,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _SampleWindow extends StatelessWidget {
  const _SampleWindow({required this.state});

  final LiveReadState state;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimens.md),
      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(AppDimens.radiusMd),
        boxShadow: const [
          BoxShadow(
            color: Color(0x660D0921),
            offset: Offset(4, 5),
            blurRadius: 9,
          ),
          BoxShadow(
            color: Color(0x553F3961),
            offset: Offset(-4, -4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'SAMPLE WINDOW',
                  style: AppText.label.copyWith(color: AppColors.darkMuted),
                ),
              ),
              Text(
                '${state.windowSeconds}',
                style: AppText.cardTitle.copyWith(color: Colors.white),
              ),
              Text(
                ' / ${DemoReadings.sampleWindowSeconds} s',
                style: AppText.sub.copyWith(color: AppColors.darkMuted),
              ),
            ],
          ),
          const SizedBox(height: AppDimens.ms),
          ThinProgressBar(
            value: state.windowProgress,
            height: 7,
            gradient: AppColors.mintGradient,
            trackColor: AppColors.darkHairline,
          ),
        ],
      ),
    );
  }
}

class _HoldStillPill extends StatelessWidget {
  const _HoldStillPill({required this.secondsLeft, required this.onTap});

  final int secondsLeft;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 46,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.darkSurface,
          borderRadius: BorderRadius.circular(AppDimens.radiusPill),
          boxShadow: const [
            BoxShadow(
              color: Color(0x660D0921),
              offset: Offset(4, 5),
              blurRadius: 9,
            ),
            BoxShadow(
              color: Color(0x553F3961),
              offset: Offset(-4, -4),
              blurRadius: 8,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: AppColors.mint,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: AppDimens.sm),
            Flexible(child:Text(
              'Hold the tip still · $secondsLeft s',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            )),
          ],
        ),
      ),
    );
  }
}
