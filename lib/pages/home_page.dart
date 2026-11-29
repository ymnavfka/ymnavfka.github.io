import 'package:flutter/material.dart';

import '../core/layout.dart';
import '../core/theme.dart';
import '../data/ui_strings.dart';
import '../sections/about_section.dart';
import '../sections/contact_section.dart';
import '../sections/experience_section.dart';
import '../sections/footer.dart';
import '../sections/hero_section.dart';
import '../sections/projects_section.dart';
import '../sections/skills_section.dart';
import '../widgets/reveal.dart';
import '../widgets/top_nav.dart';

/// Одностраничник: секции идут подряд, шапка следит за прокруткой
/// и подсвечивает текущий раздел.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scrollController = ScrollController();
  final _sectionKeys = List.generate(5, (_) => GlobalKey());

  bool _scrolled = false;
  bool _menuOpen = false;
  int _activeSection = -1;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    final offset = _scrollController.offset;
    final scrolled = offset > 12;

    var active = -1;
    for (var i = 0; i < _sectionKeys.length; i++) {
      final box =
          _sectionKeys[i].currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      if (box.localToGlobal(Offset.zero).dy <= Layout.navHeight + 120) {
        active = i;
      }
    }

    if (scrolled != _scrolled || active != _activeSection) {
      setState(() {
        _scrolled = scrolled;
        _activeSection = active;
      });
    }
  }

  void _scrollTo(GlobalKey key) {
    final box = key.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return;

    final target =
        _scrollController.offset +
        box.localToGlobal(Offset.zero).dy -
        Layout.navHeight -
        4;

    _scrollController.animateTo(
      target.clamp(0, _scrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  void _scrollToTop() => _scrollController.animateTo(
    0,
    duration: const Duration(milliseconds: 700),
    curve: Curves.easeInOutCubic,
  );

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    // На широком экране мобильное меню не нужно.
    if (_menuOpen && context.isDesktop) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _menuOpen) setState(() => _menuOpen = false);
      });
    }

    final navItems = [
      NavItem(label: S.navExperience, onTap: () => _scrollTo(_sectionKeys[0])),
      NavItem(label: S.navAbout, onTap: () => _scrollTo(_sectionKeys[1])),
      NavItem(label: S.navSkills, onTap: () => _scrollTo(_sectionKeys[2])),
      NavItem(label: S.navProjects, onTap: () => _scrollTo(_sectionKeys[3])),
      NavItem(label: S.navContacts, onTap: () => _scrollTo(_sectionKeys[4])),
    ];

    return Scaffold(
      backgroundColor: palette.background,
      body: ScrollScope(
        controller: _scrollController,
        child: Stack(
          children: [
            const Positioned.fill(child: _BackgroundGlow()),
            Positioned.fill(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    HeroSection(
                      onSeeProjects: () => _scrollTo(_sectionKeys[3]),
                    ),
                    ExperienceSection(key: _sectionKeys[0]),
                    AboutSection(key: _sectionKeys[1]),
                    SkillsSection(key: _sectionKeys[2]),
                    ProjectsSection(key: _sectionKeys[3]),
                    ContactSection(key: _sectionKeys[4]),
                    SiteFooter(onBackToTop: _scrollToTop),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: TopNav(
                items: navItems,
                activeIndex: _activeSection,
                scrolled: _scrolled,
                onLogoTap: _scrollToTop,
                onMenuTap: () => setState(() => _menuOpen = true),
              ),
            ),
            if (_menuOpen)
              Positioned.fill(
                child: MobileMenu(
                  items: navItems,
                  activeIndex: _activeSection,
                  onClose: () => setState(() => _menuOpen = false),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Мягкое свечение за первым экраном — чтобы фон не был плоским.
class _BackgroundGlow extends StatelessWidget {
  const _BackgroundGlow();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -220,
            right: -160,
            child: _Blob(
              size: 620,
              color: palette.accent.withValues(alpha: 0.14),
            ),
          ),
          Positioned(
            top: 260,
            left: -260,
            child: _Blob(
              size: 520,
              color: palette.accentSoft.withValues(alpha: 0.07),
            ),
          ),
        ],
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
      ),
    );
  }
}
