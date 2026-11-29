import 'package:flutter/material.dart';

import '../core/localization.dart';
import 'resume_model.dart';

/// ЕДИНСТВЕННЫЙ ФАЙЛ, КОТОРЫЙ НУЖНО ПРАВИТЬ, ЧТОБЫ ПОМЕНЯТЬ СОДЕРЖИМОЕ САЙТА.
///
/// Отсюда собирается и сам сайт, и PDF-резюме — тексты нигде не дублируются.
/// Каждая строка задаётся парой `L('русский текст', 'english text')`.
///
/// Места, которые точно стоит проверить, помечены комментарием `TODO:`.
const resume = Resume(
  name: L('Никита Дмитриевич Морозов', 'Nikita Dmitrievich Morozov'),
  birthYear: L('2002 г.р.', 'Born 2002'),
  role: L('Flutter-разработчик', 'Flutter Developer'),
  tagline: L(
    'Разрабатываю мобильные приложения на Dart и Flutter. '
        'Самостоятельно создал Mango Balance — приложение для учёта финансов, '
        'опубликованное в RuStore. Ищу позицию Flutter-разработчика.',
    'I build mobile apps with Dart and Flutter. I independently built '
        'Mango Balance, a personal finance app published on RuStore. '
        'Looking for a Flutter developer role.',
  ),
  location: L('Санкт-Петербург, Россия', 'Saint Petersburg, Russia'),
  availability: L(
    'Открыт ко всем предложениям',
    'Open to any roles',
  ),
  // TODO: замени на свой домен, если появится собственный.
  siteUrl: 'https://ymnavfka.github.io',

  about: [
    L(
      'Я Flutter-разработчик из Санкт-Петербурга. В 2026 году окончил '
          'Санкт-Петербургский политехнический университет Петра Великого '
          'по направлению «Программная инженерия». Основной язык — Dart.',
      'I am a Flutter developer based in Saint Petersburg. In 2026, '
          'I graduated from Peter the Great St. Petersburg Polytechnic '
          'University with a bachelor’s degree in Software Engineering. '
          'My primary language is Dart.',
    ),
    L(
      'Мой основной проект — Mango Balance, опубликованный в RuStore. '
          'Самостоятельно разработал приложение: от архитектуры и локальной '
          'базы данных до интерфейса и выпуска. Оно помогает вести счета, '
          'планировать бюджеты и анализировать расходы без подключения к сети.',
      'My main project is Mango Balance, published on RuStore. I built it '
          'independently, from architecture and a local database to the UI and '
          'release. It helps users manage accounts, plan budgets and analyze '
          'spending offline.',
    ),
  ],

  facts: [
    Fact(
      icon: Icons.place_outlined,
      label: L('Город', 'Location'),
      value: L('Санкт-Петербург', 'Saint Petersburg'),
    ),
    Fact(
      icon: Icons.school_outlined,
      label: L('Образование', 'Education'),
      value: L('СПбПУ, бакалавр, 2026', 'SPbPU, bachelor’s degree, 2026'),
    ),
    Fact(
      icon: Icons.code_rounded,
      label: L('Стек', 'Main stack'),
      value: L('Flutter / Dart', 'Flutter / Dart'),
    ),
    Fact(
      icon: Icons.schedule_rounded,
      label: L('Занятость', 'Availability'),
      value: L('Полная, гибрид или удалёнка', 'Full-time, hybrid or remote'),
    ),
  ],

  skillGroups: [
    SkillGroup(
      icon: Icons.phone_iphone_rounded,
      title: L('Мобильная разработка', 'Mobile development'),
      skills: [
        L('Dart', 'Dart'),
        L('Flutter', 'Flutter'),
        L('Material 3', 'Material 3'),
        L('Адаптивная вёрстка', 'Responsive layouts'),
        L('Анимации', 'Animations'),
        L('Локальные уведомления', 'Local notifications'),
      ],
    ),
    SkillGroup(
      icon: Icons.architecture_rounded,
      title: L('Архитектура и состояние', 'Architecture & state'),
      skills: [
        L('Clean Architecture', 'Clean Architecture'),
        L('BLoC / Cubit', 'BLoC / Cubit'),
        L('GetIt (DI)', 'GetIt (DI)'),
        L('SOLID', 'SOLID'),
        L('Repository pattern', 'Repository pattern'),
        L('Реактивные стримы', 'Reactive streams'),
      ],
    ),
    SkillGroup(
      icon: Icons.storage_rounded,
      title: L('Данные', 'Data'),
      skills: [
        L('SQLite', 'SQLite'),
        L('Drift', 'Drift'),
        L('Миграции БД', 'Database migrations'),
        L('SharedPreferences', 'SharedPreferences'),
        L('XLSX импорт/экспорт', 'XLSX import/export'),
        L('SQL', 'SQL'),
      ],
    ),
    SkillGroup(
      icon: Icons.handyman_outlined,
      title: L('Инструменты', 'Tools'),
      skills: [
        L('Git / GitHub', 'Git / GitHub'),
        L('GitHub Actions', 'GitHub Actions'),
        L('VS Code', 'VS Code'),
        L('Linux', 'Linux'),
      ],
    ),
  ],

  projects: [
    Project(
      name: 'Mango Balance',
      year: '2025',
      accent: Color(0xFFFFA23A),
      iconAsset: 'assets/images/mango_icon.png',
      status: ProjectStatus.published,
      tagline: L(
        'Приложение для учёта личных финансов, которое работает полностью '
            'офлайн',
        'A personal finance tracker that works fully offline',
      ),
      description: L(
        'Кроссплатформенное Flutter-приложение: доходы, расходы и переводы '
            'между счетами, категории, бюджеты с лимитами, графики и '
            'аналитика, импорт и экспорт в XLSX. Все данные хранятся только '
            'на устройстве — ничего не уходит на сервер.',
        'A cross-platform Flutter app: income, expenses and transfers '
            'between accounts, categories, budgets with limits, charts and '
            'analytics, XLSX import and export. All data stays on the '
            'device — nothing is sent to a server.',
      ),
      highlights: [
        L(
          'Реализовал изолированные финансовые профили с мгновенным '
              'переключением',
          'Implemented isolated finance profiles with instant switching',
        ),
        L(
          'Добавил бюджеты на неделю, месяц и год с прогрессом по категориям',
          'Built weekly, monthly and yearly budgets with per-category progress',
        ),
        L(
          'Интерактивные графики: круговая диаграмма трат и динамика по '
              'периодам',
          'Interactive charts: expense donut and income/expense over time',
        ),
        L(
          'Импорт и экспорт XLSX, чтобы данные всегда оставались у '
              'пользователя',
          'XLSX import and export, so the data always belongs to the user',
        ),
        L(
          'Слоистая архитектура: data / domain / presentation, BLoC и DI '
              'через GetIt',
          'Layered architecture: data / domain / presentation, BLoC and DI',
        ),
        L(
          'Локальная база на SQLite (Drift) с версионными миграциями',
          'Local SQLite database (Drift) with versioned migrations',
        ),
      ],
      tech: [
        'Flutter',
        'Dart',
        'BLoC',
        'Drift',
        'SQLite',
        'GetIt',
        'fl_chart',
        'excel',
        'flutter_local_notifications',
      ],
      links: [
        ProjectLink(
          label: L('Скачать в RuStore', 'Get it on RuStore'),
          url:
              'https://www.rustore.ru/catalog/app/io.github.ymnavfka.mangobalance',
          icon: Icons.download_rounded,
          isPrimary: true,
        ),
        ProjectLink(
          label: L('Исходный код', 'Source code'),
          url: 'https://github.com/ymnavfka/mango_balance',
          icon: Icons.code_rounded,
        ),
      ],
      // TODO: положи скриншоты в assets/images и перечисли их здесь,
      // например: ['assets/images/mango_1.png', 'assets/images/mango_2.png'].
      // Пустой список скрывает галерею на сайте.
      screenshots: [],
    ),
  ],

  timeline: [
    TimelineEntry(
      kind: TimelineKind.education,
      period: L('2022 — 2026', '2022 — 2026'),
      title: L(
        'Бакалавр, 09.03.04 «Программная инженерия»',
        'Bachelor’s degree in Software Engineering (09.03.04)',
      ),
      org: L(
        'Санкт-Петербургский политехнический университет Петра Великого',
        'Peter the Great St. Petersburg Polytechnic University',
      ),
      description: L(
        'Тема дипломной работы:\n'
            'ПРОГРАММНАЯ РЕАЛИЗАЦИЯ СИСТЕМЫ ПРОГНОЗИРОВАНИЯ ГИПОГЛИКЕМИИ\n'
            'НА ОСНОВЕ ИСКУССТВЕННОГО ИНТЕЛЛЕКТА ДЛЯ МОБИЛЬНЫХ УСТРОЙСТВ',
        'Thesis:\n'
            'SOFTWARE IMPLEMENTATION OF A HYPOGLYCEMIA PREDICTION SYSTEM\n'
            'BASED ON ARTIFICIAL INTELLIGENCE FOR MOBILE DEVICES',
      ),
      emphasizeDescription: true,
    ),
    TimelineEntry(
      kind: TimelineKind.service,
      period: L('2022 — 2023', '2022 — 2023'),
      title: L('Срочная военная служба', 'Mandatory military service'),
      org: L('', ''),
    ),
    TimelineEntry(
      kind: TimelineKind.education,
      period: L('2018 — 2022', '2018 — 2022'),
      title: L(
        'Среднее профессиональное образование',
        'Secondary vocational education',
      ),
      org: L(
        'Политехнический колледж городского хозяйства, Санкт-Петербург',
        'Polytechnic College of Urban Economy, Saint Petersburg',
      ),
      description: L('', ''),
    ),
  ],

  languages: [
    LanguageSkill(name: L('Русский', 'Russian'), level: L('Родной', 'Native')),
    LanguageSkill(
      name: L('Английский', 'English'),
      level: L('B2', 'B2'),
    ),
  ],

  contacts: [
    ContactLink(
      kind: ContactKind.email,
      label: L('Почта', 'Email'),
      value: 'morozov.nikita.job@gmail.com',
      url: 'mailto:morozov.nikita.job@gmail.com',
      icon: Icons.alternate_email_rounded,
    ),
    ContactLink(
      kind: ContactKind.telegram,
      label: L('Телеграм', 'Telegram'),
      value: '@morozov_nikita_job',
      url: 'https://t.me/morozov_nikita_job',
      svgAsset: 'assets/icons/telegram.svg',
    ),
    ContactLink(
      kind: ContactKind.github,
      label: L('GitHub', 'GitHub'),
      value: 'github.com/ymnavfka',
      url: 'https://github.com/ymnavfka',
      svgAsset: 'assets/icons/github.svg',
    ),
  ],
);
