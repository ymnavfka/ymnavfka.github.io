import 'package:flutter/material.dart';

import '../core/layout.dart';
import '../core/localization.dart';
import '../core/theme.dart';
import '../data/resume.dart';
import '../data/ui_strings.dart';
import '../widgets/app_button.dart';
import '../widgets/contact_icons.dart';
import '../widgets/download_resume_button.dart';
import '../widgets/hover_builder.dart';
import '../widgets/reveal.dart';

/// Первый экран: имя, роль, короткий рассказ о себе и главные кнопки.
class HeroSection extends StatelessWidget {
  const HeroSection({required this.onSeeProjects, super.key});

  final VoidCallback onSeeProjects;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final screenHeight = MediaQuery.sizeOf(context).height;

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: screenHeight * 0.92),
      padding: EdgeInsets.only(
        top: Layout.navHeight + (isMobile ? 48 : 72),
        bottom: isMobile ? 64 : 96,
        left: Layout.horizontalPadding(context),
        right: Layout.horizontalPadding(context),
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: Layout.maxContentWidth,
              ),
              child: _content(context),
            ),
          ),
          if (!isMobile)
            Positioned(bottom: 0, child: _ScrollHint(onTap: onSeeProjects)),
        ],
      ),
    );
  }

  Widget _content(BuildContext context) {
    final palette = context.palette;

    if (context.isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(child: _Portrait(size: 200)),
          const SizedBox(height: 40),
          _Intro(onSeeProjects: onSeeProjects),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(flex: 7, child: _Intro(onSeeProjects: onSeeProjects)),
        const SizedBox(width: 56),
        Expanded(
          flex: 5,
          child: Reveal(
            delay: const Duration(milliseconds: 160),
            child: _Portrait(
              size: context.adaptive(
                mobile: 220.0,
                tablet: 280.0,
                desktop: 360.0,
              ),
              glow: palette.glow,
            ),
          ),
        ),
      ],
    );
  }
}

/// Подсказка «листай вниз» под первым экраном.
class _ScrollHint extends StatefulWidget {
  const _ScrollHint({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_ScrollHint> createState() => _ScrollHintState();
}

class _ScrollHintState extends State<_ScrollHint>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return HoverBuilder(
      onTap: widget.onTap,
      builder: (context, hovered) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.t(S.scrollHint).toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: hovered ? palette.accent : palette.textMuted,
            ),
          ),
          const SizedBox(height: 10),
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) => Transform.translate(
              offset: Offset(
                0,
                Curves.easeInOut.transform(_controller.value) * 6,
              ),
              child: child,
            ),
            child: Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 22,
              color: hovered ? palette.accent : palette.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro({required this.onSeeProjects});

  final VoidCallback onSeeProjects;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final textTheme = Theme.of(context).textTheme;
    final isMobile = context.isMobile;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Reveal(child: _AvailabilityBadge()),
        const SizedBox(height: 26),
        Reveal(
          delay: const Duration(milliseconds: 80),
          child: Text(
            context.t(resume.name),
            style:
                (isMobile
                        ? textTheme.displayMedium?.copyWith(fontSize: 40)
                        : textTheme.displayLarge)
                    ?.copyWith(color: palette.textPrimary),
          ),
        ),
        const SizedBox(height: 12),
        Reveal(
          delay: const Duration(milliseconds: 140),
          child: ShaderMask(
            shaderCallback: (bounds) =>
                palette.accentGradient.createShader(bounds),
            child: Text(
              context.t(resume.role),
              style:
                  (isMobile
                          ? textTheme.headlineSmall
                          : textTheme.headlineMedium)
                      ?.copyWith(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Reveal(
          delay: const Duration(milliseconds: 200),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Text(context.t(resume.tagline), style: textTheme.bodyLarge),
          ),
        ),
        const SizedBox(height: 36),
        Reveal(
          delay: const Duration(milliseconds: 260),
          child: Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              const DownloadResumeButton(longLabel: true),
              AppButton(
                label: context.t(S.viewProjects),
                icon: Icons.arrow_downward_rounded,
                variant: AppButtonVariant.outlined,
                onPressed: onSeeProjects,
              ),
            ],
          ),
        ),
        const SizedBox(height: 36),
        Reveal(
          delay: const Duration(milliseconds: 320),
          child: ContactIconRow(
            contacts: resume.contacts.where((c) => c.showInHeader).toList(),
          ),
        ),
      ],
    );
  }
}

class _AvailabilityBadge extends StatelessWidget {
  const _AvailabilityBadge();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: palette.success.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: palette.success.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _PulsingDot(color: palette.success),
          const SizedBox(width: 9),
          Text(
            context.t(resume.availability),
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: palette.success),
          ),
        ],
      ),
    );
  }
}

class _PulsingDot extends StatefulWidget {
  const _PulsingDot({required this.color});

  final Color color;

  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 10,
      height: 10,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final t = Curves.easeOut.transform(_controller.value);
          return Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 10 + t * 12,
                height: 10 + t * 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.color.withValues(alpha: (1 - t) * 0.35),
                ),
              ),
              child!,
            ],
          );
        },
        child: Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.color,
          ),
        ),
      ),
    );
  }
}

/// Фотография в рамке с мягким свечением и подписью о городе.
class _Portrait extends StatelessWidget {
  const _Portrait({required this.size, this.glow});

  final double size;
  final Color? glow;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Align(
      alignment: context.isMobile ? Alignment.centerLeft : Alignment.center,
      child: SizedBox(
        width: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(size * 0.09),
                  gradient: palette.accentGradient,
                  boxShadow: [
                    BoxShadow(
                      color: glow ?? palette.glow,
                      blurRadius: 70,
                      spreadRadius: 6,
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(2),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(size * 0.085),
                  child: Image.asset(
                    resume.avatarAsset,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
              ),
            ),
            Positioned(
              left: -14,
              bottom: -18,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: palette.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: palette.border),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.18),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.place_outlined, size: 15, color: palette.accent),
                    const SizedBox(width: 7),
                    Text(
                      context.t(resume.location),
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
