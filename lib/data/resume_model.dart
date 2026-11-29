import 'package:flutter/material.dart';

import '../core/localization.dart';

/// Модель резюме. Сами тексты лежат в `resume.dart` — правь их там,
/// структуру менять не нужно.
@immutable
class Resume {
  const Resume({
    required this.name,
    required this.birthYear,
    required this.role,
    required this.tagline,
    required this.location,
    required this.availability,
    required this.about,
    required this.facts,
    required this.skillGroups,
    required this.projects,
    required this.timeline,
    required this.languages,
    required this.contacts,
    required this.siteUrl,
  });

  final L name;
  final L birthYear;
  final L role;

  /// Одно-два предложения под именем в шапке.
  final L tagline;
  final L location;

  /// Статус поиска работы, показывается «плашкой» в шапке.
  final L availability;

  /// Абзацы блока «Обо мне».
  final List<L> about;
  final List<Fact> facts;
  final List<SkillGroup> skillGroups;
  final List<Project> projects;
  final List<TimelineEntry> timeline;
  final List<LanguageSkill> languages;
  final List<ContactLink> contacts;
  final String siteUrl;

  /// Контакты, которые попадут в PDF и в подвал сайта.
  Iterable<ContactLink> get primaryContacts =>
      contacts.where((c) => c.showInResume);
}

@immutable
class Fact {
  const Fact({required this.label, required this.value, required this.icon});

  final L label;
  final L value;
  final IconData icon;
}

@immutable
class SkillGroup {
  const SkillGroup({
    required this.title,
    required this.icon,
    required this.skills,
  });

  final L title;
  final IconData icon;
  final List<L> skills;
}

enum ProjectStatus {
  moderation(
    L('На модерации в RuStore', 'In review at RuStore'),
    Icons.hourglass_top_rounded,
  ),
  published(L('Опубликовано', 'Published'), Icons.verified_rounded),
  inProgress(L('В разработке', 'In progress'), Icons.build_rounded);

  const ProjectStatus(this.label, this.icon);

  final L label;
  final IconData icon;
}

@immutable
class Project {
  const Project({
    required this.name,
    required this.tagline,
    required this.description,
    required this.status,
    required this.year,
    required this.highlights,
    required this.tech,
    required this.links,
    this.iconAsset,
    this.accent,
    this.screenshots = const [],
    this.stats = const [],
  });

  final String name;
  final L tagline;
  final L description;
  final ProjectStatus status;
  final String year;

  /// Ключевые фичи — идут списком на карточке и в PDF.
  final List<L> highlights;
  final List<String> tech;
  final List<ProjectLink> links;
  final String? iconAsset;
  final Color? accent;

  /// Пути к скриншотам в assets/images. Пока пусто — на сайте
  /// галерея скрыта.
  final List<String> screenshots;
  final List<ProjectStat> stats;
}

@immutable
class ProjectStat {
  const ProjectStat({required this.value, required this.label});

  final String value;
  final L label;
}

@immutable
class ProjectLink {
  const ProjectLink({
    required this.label,
    required this.url,
    required this.icon,
    this.isPrimary = false,
    this.enabled = true,
    this.disabledHint,
  });

  final L label;
  final String url;
  final IconData icon;
  final bool isPrimary;

  /// Выключенная ссылка показывается неактивной кнопкой с подсказкой —
  /// так оформлена ссылка на стор, пока приложение на модерации.
  final bool enabled;
  final L? disabledHint;
}

enum TimelineKind {
  work(L('Работа', 'Work'), Icons.work_outline_rounded),
  education(L('Образование', 'Education'), Icons.school_outlined),
  service(L('Срочная служба', 'Military service'), Icons.shield_outlined),
  project(L('Проект', 'Project'), Icons.rocket_launch_outlined);

  const TimelineKind(this.label, this.icon);

  final L label;
  final IconData icon;
}

@immutable
class TimelineEntry {
  const TimelineEntry({
    required this.period,
    required this.title,
    required this.org,
    required this.kind,
    this.description = const L('', ''),
    this.bullets = const [],
    this.isCurrent = false,
    this.emphasizeDescription = false,
  });

  final L period;
  final L title;
  final L org;
  final TimelineKind kind;
  final L description;
  final List<L> bullets;
  final bool isCurrent;
  final bool emphasizeDescription;
}

@immutable
class LanguageSkill {
  const LanguageSkill({
    required this.name,
    required this.level,
    this.description = const L('', ''),
  });

  final L name;
  final L level;

  final L description;
}

enum ContactKind { email, telegram, github, vk, phone, site }

@immutable
class ContactLink {
  const ContactLink({
    required this.kind,
    required this.label,
    required this.value,
    required this.url,
    this.svgAsset,
    this.icon,
    this.showInResume = true,
    this.showInHeader = true,
  });

  final ContactKind kind;
  final L label;

  /// То, что видит человек: адрес почты, ник в телеграме и т.д.
  final String value;
  final String url;
  final String? svgAsset;
  final IconData? icon;
  final bool showInResume;
  final bool showInHeader;
}
