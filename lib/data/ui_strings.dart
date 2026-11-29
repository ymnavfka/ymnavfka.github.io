import '../core/localization.dart';

/// Подписи интерфейса: навигация, кнопки, заголовки секций.
/// Личные данные лежат отдельно — в `resume.dart`.
abstract final class S {
  // Навигация
  static const navAbout = L('Обо мне', 'About');
  static const navSkills = L('Навыки', 'Skills');
  static const navProjects = L('Проекты', 'Projects');
  static const navExperience = L('Образование', 'Education');
  static const navContacts = L('Контакты', 'Contacts');
  static const menu = L('Меню', 'Menu');
  static const close = L('Закрыть', 'Close');

  // Кнопки
  static const downloadPdf = L('Резюме в PDF', 'CV in PDF');
  static const downloadPdfLong = L(
    'Скачать резюме в PDF',
    'Download CV as PDF',
  );
  static const pdfPreparing = L('Готовлю PDF…', 'Preparing PDF…');
  static const pdfReady = L(
    'PDF готов — проверь загрузки',
    'PDF is ready — check your downloads',
  );
  static const pdfFailed = L(
    'Не получилось собрать PDF',
    'Could not build the PDF',
  );
  static const viewProjects = L('Посмотреть проекты', 'View projects');
  static const copy = L('Скопировать', 'Copy');
  static const copied = L('Скопировано', 'Copied');
  static const switchTheme = L('Сменить тему', 'Switch theme');
  static const switchLanguage = L(
    'Switch to English',
    'Переключить на русский',
  );

  // Секции
  static const aboutKicker = L('01 — Обо мне', '01 — About');
  static const aboutTitle = L(
    'Кто я и чем занимаюсь',
    'Who I am and what I do',
  );

  static const skillsKicker = L('02 — Навыки', '02 — Skills');
  static const skillsTitle = L(
    'Технологии, с которыми работаю',
    'Technologies I work with',
  );
  static const skillsSubtitle = L(
    'Основной стек — Flutter и Dart. Остальное подтягиваю по мере задач.',
    'Flutter and Dart are my main stack. The rest I pick up as tasks require.',
  );

  static const projectsKicker = L('03 — Проекты', '03 — Projects');
  static const projectsTitle = L('Что я сделал', 'What I have built');
  static const projectsSubtitle = L(
    'Проекты, доведённые до работающего продукта, а не до папки с черновиками.',
    'Projects taken all the way to a working product, not to a folder of drafts.',
  );
  static const keyFeatures = L('Что умеет', 'Key features');
  static const techStack = L('Стек', 'Tech stack');
  static const screenshotsSoon = L(
    'Скриншоты появятся здесь',
    'Screenshots coming here',
  );

  static const experienceKicker = L(
    '04 — Образование и служба',
    '04 — Education & Military Service',
  );
  static const experienceTitle = L(
    'Образование и служба',
    'Education & Military Service',
  );
  static const languagesTitle = L('Языки', 'Languages');

  static const contactsKicker = L('05 — Контакты', '05 — Contacts');
  static const contactsTitle = L('Давайте поговорим', 'Let us talk');
  static const contactsSubtitle = L(
    'Открыт ко всем предложениям, стажировкам и интересным задачам. '
        'Отвечаю быстро — удобнее всего в телеграме.',
    'Open to any roles, internships and interesting problems. '
        'I reply quickly — Telegram works best.',
  );

  // Подвал
  static const builtWith = L(
    'Сайт написан на Flutter Web',
    'This site is built with Flutter Web',
  );
  static const scrollHint = L('Листай вниз', 'Scroll down');

  // Заголовки в PDF
  static const pdfProfile = L('О себе', 'Profile');
  static const pdfSkills = L('Навыки', 'Skills');
  static const pdfExperience = L(
    'Образование и служба',
    'Education & Military Service',
  );
  static const pdfProjects = L('Проекты', 'Projects');
  static const pdfLanguages = L('Языки', 'Languages');
  static const pdfContacts = L('Контакты', 'Contacts');
  static const pdfFileName = L('Резюме', 'CV');
}
