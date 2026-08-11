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
  name: L('Никита Морозов', 'Nikita Morozov'),
  role: L('Flutter-разработчик', 'Flutter Developer'),
  tagline: L(
    'Делаю кроссплатформенные мобильные приложения: от архитектуры и базы '
        'данных до публикации в сторе. Люблю аккуратный код, понятные '
        'интерфейсы и задачи, которые доводятся до релиза.',
    'I build cross-platform mobile apps — from architecture and local '
        'database to store release. I care about clean code, clear interfaces '
        'and shipping things all the way to production.',
  ),
  location: L('Санкт-Петербург, Россия', 'Saint Petersburg, Russia'),
  availability: L(
    'Открыт к предложениям и стажировкам',
    'Open to junior roles and internships',
  ),
  avatarAsset: 'assets/images/avatar.jpg',
  // TODO: замени на свой домен, если появится собственный.
  siteUrl: 'https://ymnavfka.github.io',

  about: [
    L(
      'Привет! Я начинающий разработчик из Санкт-Петербурга. Учусь в '
          'Политехническом колледже городского хозяйства по специальности '
          '«Программист-техник» и параллельно разрабатываю собственные '
          'приложения на Flutter.',
      'Hi! I am an entry-level developer from Saint Petersburg. I study at '
          'the Polytechnic College of Urban Economy (software engineering) '
          'and build my own Flutter apps alongside.',
    ),
    L(
      'Мой основной проект — Mango Balance: приложение для учёта личных '
          'финансов, которое я спроектировал, написал и довёл до публикации '
          'сам. Там больше 100 файлов исходников, слоистая архитектура, '
          'локальная база на SQLite, графики, бюджеты и экспорт данных.',
      'My main project is Mango Balance — a personal finance app that I '
          'designed, built and shipped end to end: 100+ source files, a '
          'layered architecture, a local SQLite database, charts, budgets '
          'and data export.',
    ),
    L(
      'Мне важно, чтобы код было легко читать через полгода: разделяю слои, '
          'держу бизнес-логику отдельно от UI, пишу понятные коммиты. Ищу '
          'команду, где смогу быстро расти и брать на себя реальные задачи.',
      'I want code that still makes sense half a year later: separated '
          'layers, business logic kept out of the UI, readable commits. '
          'Looking for a team where I can grow fast and own real tasks.',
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
      // TODO: поставь свой год выпуска.
      value: L('ПКГХ, «Программист-техник», 2026', 'Polytechnic College, 2026'),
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
        'Flutter',
        'Dart',
        'Material 3',
        'Адаптивная вёрстка',
        'Анимации',
        'Локальные уведомления',
      ],
    ),
    SkillGroup(
      icon: Icons.architecture_rounded,
      title: L('Архитектура и состояние', 'Architecture & state'),
      skills: [
        'Clean Architecture',
        'BLoC / Cubit',
        'GetIt (DI)',
        'SOLID',
        'Repository pattern',
        'Реактивные стримы',
      ],
    ),
    SkillGroup(
      icon: Icons.storage_rounded,
      title: L('Данные', 'Data'),
      skills: [
        'SQLite',
        'Drift',
        'Миграции БД',
        'SharedPreferences',
        'XLSX импорт/экспорт',
        'SQL',
      ],
    ),
    SkillGroup(
      icon: Icons.terminal_rounded,
      title: L('Языки программирования', 'Languages'),
      // TODO: убери лишнее и добавь то, чем реально пользуешься.
      skills: ['Dart', 'C++', 'C#', 'Python', 'SQL'],
    ),
    SkillGroup(
      icon: Icons.handyman_outlined,
      title: L('Инструменты', 'Tools'),
      skills: [
        'Git / GitHub',
        'GitHub Actions',
        'Android Studio',
        'VS Code',
        'Figma',
        'Linux',
      ],
    ),
    SkillGroup(
      icon: Icons.insights_rounded,
      title: L('Дополнительно', 'Also'),
      skills: [
        'fl_chart',
        'Публикация в RuStore',
        'Работа с файлами',
        'Технические тексты',
      ],
    ),
  ],

  projects: [
    Project(
      name: 'Mango Balance',
      year: '2025',
      accent: Color(0xFFFFA23A),
      iconAsset: 'assets/images/mango_icon.png',
      status: ProjectStatus.moderation,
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
          'Несколько изолированных финансовых профилей с мгновенным '
              'переключением',
          'Multiple isolated finance profiles with instant switching',
        ),
        L(
          'Бюджеты на неделю, месяц и год с прогрессом по категориям',
          'Weekly, monthly and yearly budgets with per-category progress',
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
      stats: [
        ProjectStat(value: '100+', label: L('файлов кода', 'source files')),
        ProjectStat(
          value: '4',
          label: L('слоя архитектуры', 'architecture layers'),
        ),
        ProjectStat(value: '100%', label: L('офлайн', 'offline')),
      ],
      links: [
        ProjectLink(
          // TODO: как только приложение пройдёт модерацию — вставь ссылку
          // в `url` и поменяй `enabled` на true, а статус проекта выше
          // на ProjectStatus.published.
          label: L('Скачать в RuStore', 'Get it on RuStore'),
          url: '',
          icon: Icons.download_rounded,
          isPrimary: true,
          enabled: false,
          disabledHint: L(
            'Приложение сейчас на модерации в RuStore — ссылка появится '
                'сразу после публикации',
            'The app is currently in review at RuStore — the link will '
                'appear right after it goes live',
          ),
        ),
        ProjectLink(
          label: L('Исходный код', 'Source code'),
          // TODO: проверь, что репозиторий публичный и ссылка верная.
          url: 'https://github.com/ymnavfka/mango_balance',
          icon: Icons.code_rounded,
        ),
      ],
      // TODO: положи скриншоты в assets/images и перечисли их здесь,
      // например: ['assets/images/mango_1.png', 'assets/images/mango_2.png'].
      // Пока список пустой, на сайте показываются рамки-заглушки.
      screenshots: [],
    ),
  ],

  timeline: [
    TimelineEntry(
      kind: TimelineKind.project,
      period: L('2025 — настоящее время', '2025 — present'),
      title: L(
        'Mango Balance — собственный проект',
        'Mango Balance — own product',
      ),
      org: L('Личный проект', 'Personal project'),
      isCurrent: true,
      description: L(
        'Спроектировал и написал приложение в одиночку: от идеи и схемы '
            'базы данных до сборки релиза и подачи в стор.',
        'Designed and built the app solo: from the idea and database schema '
            'to the release build and store submission.',
      ),
      bullets: [
        L(
          'Спроектировал схему БД и настроил версионные миграции',
          'Designed the database schema and set up versioned migrations',
        ),
        L(
          'Разделил код на слои data / domain / presentation',
          'Split the code into data / domain / presentation layers',
        ),
        L(
          'Написал техническую документацию по проекту на 20+ разделов',
          'Wrote 20+ sections of technical documentation for the project',
        ),
      ],
    ),
    TimelineEntry(
      kind: TimelineKind.education,
      // TODO: поставь свои годы обучения.
      period: L('2022 — 2026', '2022 — 2026'),
      title: L('Программист-техник', 'Software engineering'),
      org: L(
        'Политехнический колледж городского хозяйства, Санкт-Петербург',
        'Polytechnic College of Urban Economy, Saint Petersburg',
      ),
      description: L(
        'Основы алгоритмов и структур данных, ООП, базы данных, '
            'программирование на C++ и C#.',
        'Algorithms and data structures, OOP, databases, C++ and C# '
            'programming.',
      ),
    ),
    // TODO: если была производственная практика или подработка — опиши здесь.
    TimelineEntry(
      kind: TimelineKind.work,
      period: L('2025', '2025'),
      title: L('Производственная практика', 'Internship'),
      org: L('Название организации', 'Company name'),
      description: L(
        'Коротко опиши, чем занимался: какие задачи решал, каким стеком '
            'пользовался и что получилось в результате.',
        'Briefly describe what you worked on: the tasks, the stack you used '
            'and the outcome.',
      ),
    ),
  ],

  languages: [
    LanguageSkill(
      name: L('Русский', 'Russian'),
      level: L('Родной', 'Native'),
      value: 1,
    ),
    LanguageSkill(
      // TODO: поправь уровень английского.
      name: L('Английский', 'English'),
      level: L('B1 — читаю документацию', 'B1 — reading documentation'),
      value: 0.55,
    ),
  ],

  contacts: [
    ContactLink(
      kind: ContactKind.email,
      label: L('Почта', 'Email'),
      // TODO: обязательно замени на свою рабочую почту.
      value: 'nikita.morozov@example.com',
      url: 'mailto:nikita.morozov@example.com',
      icon: Icons.alternate_email_rounded,
    ),
    ContactLink(
      kind: ContactKind.telegram,
      label: L('Телеграм', 'Telegram'),
      value: '@ymnavfka',
      url: 'https://t.me/ymnavfka',
      svgAsset: 'assets/icons/telegram.svg',
    ),
    ContactLink(
      kind: ContactKind.github,
      label: L('GitHub', 'GitHub'),
      value: 'github.com/ymnavfka',
      url: 'https://github.com/ymnavfka',
      svgAsset: 'assets/icons/github.svg',
    ),
    ContactLink(
      kind: ContactKind.vk,
      label: L('ВКонтакте', 'VK'),
      value: 'vk.com/nikitosic',
      url: 'https://vk.com/nikitosic',
      svgAsset: 'assets/icons/vk.svg',
      showInResume: false,
    ),
  ],
);
