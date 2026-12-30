# Журнал изменений

Все заметные изменения ядра Simflex CMS (`simflex/core`). Формат — [Keep a Changelog](https://keepachangelog.com/ru/1.1.0/),
версии — [SemVer](https://semver.org/lang/ru/). Журнал ведётся с версии 4.0; изменения шаблона сайта — в `CHANGELOG.md`
репозитория `simflex-template`.

## [4.0.0] — не выпущена

- Форма входа админки повторяет макет login-card: подписи полей и ошибки под пустыми полями, уведомления
  с остатком попыток, последней попыткой и временем конца блокировки, при блокировке поля и «Войти» недоступны.
  Отправка с устаревшим CSRF-токеном возвращает форму с пояснением вместо JSON-ответа 403.
  Внешнее окно восстановления growtask.ru убрано (отдавало пустой ответ и перекрывало страницу):
  «Не помню пароль» открывает карточку с пояснением, к кому обратиться.
- **Несовместимо.** `Admin\Auth`: состояние формы передаётся через `Auth::takeFormState()`, а не `Alert`;
  изменены тексты `REMAINING_MESSAGE` и `LOCKED_MESSAGE`.
- Поле-таблица (`FieldTable`) в списке и карточке записи показывает первую картинку или число строк, а не JSON.

- Форма админки не теряет введённое, если запись не сохранилась: раньше после ошибки в полях стояли значения из базы. При чужой
  правке теперь остаются и выключенные переключатели, поля шаблона страницы, связи `FieldRelation`. Раздел, который сам
  подставляет значения в `formBeforeOutput()`, проверяет `isSaveFailed()`.
- Добавлены общие секции страниц: `PageCrumbs` (крошки), `PageHead` («Назад», заголовок, счётчик), `PageState` (пусто, ошибка),
  `PagePagination`, `RequestForm` (заявка с картинкой), `SeoText` и `MailingForm` (рассылка, на тестовых данных).
- У `BaseFormCallback` и `BaseFormMailing` появился параметр `resultModal`: успех и ошибка — в отдельном окне.
- **Крошки идут от раздела к странице:** `Breadcrumbs::add()` добавляет пункт в конец пути, раньше порядок был обратным. Если сайт
  добавляет крошки сам, проверьте порядок вызовов. Новые методы: `getTrail()` — путь массивом, `getParentLink()` — адрес раздела.
- Общий скрипт запросов `window.SfServer`: JSON с защитой от CSRF, разбор ошибок, защита от двойного нажатия, тосты,
  счётчики `[data-sf-count]`, обновление частей страницы `[data-sf-refresh]` вместе с их стилями и скриптами, формы `[data-sf-submit]`.
- Скрипты расширений для страниц сайта: `ExtensionConfig::$siteScripts`. Флаг `LayoutManager::$useSiteScripts` выключает их.
- **Ответ 404 без перенаправления.** Несуществующий адрес отвечает кодом 404 и страницей ошибки по тому же адресу (раньше —
  302 на `/404`). Компоненты вызывают `Response::notFound()`. Страница `/404` из редактора страниц по-прежнему заменяет
  `base/404.tpl`, теперь тоже с кодом 404. Старые перенаправления на `/404` в коде сайта работают, но замените их.
- Сайт меняет компонент или секцию пакета по одному файлу: `layout.tpl`, `style.scss`, `style.css` или `script.js` в `Layout/`
  сайта с тем же путём заменяет файл пакета, в том числе внутри других компонентов. **Проверьте сайт:** файлы в папке
  компонента без `Layout.php` раньше не действовали, теперь действуют.
- Команда `./sf site/override <пакет> <файл>` копирует файл пакета в сайт, `--check` показывает копии с изменившимся исходником.
- Собранный CSS рабочего сайта обновляется, когда меняется файл стилей компонента (обновили пакет или поправили сайт).
- Тестовые данные для вёрстки без серверной логики: `LayoutBlock::TEST_DATA` и `data.php` у секции,
  `ContentTemplate::$isTestData` у страницы. Видны только в режиме разработки: на рабочем сайте секции нет, страница
  отвечает 404 и не попадает в меню, крошки и списки. В форме страницы у блока надпись «Тестовые данные».
- Секции объявляют поля страницы сами: базовый класс `Layout\LayoutBlock`, `getFieldBlock()` — блок формы,
  `getFieldValues()` — значения для draw-метода, `drawBlock()` — вывод секции. Первым в блоке стоит переключатель
  «Показывать на странице»; у секций с `REQUIRED` его нет. В схеме полей появился ключ `columns` (колонки таблицы).
- Шаблоны страниц объявляют и расширения: `ExtensionConfig::getContentTemplates()`, блоки в чужие шаблоны —
  `getContentTemplateBlocks()`. Шаблон сайта с тем же ключом главнее. `ContentTemplate::$file` необязателен.
- Добавлены `ContentTemplateBlock::meta()` (готовый блок «Мета») и `Content::setPageSeo()`.
- Редактор страниц не удаляет из `content.params` значения полей, которых нет в форме: раньше после смены шаблона или
  отключения расширения они терялись при первом сохранении.
- Крупный текст на сайте стал шире, как в Figma: `font-optical-sizing: none`, браузер больше не сужает Inter по оси `opsz`.
  В админке всё по-прежнему.
- Добавлены секции страниц: папка `Layout/Blocks/<Имя>` ядра, пакета (`src/Layout/Blocks`) и сайта. Стили и скрипты
  подключаются как у компонентов, секции с `demo.tpl` видны в разделе «Секции» витрины `/ui`. Папку пакета отдаёт
  `ExtensionConfig::getLayoutBlocksRoot()`.
- Добавлена секция `Blocks\Benefits` («Преимущества»).
- Каркас страницы перенесён в ядро: переменная `--page-gutter`, классы `page-section` и `page-section__title`
  (`assetsGlobal/styles/utils/_page.scss`).
- Добавлены письма по макету Figma: раздел витрины «Письма» (`Layout/Components/Email`) — общие части `EmailParts` (14) и письма
  `EmailFeedbackMain`, `EmailMarketingMain`, `EmailRequestsMain`. Цвета, картинки и адреса писем — `Mail\EmailStyle`,
  тексты — `Mail\EmailText`. Письма помещаются на экран телефона.
- Текстовая версия письма (`Mail::toText()`) больше не содержит стилей и заголовка документа, у ссылок остаётся адрес.
- Исправлен шеврон `UI\Accordion`: значка `chevron-down` в спрайте нет, теперь `chevron-m-down`.
- Добавлены компоненты `Info`: `InfoNav` (меню информационных страниц), `InfoFaq` (вопросы и ответы группами),
  `InfoLegalCard` (карточка документа), `InfoStatus` (пустой список и ошибка), `InfoMeta` (шапка документа),
  `InfoUpdate` (новая версия документа) и `InfoRequisites` (реквизиты), в витрине появился раздел «Информация».
- Добавлены `UI\Navigation\NavigationContents` (оглавление с подсветкой раздела) и `NavigationProgress` (прогресс
  чтения). Раньше это были `BlogNavigation` и `BlogProgress` расширения «Блог».
- У `UI\Button\ButtonFeedback` появился параметр `icon` (своя иконка вместо пальца), у `Parts\States` — параметры
  `icon` и `markerStyle` (свой значок состояния).
- У `UI\Tag` появился параметр `link`: тег без крестика выводится ссылкой `<a>`.
- **Несовместимо.** Баннеры перенесены в раздел `Promo` по макету Figma. `Common\HeaderBanner\Layout::drawHeaderBanner()`
  стал `Promo\Header\HeaderStatic\Layout::drawHeaderStatic()`, у строки появились тема `HeaderStaticTheme`, параметр
  `remember` и классы `header-static*`. `Common\Banner\Layout::drawBanner()` и `BannerTheme` стали
  `Promo\Page\PageMain\Layout::drawPageMain()` и `PageMainTheme` (классы `page-main*`, атрибуты `data-page-main*`);
  у слайда добавились кнопка слева (`leftText`, `leftLink`), стрелки видны на всех ширинах, на tablet и mobile нет кнопок по
  центру и слева. Исправьте `use`, вызовы и свои стили.
- Добавлены компоненты `Promo\Header` (`HeaderTicker`, `HeaderTimer`, `HeaderLink`, `HeaderModal`) и `Promo\Page\PageCategory`,
  в витрине появился раздел «Промо».
- Добавлены компоненты `Promo\Fixed`: `FixedEvent` (карточка события), `FixedCta` (строка действия) и `FixedPanel` (закреплённая
  панель со счётчиком, фильтрами и лентой событий; закрытие и прочтение запоминаются в `localStorage`).
- Добавлены компоненты `Promo\Offers`: `OfferCoupon` (карточка промокода с копированием), `OfferViewing` («Сейчас смотрят N человек»),
  `OfferFloat` (плавающие кнопки чата, звонка и «наверх»), `OfferPush` (запрос разрешения на push) и `OfferApp` (баннер приложения,
  полоса и карточка с QR), а также модули окон `OfferSubscribe` (подписка), `OfferSurvey` (опрос после заказа), `OfferExit`
  (окно для уходящего посетителя, автопоказ один раз за визит) и карточка `OfferReferral` (реферальная ссылка).
- Добавлен компонент `Promo\Events\EventFeed`: секция событий с состоянием ошибки (`Parts\States` и кнопка «Повторить»).
- Форма записи раздела-таблицы не затирает молча чужую правку. Форма передаёт версию записи (`sf_version`,
  `Table::getVersion()` — по колонкам, которые сохраняет форма). Если запись сохранили, пока форма была открыта,
  `Table::save()` не сохраняет: форма показывается снова с отправленными значениями и плашкой «Запись уже изменили» —
  «Сохранить поверх» (`sf_overwrite`) или «Открыть их версию» в новой вкладке. Свой `save()` раздела и формы без
  `sf_version` работают как раньше.
- Зависимость `phpmailer/phpmailer` поднята до `^7.4`. Версии 6.x содержат уязвимости, исправленные в 7.4.0
  (например, подстановка заголовков через `Priority`), и Composer не устанавливает их по умолчанию. Транспорт
  `PhpMailer` использует API, которое в 7.x не изменилось. Сайту, который сам требует PHPMailer 6, поднимите
  требование до `^7.4`.
- Исправлено: крестик уведомления админки снова скрывает его на сервере (`FeedbackNotice/script.js`): после переноса
  в `UI/Feedback/FeedbackNotice` скрипт только убирал уведомление со страницы, без `POST <админка>/notice-dismiss`,
  и после перехода оно появлялось снова.
- **Несовместимо.** Админка проверяет CSRF-токен каждого POST до запуска раздела. Передавайте
  `Csrf::FIELD` со значением `Csrf::token()` в формах и `X-CSRF-Token` в запросах. `sfAdmin.request()`
  подставляет заголовок автоматически. Сохранение, копирование, удаление, смена статуса и порядка,
  загрузка файлов и действия виртуальных таблиц принимают POST. GET этих действий отвечает 405.
- `Csrf::requireFormToken()` отвечает на отказ при отправке формы через `Response` с прежним статусом 403 и текстом.
- **Несовместимо.** `Table::content()` принимает только действия из `actionHandlers`. Зарегистрируйте
  собственные действия таблиц и передавайте их имена с точным регистром. Без права на операцию сервер
  отвечает 403 и не меняет запись.
- Пароли проверяются через `password_verify()`. Устаревшие хеши, включая MD5 и SHA-512 Crypt (`$6$`), заменяются
  при успешном входе. В рабочей админке
  уведомление о стандартных паролях учитывает активные учётные записи с доступом в админку.
  Вход и выход возвращают только на адреса от корня сайта.
- Сессия, cookie «Запомнить меня» и Basic Auth действуют только для активной учётной записи с активной ролью.
  После деактивации следующий запрос обрабатывается как запрос гостя, cookie не продлевается.
- **Несовместимо.** `user_auth.token` хранит SHA-256 токена «Запомнить меня». Перед запуском обновлённого
  приложения выполните миграцию из шаблона (`60_revoke_remember_tokens.php`, с номером из очереди сайта).
  Она отзывает прежние токены сайта и админки. После окончания активной сессии понадобится войти заново.
- Вход по логину и паролю — общий сервис `Auth\Login` (`attempt($login, $password, $isRemember, $privilege)`
  возвращает `Auth\LoginResult`: статус `LoginStatus::Success`, `Wrong` с остатком попыток или `Locked` со временем
  конца блокировки). Ничего не выводит и не перенаправляет; `Admin\Auth::login()` — обёртка над ним с прежними
  сообщениями и переходом, в сообщении — остаток попыток и время, до которого вход закрыт. Логин сравнивается
  без пробелов по краям и без учёта регистра; проверка символов логина регуляркой убрана (логин уходит в запрос
  параметром).
- Защита входа от перебора — `Auth\LoginThrottle`, журнал `login_attempt` (модель `Auth\Models\LoginAttempt`).
  После `loginMaxFailures` неудач подряд по логину или `loginIpMaxFailures` неудач с одного IP вход закрыт на
  `loginLockMinutes` минут; за `loginWarnRemaining` попыток до блокировки форма предупреждает. Попытки во время
  блокировки — одна строка на блокировку (`repeats`), неудача по логину неактивной учётной записи — `inactive = 1`.
  Журнал чистится при записи: старше `loginAttemptKeepDays` дней и сверх `loginAttemptMaxRows` записей. Пределы —
  свойства `ConfigBase`, по умолчанию 5, 20, 15, 2, 60 и 50000. Нужна миграция `login_attempt` из шаблона
  (`63_login_attempt.php`, с номером из очереди сайта). Журнал админки (`log`, `login_attempt` и `login_success`)
  пишется по-прежнему — для раздела «Журнал»; блокировки считаются только по `login_attempt`.
- Вход, вход по cookie «Запомнить меня» и выход начинают сессию с новым идентификатором
  (`Session::regenerateId()`): идентификатор, известный до входа, не даёт доступа (фиксация сессии).
- Выход удаляет запись `user_auth` текущей cookie, новый вход в том же браузере — прежний токен: украденная копия
  cookie перестаёт действовать сразу. Вход по cookie продлевает и cookie, и запись `user_auth`
  (`Login::REMEMBER_INTERVAL`, неделя), и переносит пользователя в сессию. `UserAuth::deleteByToken()`;
  `UserAuth::prolong()` больше не падает на выражениях `NOW()` (обновляет через `bulkUpdate()`).
- Cookie «Запомнить меня» (`CookieTokenBag`) — `HttpOnly`, `SameSite=Lax`, на HTTPS — `Secure`. У `CookieItem` —
  `setFlags($isSecure, $isHttpOnly, $sameSite)` и `getOptions()`; остальные cookie по умолчанию без флагов, как раньше.
- **Несовместимо.** `Request::getIp()` берёт адрес из `X-Forwarded-For` только от доверенного прокси: `REMOTE_ADDR`
  входит в новый `ConfigBase::$trustedProxies` (IP и подсети CIDR; по умолчанию `127.0.0.0/8`, `::1`, `10.0.0.0/8`,
  `172.16.0.0/12`, `192.168.0.0/16`, `fc00::/7`). Тогда — последний адрес списка (его дописал прокси), иначе
  `REMOTE_ADDR`; раньше возвращался весь заголовок как есть. Сайтам за прокси с публичным адресом — добавить его
  в `trustedProxies`. Журнал админки (`Log::a()`) тоже пишет `getIp()`. `Helpers\Ip::isInRanges()` — проверка
  адреса по подсетям IPv4 и IPv6.
- `Request::isHttps()` за прокси, который снимает HTTPS: кроме признака веб-сервера (`HTTPS` — не пусто, не `0`
  и не `off`), запрос считается HTTPS, если последнее значение `X-Forwarded-Proto` (без учёта регистра и пробелов)
  равно `https` и `REMOTE_ADDR` входит в `ConfigBase::$trustedProxies`. От остальных адресов заголовок
  игнорируется, пустой `trustedProxies` отключает его; `X-Forwarded-Ssl`, `X-Forwarded-Port`, `Front-End-Https`
  и `Forwarded` не читаются. Заголовок только добавляет HTTPS и не отменяет признак веб-сервера. Считается при
  каждом вызове (защищённое свойство `Request::$isHttps` удалено); `getFullUrl()` и `url()` дают `https://`
  и за прокси. Новые `Request::isFromTrustedProxy()` (его же использует `getIp()`) и
  `Request::FORWARDED_PROTO_HEADER`.
- Cookie сессии (`PHPSESSID`) — `HttpOnly`, `SameSite=Lax`, на HTTPS (в том числе за доверенным прокси) — `Secure`:
  `Session` задаёт их перед `session_start()` (`Session::getCookieParams()`, `Session::COOKIE_SAME_SITE`); срок,
  путь и домен — из настроек PHP. После отправки заголовков (консоль, тесты) параметры не меняются.
- Адрес возврата после входа и выхода — `Login::getSafeRedirect($target, $forbiddenPaths, $default)` (публичный,
  для сайтов): только путь от корня, не длиннее 2048 символов, без адресов другого сайта и в закодированном виде
  (`/%2F%2Fhost`, `%5C`), без управляющих символов; `$forbiddenPaths` — пути сайта, на которые не возвращать
  (например, страница входа). Закрытый `Admin\Auth::getSafeRedirect()` удалён.
- `Where::bind()`: значения именованных параметров условия-строки (`new Where('time_create < :before')`) — для
  `bulkDelete()`, `bulkUpdate()`, `DB::delete()` и вложенных условий `AQ`.
- `Where` и `AQ` нумеруют параметры автоматически. Повторная колонка сохраняет оба значения условий.
  Сгенерированные имена различаются между WHERE, HAVING, JOIN и ветвями UNION.

- Ядро требует файловый менеджер `simflex/file-manager: ^1.0` (используется в `Kernel::executeFileManager()`
  и окне админки `Admin/theme/tpl/body.tpl`). Сайтам: в `composer.json` вместо `"simflex/file-manager":
  "dev-master"` — `"^1.0"` или убрать строку (ставится с ядром).
- `System\FileUsage`: где на сайте стоит ссылка на файл — поиск адреса (`/uf/images/a.png`, папки — с `/`
  в конце; и в закодированном виде) во всех текстовых колонках таблиц базы (CHAR, VARCHAR, TEXT, JSON),
  `find($url)` — таблица => число записей. Файловый менеджер показывает это перед удалением и переименованием.
  Таблицы журналов и служебные не просматриваются: `ConfigBase::$fileUsageIgnoreTables` (по умолчанию `log`,
  `cron_log`, `migration`, `user_auth`) — сайт дополняет своими журналами, кэшами и очередями.
- Файловый менеджер — отдельный пакет без зависимостей от ядра: `Kernel::executeFileManager()` передаёт ему запрос
  массивами (`Simflex\FileManager\Request`), системные папки из нового `ConfigBase::$fileManagerProtectedDirs`
  (`/images`, `/files`, `/video`, `/audio` — их нельзя удалить, переименовать и переместить) и журнал ошибок
  (`Log::error`); окно (`Admin/theme/tpl/body.tpl`) получает тот же список. Нужна версия `simflex/file-manager`
  с `Manager::setProtectedDirs()`.
- `Http\Assets::publish()` в рабочем режиме называет копию каталога по его содержимому (пути, mtime и размеры
  публикуемых файлов), а не по mtime самого каталога. Раньше после обновления пакета (деплой, `composer update`)
  mtime каталога `assets` оставался прежним и сайт отдавал старую копию: на песке — скрипт файлового менеджера
  от 7 ноября без его новых стилей. Прежние копии остаются в `public/cache/assets` (кэш, можно удалить).
- `DB\Schema::getTextColumns()` (статический): текстовые колонки всех таблиц базы — таблица => колонки, без
  загрузки схемы таблиц. По нему `FileUsage` ищет ссылки; запрос подсчёта — через `AQ`.
- Админка подключает скрипт файлового менеджера с версией по времени изменения (`file-manager.js?v=…`):
  обновлённый пакет не берётся из кэша браузера. Окна и стили менеджера — свои (пакет `simflex/file-manager`),
  компоненты админки он больше не использует.
- Изменяющие действия файлового менеджера `/admin/fm` принимают POST со страницы этого сайта.
  Токен проверяет ядро вместе с остальными POST-запросами админки.
- `Common/Modal`: окно, открытое последним, всегда выше остальных (z-index по глубине стопки:
  1000, 1001, …), независимо от порядка окон в разметке. Раньше окно, стоящее в разметке раньше, оказывалось
  под открытым (подтверждение `sfAdmin.confirm()` под файловым менеджером). Esc, который содержимое окна
  уже обработало (`preventDefault`: закрыт список Dropdown и т. п.), окно не закрывает; обработчик Esc и Tab —
  на `window`, после обработчиков страницы. Свой Esc внутри окна отменяйте `preventDefault()`.
- Визуальный редактор полей админки — блочный редактор texted (пакет `simflex/texted` `^1.2`, новая
  зависимость ядра) вместо TinyMCE. Поля `FieldText` с `editorFull` / `editorMini` открываются редактором с набором блоков
  `full` / `mini` (поле `readonly` — набор `readonly`, только просмотр); результат — HTML в обёртке
  `<div class="ted-content">`. Изображения, видео, аудио и файлы выбираются в файловом менеджере админки
  («Из библиотеки», `window.fileManager`), тема редактора следует за темой админки, черновик хранится в браузере
  по таблице, записи и полю. «Сохранить» и Ctrl+S редактора сохраняют форму как «Применить».
  Редактор колонки `editor` поля-таблицы и редактор в параметрах модуля — тоже texted.
  Старые тексты TinyMCE открываются в редакторе блоками.
  **Несовместимо:**
  - HTML полей с редактором при сохранении очищается на сервере по набору поля (`FieldText::getPOST()`,
    `Editor::clean()`, белый список texted): удаляются скрипты, обработчики событий, `style`, теги и атрибуты
    вне белого списка, блоки вне набора `mini` становятся текстом. Текст, который сайт хранил с такой разметкой,
    после первого сохранения в админке её потеряет.
  - TinyMCE удалён из ядра (`src/Admin/Plugins/Editor/tinymce`, плагин `fm`, `window.tinymce`).
    `Editor::tinymce()` удалён: поле подключает редактор само (`Editor::addScript()` в `FieldText::loadUI()`,
    textarea с `data-sf="text-editor"`); `Editor::getConfig()` возвращает настройки сервера texted
    (`Simflex\Texted\Config`),
    настройки поля для браузера — `Editor::getInitOptions()`. Свой код, который вызывал `tinymce.init()`
    или `tinymce.get()`, переведите на `Ted.init({target})` / `Ted.get(textarea)` либо на `initTextEditor()`
    и `destroyTextEditors()` модуля `Admin/Plugins/Editor/text-editor.js`.
  - На сайте блоки texted оформляются стилями `vendor/simflex/texted/dist/ted.css`, поведение (вкладки,
    содержание, аудиоплеер) — `dist/content.js` пакета; их подключает тема сайта.
- Выбор файла в редакторе texted (`text-editor.js` → `pickFile`): файловый менеджер показывает к выбору только
  файлы вида блока (`accept` по расширениям: в «Изображение» не выбрать PDF), закрытие окна без выбора
  (крестик, Esc) редактор получает через `onCancel`. С прежним пакетом `simflex/file-manager` (без `onCancel`
  и `accept`) выбор работает как раньше.
- Загрузка файлов в редакторе texted с компьютера: в зоне загрузки изображения, галереи, видео, аудио и файла —
  «Выбрать … или перетащите сюда · Из библиотеки» (перетаскивание и вставка из буфера тоже загружают). Файлы
  записи пишутся в `public/uf/images|video|audio|files/<таблица>/<запись>/` (новая запись — `<таблица>/`),
  картинки сохраняются в WebP. Адрес — `<админка>/text-editor-upload` (`Editor::getUploadUrl()`,
  `Editor::respondToUpload()`): только пользователь админки с CSRF-токеном сессии, поле «только просмотр» не
  загружает. Запись после загрузки сама не сохраняется; файлы, убранные из текста, с сервера не удаляются (видны
  в файловом менеджере). `Editor::getInitOptions()` получила параметр `$mediaPath` (путь документа для файлов).
  Ядро передаёт texted ID вошедшего пользователя для подсчёта лимита загрузок.
- Редактор texted публикует только папку `dist/` пакета (`Editor::getDistPath()`): исходники, тесты и PHP
  пакета в `public/cache/assets` больше не копируются. Сайту для блоков texted нужны `dist/ted.css` и
  `dist/content.js` (шрифты, плитки и значки — в той же папке).

- **Несовместимое изменение:** `UI/Other/BadgeStock` перенесён в расширение «Каталог» (в Figma это
  `Catalog/badges/stock`): `Simflex\Catalog\Layout\Components\Catalog\Badge\BadgeStock`; текст стал первым
  обязательным параметром, добавлены `BadgeStockStyle::Preorder` и тема (`BadgeStockTheme`). Переход: замените
  `Core\Layout\Components\UI\Other\BadgeStock` на `Catalog\Layout\Components\Catalog\Badge\BadgeStock`.
- `Base/Nav/NavMenu::drawNavMenu()`: параметры `before` и `after` — HTML до и после списка пунктов (пункт «Каталог»
  и кнопки кабинета расширения).

- Витрина компонентов расширений: `ExtensionConfig::$layoutSections` (разделы витрины, папка `src/Layout/Components`
  пакета; пакет — `$package`, по умолчанию `simflex/<имя>`), `ExtensionConfig::getLayoutRoot()`,
  `LayoutShowcase::getSections()`; у компонента в `getComponents()` — `package` и `root`; описания Figma расширения —
  `src/Layout/figma-docs.php` пакета.

- Компоненты страницы Services (`Layout/Components/Services`, раздел витрины «Услуги»): `Card/CardMain`
  (`drawCardMain()`), `Price/PriceMain` (`drawPriceMain()`, панель Sticky на телефоне), `Tariff/TariffMain`,
  `Tariff/TariffList` (период месяц/год, слайдер на планшете и телефоне), `Tariff/TariffTable` (тариф по селектору на
  телефоне), `Step/StepMain` (на `ItemBenefit`, вид Scroll — на `SliderMain`), `Hero/HeroMain`, `Hero/HeroGallery`.
- `SliderMain::useSwiper()` — подключение swiper для своих слайдеров компонентов (TariffList, HeroGallery).

- Base/Slider (Figma `slider`): `SliderMain` (`drawSliderMain()` — секция с заголовком, «Показать все», стрелками или
  индикатором шагов и рядом карточек; листает swiper 11.1.3 из `assetsGlobal/swiper`, компонент подключает его сам),
  `SliderStepItem` (`drawSliderStepItem()` — одна полоска индикатора).
- Base/Geo (Figma `GEO`): `GeoModal` (`drawGeoModal()` — кнопка города и окно «Ваш город»: на десктопе под кнопкой, на
  телефоне ModalMain; поиск, выбор в `localStorage`, событие `sf-geo-change`), `GeoMain` (`drawGeoMain()` — содержимое,
  состояния `GeoMainState` по Figma), `GeoList` (`drawGeoList()`). Логика и вёрстка — из grotesk-ui-kit.
- Base/Player (Figma `Player`): `PlayerAudio` (`drawPlayerAudio()` — аудиоплеер с волной-перемоткой, клавиатурой и
  временем), `PlayerWave` (`drawPlayerWave()` — волна, стили `primary`, `accent`). Из grotesk-ui-kit.
- `ItemBenefit`: параметр `line` (линия рядом со знаком, Figma `line`), бейдж со значком часов, стили из
  grotesk-ui-kit; `drawItemBenefitList()` берёт `line` из элемента.
- **Несовместимое изменение:** `Common/Benefit` перенесён в `Base/Item/ItemBenefit`: `BenefitAlign`, `BenefitLayout`,
  `BenefitSize`, `BenefitTheme`, `BenefitType` → `ItemBenefitAlign`, `ItemBenefitLayout`, `ItemBenefitSize`,
  `ItemBenefitTheme`, `ItemBenefitType`; `drawBenefit()` → `drawItemBenefit()`, `drawBenefitList()` →
  `drawItemBenefitList()`. Переход: замените `Components\Common\Benefit` на `Components\Base\Item\ItemBenefit` и имена.
- **Несовместимое изменение:** `UI/Other/StepIndicator` перенесён в `Base/Slider/SliderStep` (в Figma это `slider/step`):
  `StepIndicatorSize`, `StepIndicatorTheme` → `SliderStepSize`, `SliderStepTheme`; `drawStepIndicator()` →
  `drawSliderStep()`. Переход: замените `Components\UI\Other\StepIndicator` на `Components\Base\Slider\SliderStep` и
  имена; CSS-классы `step-indicator*` не менялись.

- Движение и эффекты дизайн-системы: токены `--motion-fast/base/slow`, `--ease-out/in-out/in/spring`
  (`assetsGlobal/styles/abstract/_motion.scss`, при `prefers-reduced-motion` длительности 1 мс), эффекты Figma
  `--shadow-neon-*`, `--shadow-star-l`, `--blur-glass(-s)`, `--blur-star-l`, цвета Figma `--color-main-bg-glass*`,
  `--color-overlay`, `--color-gradient2-sliver`, `--color-promo-site1..3-*`, `--color-social-{google,figma,ru}-brand-*`,
  `--backdrop-theme-split`. Миксин `transition()` по умолчанию на токенах (`--motion-fast`, `--ease-in-out`; было
  0.2s и своя кривая), новый миксин `focus-ring()`.
- UI-компоненты слиты с grotesk-ui-kit (стили, скрипты, разметка; наши правки Figma сохранены): типографика ui/*,
  цвета text-icon, переходы на токенах, `prefers-reduced-motion`, кольцо фокуса только с клавиатуры (у полей ввода -
  `html.sf-kbd`), ошибки полей и чекбокса по Figma. Новое: `Accordion::drawAccordion()` - параметры `id`, `open`,
  `multipleOpen` (связи aria, `inert` у закрытого, высота раскрытия анимируется); маркер main и success рисует
  галочку линией; лоадер `drawLoaderMain()` - кольцо маской (`loader__ring`) вместо svg; `Badge` - точка `badge__dot`,
  счётчик «0» выводится; `BadgeStock` - текст `badge-stock__text`; диапазон календаря - класс `calendar__day_range`.
- Общий скрипт `assetsGlobal/script.js` (`window.SfUi`): клавиатурный режим `html.sf-kbd`, увеличение кнопок при
  наведении и уменьшение при нажатии (`--sf-grow`, `--sf-press`), свечение нажатия у primary и accent,
  `SfUi.buttonLoad(btn, on)` (загрузка и морф в круг), `SfUi.buttonResult(btn, 'success'|'error')`,
  `SfUi.transition(el, name, show)` (классы появления и скрытия), `SfUi.glide()` (скользящий индикатор вкладок и
  селектора), `SfUi.reduced()`, `SfUi.motionMs()`, `SfUi.nextFrame()`.
- Поведение UI на ванильном JS: группа вкладок `[data-sf-tabs]` (`TabMain/script.js`: переключение, панели по
  `aria-controls`, стрелки и Home/End при `role="tablist"`, событие `tab:change`, переезд подложки), переезд подложки
  селектора, появление панели и каскад пунктов `DropdownMain` и подсказок `InputTags`, появление и уход тегов,
  колода тостов (раскрытие при наведении и фокусе, появление и уход), переходы экранов и страниц календаря.
- `SfUi.loaderOverlay(el, on)` (`LoaderOverlay/script.js`) и `SfUi.menuBadge(button, text)`
  (`ButtonMenu/script.js`); список стран `InputPhone` появляется и уходит с переходом, тень — `--shadow-gray-m`;
  точки `LoaderDots` — волна прозрачности (как в ките). Исправлено: новый тост (`sfToast`) вставлялся перед шаблоном
  своего типа и мог оказаться в колоде позади старых; общий скрипт искал кнопки соцсетей и меню по неверным классам.
- В режиме разработки адрес опубликованного файла (`Http\Assets::publish()`) получает `?v=<время изменения>`: правки
  скриптов видны без сброса кэша браузера.
- **Несовместимое:** `UI/Switch/SwitchSort` - стили сортировки из кита (подпись t2, зазор 8 px, без наложения
  кнопок); скрипты `Accordion`, `InputMain`, `Textarea`, `DropdownTab` - IIFE без глобальных классов (`new Accordion()`,
  `initTextInputs()` и т. п. больше нет); у `ButtonMain` вместо рамки снова `border` 2 px прозрачного цвета (по киту);
  из `LoaderMain/style.scss` убраны стили точек, строки и подложки (они в `LoaderDots`, `LoaderInline`, `LoaderOverlay`).

- Компонент `Layout/Components/Parts/States` (блок States в Figma): `Parts\States\Layout::drawStates()` - состояния
  `Empty`, `Load`, `Alert`, `Success`, `Error` (маркер, заголовок, текст, кнопки; тёмная тема; на телефоне кнопки друг под
  другом). Витрина UI получила раздел «Части страниц» (`LayoutShowcase::SECTIONS['Parts']`).
- Компоненты `Layout/Components/Parts/System` (блок System в Figma, без captcha): `SystemCookie`, `SystemConsent`, `SystemAgeGate`,
  `SystemBrowserSupport`, `SystemPreloader`, `SystemMaintenance` (`drawCookie()`, `drawConsent()`, `drawAgeGate()`, `drawBrowserSupport()`,
  `drawPreloader()`, `drawMaintenance()`; светлая и тёмная тема). Логика как в grotesk-ui-kit: `script.js` у cookie
  (событие `sf:cookie-choose`), age-gate (`sf:age-gate`, фокус внутри окна), browser-support и preloader; параметр
  `inline` выводит закреплённые компоненты в потоке (витрина).
- Компоненты `Layout/Components/Parts/Brand` (блок Brand в Figma): `BrandLogoAnim`, `BrandLogo`, `BrandMadeIn`,
  `BrandMadeBy` (`drawBrandLogoAnim()`, `drawBrandLogo()`, `drawBrandMadeIn()`, `drawBrandMadeBy()`; светлая и тёмная
  тема, у каждого своя разметка и стили: классы `brand-logo`, `brand-logo-anim`, `brand-made-in`, `brand-made-by`).
  **Несовместимое:** компонент `UI/Other/Logo` (`Logo::drawLogo()`, классы `logo*`) удалён; шапка, мобильное меню,
  подвал и лого админки (`Page::drawLogo()`) используют компоненты Brand. Подписи отметок в подвале теперь по Figma:
  «Сайт сделан в студии» и «Powered by» вместо «Создано» и «На базе». Стили админки: `.logo__image` → `.brand-logo__image`.
- Исправлено: аватар `PlaceholderAvatar` приведён к Figma (placeholders/avatar): радиус `ui-xlarge` вместо круга (у `l` и `xl` скруглённый
  квадрат), фон `gray/lighter`, инициалы `gray/dark` размером 12, 15, 18, 24, 32 px, иконка `gray/medium`.
- Раздел витрины «Базовые компоненты» (`LayoutShowcase::SECTIONS['Base']`, `Layout/Components/Base`, страница Base в Figma).
  Компонент `Base/Seo` (`drawSeo()`, `SeoState`, `SeoTheme`): SEO-текст в 1–3 колонки, «Читать далее», облако запросов.
  Новые `Base/Nav/NavMenu` и `Base/Nav/NavMenuList` (`drawNavMenu()`, `drawNavMenuList()`). `NavPagination` получил тип
  `More` (кнопка «Показать ещё», параметры `caption`, `moreText`). У компонентов Nav появились `demo.tpl` и описания Figma.
- Компоненты `Base/Form` и `Base/Modal`: новый `FormMailing` (`drawFormMailing()`, подписка на рассылку на основе FormCallback);
  `FormCallback` получил параметр `emailRequired` и не требует запрос при выводе (поле `page` пустое); `ModalMain` получил
  параметр `inline` (окно в потоке страницы для витрины). У компонентов есть `demo.tpl` и описания Figma.
- **Несовместимое изменение:** `Common/Form/Callback`, `Common/Form/Result` и `Common/Modal` перенесены в
  `Base/Form/FormCallback`, `Base/Form/FormResult` и `Base/Modal/ModalMain`: `CallbackLayout`, `CallbackState`,
  `CallbackTheme` → `FormCallbackLayout`, `FormCallbackState`, `FormCallbackTheme`; `ResultStyle`, `ResultType`,
  `ResultTheme` → `FormResultStyle`, `FormResultType`, `FormResultTheme`; `ModalSize`, `ModalTheme` → `ModalMainSize`,
  `ModalMainTheme`; `drawCallback()` → `drawFormCallback()`, `drawResult()` → `drawFormResult()`, `drawModal()` →
  `drawModalMain()`. Переход: замените `Components\Common\Form\Callback`, `Components\Common\Form\Result`,
  `Components\Common\Modal` на `Components\Base\Form\FormCallback`, `Components\Base\Form\FormResult`,
  `Components\Base\Modal\ModalMain` и перечисленные имена; css-классы не менялись.
- **Несовместимое изменение:** `Common/Breadcrumbs` и `Common/Pagination` перенесены в `Base/Nav/NavBreadcrumbs` и
  `Base/Nav/NavPagination`; `BreadcrumbsTheme` → `NavBreadcrumbsTheme`, `drawBreadcrumbs()` → `drawNavBreadcrumbs()`,
  `PaginationTheme` → `NavPaginationTheme`, `PaginationType` → `NavPaginationType`, `drawPagination()` → `drawNavPagination()`.
  Переход: замените `Components\Common\Breadcrumbs` на `Components\Base\Nav\NavBreadcrumbs`, `Components\Common\Pagination`
  на `Components\Base\Nav\NavPagination` и перечисленные имена; css-классы не менялись.
- **Несовместимое изменение:** имена enum и draw-методов компонентов `Layout/Components/Parts` и `UI` приведены к имени
  директории компонента: enum — `<ИмяДиректории><Суффикс>`, метод — `draw<ИмяДиректории>[Вид]`
  (группа в имя не добавляется: `UI/Other/Separator` остался `Separator`). Файлы enum переименованы вместе с классами.
  Примеры: `ButtonSize` → `ButtonMainSize`, `drawButton()` → `drawButtonMain()`, `TextInputTheme` → `InputMainTheme`,
  `drawInput()` → `drawInputMain()`, `CookieState` → `SystemCookieState`, `drawCookie()` → `drawSystemCookie()`,
  `AvatarSize` → `PlaceholderAvatarSize`, `drawAvatar()` → `drawPlaceholderAvatar()`, `drawNoImage()` →
  `drawPlaceholderAvatarNoImage()`, `ImgMissing` → `PlaceholderImgMissing`, `drawBadge()` в `UI/Other/BadgeStock` →
  `drawBadgeStock()` (`UI/Badge` не менялся), `drawStack()` → `drawFeedbackToastStack()`, `drawControl()` →
  `drawSwitchTreeControl()`, `drawSelect()`/`drawMenu()` → `drawDropdownMainSelect()`/`drawDropdownMainMenu()`.
  Переход: в `use` и вызовах замените старые имена на новые по правилу выше (например, `use ...\ButtonMain\ButtonSize` →
  `use ...\ButtonMain\ButtonMainSize`); значения case и css-классы не менялись.
- **Несовместимое изменение:** компонент `UI/Other/Placeholder` (аватар и «нет картинки») перенесён в
  `Parts/Placeholder/PlaceholderAvatar`, namespace `Simflex\Core\Layout\Components\Parts\Placeholder\PlaceholderAvatar`;
  `PlaceholderTheme` переименован в `AvatarTheme`. Методы `drawAvatar()` и `drawNoImage()` и css-классы не менялись.
  Переход: замените `Components\UI\Other\Placeholder` на `Components\Parts\Placeholder\PlaceholderAvatar`,
  `PlaceholderTheme` на `AvatarTheme`.
- Компонент `Layout/Components/Parts/Placeholder/PlaceholderImg` (`drawPlaceholderImg()`) переписан: через него выводятся
  все картинки компонентов и страниц (Brand, Payment, Delivery, Banner, TabImage). Возвращает HTML (раньше ничего не
  возвращал), проверяет файл (путь от корня сайта проверяется в `public/`, `http(s)://` и `data:` считаются
  существующими), без файла выводит заглушку темы `images/placeholders/fallback-img.webp` или ничего
  (`missing: ImgMissing::Hide`), `srcMobile` задаёт картинку для телефона (`size` - граница в px), по умолчанию
  `loading="lazy"` и `decoding="async"`, есть `width`, `height`, `imgClass`, `placeholder`, `deferred`
  (`sfPlaceholderImg.reveal()`). Классы `placeholder-img*` вместо `img`; корень `picture` с `display: contents`,
  оформлять нужно `img` через `imgClass`. Новая функция `assetExists()` - есть ли файл статики темы.
  **Несовместимое:** у компонентов с картинками (`BrandLogo*`, `BrandMade*`, `TabImage`, `Banner`) свой `src` и
  `image`, которых нет в `public/`, заменяются заглушкой; у `Brand*` `img` теперь внутри `picture`.
- Компоненты `Layout/Components/Parts/Payment` и `Parts/Delivery` (блоки Payment и Delivery в Figma): `PaymentLogo`,
  `PaymentList`, `DeliveryLogo`, `DeliveryList` (`drawPaymentLogo()`, `drawPaymentList()`, `drawDeliveryLogo()`,
  `drawDeliveryList()`). Знак выбирается перечислением (`PaymentSystem`: Google Pay, Maestro, Mastercard, Мир, PayPal,
  QIWI, Visa, Яндекс Пэй; `DeliveryService`: 5Post, СДЭК, Ozon, Почта России, Яндекс Доставка) и вариантом
  (`PaymentStyle`/`DeliveryStyle`: `Color`, `Monochrome`, `MonochromeDark`); список выводит все знаки или выбранные.
  Знаки лежат в шаблоне: `public/assets/<тема>/images/payment` и `images/delivery`.
- Исправлено: `UI/Button/ButtonMain` приведён к Figma (Buttons/main и alt): текст кнопок `ui/m` (l, m: 16 px) и `ui/s`
  (s, xs: 14 px), вес 600, межстрочный 140%; обводка рисуется внутри (`box-shadow: inset`), ширина кнопки больше не
  растёт на 4 px; у `Monochrome` в светлой теме рамка `gray/light`; у `load` фон как у hover; у disabled текст и иконка
  `gray/medium` в обеих темах.
- Исправлено: у `MarkerStyle::Alert` иконка `notify-alert` вместо `alert` (иконки `alert` в спрайте нет, маркер был пустым).
- `LayoutFoundations::getIconGroups()` — иконки спрайта по группам страницы Icons в Figma (раздел и подгруппы,
  `slim` отдельно); страница UI «Иконки» разбита на разделы и подгруппы.
- Скругления: все скругления компонентов ядра (`Layout/Components`, тема админки) заданы переменными `--radius-*`
  из Figma (Corner radius) вместо чисел в `border-r(12px)`: 4 → `ui-xsmall`, 8 → `ui-small`, 12 → `ui-medium`,
  16 → `ui-large`, 24 → `ui-xlarge`, 32 → `blocks`. Токены считаются как остальные размеры: на сайте в vw
  (FullHD `vw`, HD `vwh`, планшет `vwt`, телефон `vwm`) миксином `radius-mode()`, в админке тем же файлом в px.
  Значения вне шкалы взяты из Figma: Accordion и Skeleton (`rect`) - `ui-large`, `Accordion__badge` и Skeleton `text` -
  `--radius-pill`; у `WelcomeScreen` 32/24/24/12 → `blocks`/`ui-xlarge`/`ui-xlarge`/`ui-medium`. Чекбокс размера m (6 px),
  меню админки (10 px) и логотип (2 px) остались числами; круги `50%` не менялись. Режимы `data-radius`
  (`none`, `s`, `m`, `l`, `full`). Добавлена `--radius-pill` (полная таблетка, одна на все режимы). На странице UI
  «Скругления» - таблица как в Figma: шесть групп × пять режимов (`LayoutFoundations::getRadiusScale()`).
- **Несовместимое изменение:** компоненты `Layout/Components/UI` сгруппированы по блокам страницы UI в Figma:
  `UI/<Блок>/<Блок><Набор>` (namespace `Simflex\Core\Layout\Components\UI\<Блок>\<Блок><Набор>`), блоки из одного
  набора — без папки блока (`UI/Badge`, `UI/Tag`, `UI/Accordion`, `UI/Textarea`, `UI/Marker`), компоненты без Figma —
  `UI/Other`. Старые пути удалены без алиасов. Переход: замените namespace в `use` и вызовах, а переопределённые
  компоненты сайта переложите по новым путям. Карта (старый → новый, от `UI/`): Buttons/Button → Button/ButtonMain;
  Buttons/ButtonFeedback → Button/ButtonFeedback; Buttons/ButtonIcon → Button/ButtonIconSmall; Buttons/ButtonMenu →
  Button/ButtonMenu; Buttons/ButtonSocial → Button/ButtonSocial; Social → Button/ButtonSocialSmall; Checkbox →
  Switch/SwitchCheckbox; ToggleSwitch → Switch/SwitchToggle; RadioOption → Switch/SwitchRadio; RadioColor →
  Switch/SwitchRadioColor; Tree → Switch/SwitchTree; SortButton → Switch/SwitchSortButton; Selector →
  Selector/SelectorMain; Tab, TabMarker, TabHeading, TabImage → Tab/TabMain, TabMarker, TabHeading, TabImage;
  Link → Link/LinkMain; Contact → Link/LinkContact; TextInput → Input/InputMain; TagsInput, LoginInput, PhoneInput,
  SearchInput, CodeInput → Input/InputTags, InputLogin, InputPhone, InputSearch, InputCode; Dropdown, DropdownTab →
  Dropdown/DropdownMain, DropdownTab; LoaderIcon → Loader/LoaderMain; LoaderDots, LoaderInline, LoaderOverlay →
  Loader/LoaderDots, LoaderInline, LoaderOverlay; Progress → Loader/LoaderProgress; Skeleton → Loader/LoaderSkeleton;
  Tooltip → Tooltip/TooltipMain; Notice, Toast → Feedback/FeedbackNotice, FeedbackToast; Range → Range/RangeMain;
  Stepper → Stepper/StepperMain; Calendar → Calendar/CalendarMain; Scrollbar → Scrollbar/ScrollbarMain; BadgeStock,
  Logo, Separator, StepIndicator, Placeholder → Other/<то же имя>. `Accordion`, `Badge`, `Marker`, `Tag`, `Textarea` не
  перемещены.
- **Несовместимое изменение:** наборы Figma, которые были режимами других компонентов, стали отдельными компонентами:
  `ButtonStyle::Success` и `Error` убраны — успех и ошибка кнопки (`Buttons/states`) задаются параметром
  `state: ButtonState::Success|Error` у `Button\ButtonMain\Layout::drawButton()` (классы `.btn-state_*`), недоступная — `disabled: true`;
  отдельного компонента `ButtonStates` нет; `Skeleton::drawCard()` → `Loader\LoaderSkeletonCard\Layout::drawSkeletonCard()`;
  `Progress::drawProgressLabel()`, `drawRing()`, `drawSteps()` → `LoaderProgressLabel::drawProgressLabel()`,
  `LoaderRing::drawRing()`, `LoaderSteps::drawSteps()` (`ProgressLabelStyle` — в `LoaderProgressLabel`);
  `Tooltip::drawInfo()` и `drawRich()` → `Tooltip\TooltipInfo\Layout::drawInfo()` и `Tooltip\TooltipRich\Layout::drawRich()`;
  `SortButton::drawSort()` и `SortDirection` → `Switch\SwitchSort\Layout::drawSort()` и `SwitchSort\SortDirection`.
- Добавлены компоненты-части и надстройки наборов Figma (отдельный `demo.tpl`, разметка и стили общие с основным
  компонентом блока): `SelectorItem`, `RangeDot`, `CalendarDay`, `CalendarItem`, `ScrollbarArrow`, `SwitchTreeItem`,
  `TabDisabled`, `StepperQuantity`, `DropdownInput`, `InputPassword`, `InputEye`, `InputEmail`, `InputDate`,
  `InputCalendar`, `InputFlag`, `InputCountry`, `InputCountryItem`.
- Витрина UI: компоненты идут в порядке страницы UI в Figma, у группы (блока) своя страница `/ui?block=<Блок>`
  со списком наборов, в таблице полноты — колонка «Блок»; `LayoutShowcase::GROUP_TITLES` задаёт названия групп.
- **Несовместимое изменение:** компоненты `Layout/Components/UI/Core/*` перенесены на уровень выше —
  `Layout/Components/UI/*` (namespace `Simflex\Core\Layout\Components\UI\<Компонент>` вместо
  `...\UI\Core\<Компонент>`). Переход: в сайтах, шаблонах и расширениях замените `Components\UI\Core\` на
  `Components\UI\` в `use` и вызовах, а переопределённые компоненты сайта `Layout/Components/UI/Core/<Компонент>`
  переложите в `Layout/Components/UI/<Компонент>`.
- **Несовместимое изменение:** папка `Layout/Components/UI/Other` убрана — `LoaderIcon` и `Placeholder` перенесены
  в `Layout/Components/UI/` (namespace `Simflex\Core\Layout\Components\UI\LoaderIcon` и `...\UI\Placeholder`
  вместо `...\UI\Other\LoaderIcon` и `...\UI\Other\Placeholder`). Переход: замените `Components\UI\Other\` на
  `Components\UI\` в `use` и вызовах, а переопределённые компоненты сайта `Layout/Components/UI/Other/<Компонент>`
  переложите в `Layout/Components/UI/<Компонент>`.
- **Несовместимое изменение:** из `BadgeStyle` убраны товарные метки `Sale`, `New`, `NoStock`, `Hit`, `Info`,
  `Preorder`, `Video`, `ThreeD` (их нет в дизайн-системе, страница UI) и их стили `badge-sale`, `badge-new`,
  `badge-no-stock`, `badge-hit`, `badge-info`, `badge-preorder`, `badge-video`, `badge-3d`. Остались 13 стилей
  Figma. Переход: для остатка на складе — `BadgeStock`; остальные метки сайт оформляет своим стилем.
- UI по Figma (страница UI): `ButtonMenu` — расположение `direction` (`ButtonMenuDirection::Vertical`,
  `Horizontal`: иконка, подпись и счётчик в строку); `Stepper` — стиль `StepperStyle::Among` (стрелки и счётчик
  «текущее/всего»); `Tooltip` — расширенная подсказка `drawRich()` (заголовок, текст, действие, иконка). В демо
  `Button` добавлены кнопки только с иконкой. `TextInput` — подпись внутри поля `TextInputLabelPos::Inside`
  (поднимается при вводе и фокусе). Новые компоненты: `LoginInput` и `SearchInput` (поле с иконкой и очисткой),
  `CodeInput` (поле одноразового кода на 4–6 цифр: переход между полями, вставка, состояния Error и Success,
  событие `sf-code-complete`), `PhoneInput` (поле телефона с выбором страны и флагами). `Calendar` — выбор периода
  `CalendarSelection::Range` (и `None`), 12-часовой формат `CalendarFormat::H12`; `Dropdown::drawSelect()` —
  параметр `scroll`. Новые табы: `TabMarker` (слот, заголовок и описание), `TabImage` (картинка, размеры до XL),
  `TabHeading` (заголовок раздела: underline и filled).
  Простые компоненты: `ButtonSocial` (кнопка соцсети: 3 нейтральных стиля и 11 брендов, квадрат или строка),
  `ButtonFeedback` («нравится»/«не нравится» со счётчиком), `RadioColor` (выбор цвета), `Skeleton` (заглушка
  и карточка), `Progress` (полоса, полоса с процентами, кольцо, шаги), загрузчики `LoaderDots`, `LoaderInline`,
  `LoaderOverlay`; `LoaderIcon::drawLoader()` — параметр `animation`.
  Компоненты с поведением: `Selector` (сегментный выбор, три стиля и четыре размера), `Tree` (дерево с чекбоксами:
  partial у родителя, раскрытие веток), `Range` (ползунок «от–до» и одиночный, синхрон с полями), `Scrollbar`
  (своя полоса прокрутки, classic и overlay, стрелки).
- Витрина UI-компонентов: `Layout\LayoutShowcase` находит компоненты раздела (`LayoutShowcase::SECTIONS`, сейчас `UI`)
  с файлом витрины в папке компонента — `demo.tpl` (все варианты в теме `$theme`), в `Layout/Components` ядра
  и сайта; рисует его в светлой и тёмной темах (`renderDemo()`). Компонент сайта
  с тем же путём переопределяет компонент ядра: его `demo.tpl` заменяет ядровый, в разделе «Переопределение»
  видно, что заменено (`getFiles()`); ошибка отрисовки выводится в панели. Демо добавлено всем компонентам `UI`; страница витрины
  живёт в шаблоне сайта (`Extensions/Content/tpl/ui.tpl`).
- Витрина UI: разделы «Начало» (введение, полнота по Figma) и «Основы» (цвета, типографика, тени, скругления, движение,
  иконки) по образцу UI-кита; значения читает `Layout\LayoutFoundations` из SCSS ядра и спрайта иконок. На странице
  компонента — «Описание из Figma» (Зачем / Как работать / Ограничения): данные в `Layout/figma-docs.php`,
  доступ `LayoutShowcase::getFigmaDocs()` и `getAllFigmaDocs()`.
- Выпадающий список `Dropdown` с поиском: у поля поиска `id` вида `<id списка>-search` вместо общего для всех
  списков с одинаковыми параметрами (повторяющиеся `id` на странице).
- Уведомления админки: расширение объявляет источник в `ExtensionConfig::$adminNoticeSources` (класс
  `Simflex\Core\Admin\NoticeSource`, метод `getNotices()` возвращает `Simflex\Core\Admin\Notice` с ключом, уровнем
  `NoticeLevel` info/warning/error, заголовком, текстом и необязательной кнопкой-ссылкой). Уведомления выводятся
  компонентом `Notice` под заголовком каждой страницы админки (`Page::drawNotices()`, вызывается из
  `Page::drawPageHead()`, один раз за запрос; в ajax-ответах нет). Крестик скрывает уведомление для текущего
  пользователя до конца сессии (вход и выход сбрасывают скрытие): `POST <админка>/notice-dismiss` с ключом и CSRF-токеном, в сессии
  (`admin_dismissed_notices`) хранится ключ и отпечаток содержимого, изменившееся уведомление показывается снова.
  Компонент `Notice`: если у корня есть `data-sf-notice-dismiss` (адрес) и `data-sf-notice-key`, крестик
  дополнительно отправляет скрытие на сервер. Ошибка источника пишется в журнал (`Log::error`) и не ломает страницу.
- Админка показывает иконку сайта — те же файлы темы, что выводит сайт: `meta/favicon/favicon.ico`
  и `meta/favicon/icon.svg` в `public/assets/<тема>/` (`Page::SITE_FAVICONS`); без них — иконка Simflex CMS.
  Шаблоны админки выводят её через `Page::drawFavicon()`; в своих переопределённых шаблонах админки замените
  `<link rel="shortcut icon" …favicon-admin.ico>` на `<?= $page->drawFavicon() ?>`.
- `StdLogger` выделяет уровень цветом ANSI только в терминале (`stream_isatty`): в журнале контейнера
  (`docker logs`, syslog) и при перенаправлении вывода в файл строки без управляющих кодов.
- Команда `./sf cron/worker` — планировщик для Docker: в начале каждой минуты запускает `./sf cron/run`
  отдельным процессом (новый код сайта после выкладки подхватывается без перезапуска), завершается по SIGTERM
  без ожидания таймаута `docker stop`. Сервису `cron` в `docker-compose.yml` сайта вместо shell-цикла
  задайте `command: php sf cron/worker` и `stop_signal: SIGTERM` (образ php:apache по умолчанию
  останавливается SIGWINCH).
- Подключение к MySQL задаёт часовой пояс сессии по поясу PHP (`TIMEZONE` сайта, смещение `date('P')`).
  Раньше действовал системный пояс сервера MySQL: `NOW()` и значения по умолчанию расходились с `date()`,
  а строки из PHP в колонках `TIMESTAMP` сохранялись со сдвигом. Если сервер MySQL работал не в поясе сайта,
  уже записанные значения нужно исправить миграцией сайта.
- `Injector` подставляет зависимости по именам параметров и пропускает параметр со значением по умолчанию,
  который нельзя взять из контейнера (без типа, встроенный тип, класс не сервис или сервиса нет в контейнере):
  при вызове действует значение по умолчанию. Раньше такой параметр давал `DIException`, например конструктор
  `__construct(Telegram $telegram = new Telegram())` у обработчика cron. Параметр без значения по умолчанию
  по-прежнему требует сервис. `resolve()`/`resolveClass()`/`resolveMethod()` возвращают массив с ключами-именами
  параметров — разворачивайте его через `...$args`, а не обращайтесь по номерам.
- `TelegramApi::send()` принимает необязательный `$threadId` — сообщение отправляется в тему форума
  (`message_thread_id`).
- Страницы сайта отправляют заголовки, cookies и HTTP-статус из `Response` перед выводом темы,
  содержимого AJAX и отдельного модуля. Коды ошибок страниц задаются через `Response::setStatusCode()`;
  `getStatusCode()` возвращает заданный код. Прямой `http_response_code()` перед выводом страницы замените
  на `setStatusCode()`, иначе статус из Response его перезапишет.
- `Help` принимает необязательное `name` — имя CLI-опции (например `dry-run` для `$dryRun`);
  разбор именованных аргументов и справка используют это имя.
- `User::PRIVILEGE_CACHE_PREFIX` объединяет ключи чтения и сброса кэша привилегий в сайтах.


- `FieldDefinition::isSortable` отключает сортировку отдельной колонки списка. У таких колонок нет
  шеврона; запросы сортировки и прежний выбор в сессии игнорируются. По умолчанию `null` — выбор типа поля:
  обычные поля сортируются, виртуальные (`FieldVirtual` и его наследники, `FieldVirtualTable`, `FieldMultiKey`,
  `FieldRelation`) — нет. Для виртуального поля с сортируемым SQL-значением задайте `isSortable: true`.

- Админка отправляет заголовки и HTTP-статус из Response перед выводом HTML; обработчики
  могут задавать Cache-Control и коды ошибок через штатный ответ. Response::outputHeaders() открыт
  для страниц, которые самостоятельно выводят тело ответа.

- JSON API ядра. **Несовместимо:**
  - `Http\Api\JsonResponse` больше не добавляет конверт: тело ответа — ровно данные из `setData()` (массив, список,
    скаляр, `null`, `JsonSerializable`, объект с `toArray()`; иное — `\InvalidArgumentException`),
    `Content-Type: application/json; charset=utf-8`, `getBody()`, `send(): never`. Методы `set()`, `setError()`,
    `toArray()` убраны. Кому нужен прежний формат `{"error": {...}, ...данные}` — `Http\Api\JsonEnvelopeResponse`
    (замените класс; `set()`, `setData()`, `setError()` сохранены, но `setError()` теперь без второго параметра).
  - Новый `Http\Api\JsonEnvelopeResponse`: `{"error": {"code", "message"}, ...данные}`; ассоциативный массив —
    ключи рядом с `error`, список — `items`, скаляр и `null` — `result`; ключ `error` в данных — исключение.
    `setError(\Throwable)`: `ApiException` — статус, код, текст (и `error.errors`) из исключения; прочие исключения —
    статус 500, код `ErrorCodes::APP_INTERNAL_ERROR`, общий текст, исключение пишется в журнал. Статус, заданный
    `setStatusCode()`, не меняется. `setErrorMessage()` — ошибка без исключения.
  - Новый `Http\Api\ApiException` (сообщение для клиента, HTTP-статус, код, ошибки полей) с фабриками `badRequest()`,
    `unauthorized()`, `forbidden()`, `notFound()`, `unprocessable()`.
  - `Csrf::isTrustedMutation()` / `Csrf::checkMutation()` — проверка изменяющего запроса JSON API: метод не GET,
    HEAD, OPTIONS и тело JSON или верный токен, иначе `ApiException` 403. `Request::isJson()` учитывает `charset`.
  - Новый `Http\Api\ApiController extends ControllerBase`: действия `#[Action]` возвращают данные, контроллер
    отдаёт `JsonEnvelopeResponse`; параметры действия — из пути, тела JSON и GET/POST с приведением типов
    (ошибка — 400); исключения — JSON-ошибка; действие не найдено — 404 «Метод API не найден». Адрес — обычный
    маршрут `provider/routes.php`. Изменяющий запрос (не GET, HEAD, OPTIONS) принимается только с телом JSON или
    с CSRF-токеном, иначе 403 (`checkForgery()` → `Csrf::checkMutation()`). `JsonRequest`: `isJson()` учитывает `charset`, `createJson()` для тестов.
  - `ControllerBase`: подбор аргументов действия вынесен в `resolveArguments()` и `invokeAction()`.
  - Удалены `Http\Api\Base`, `Http\Api\Json` (вызов `action<Имя>()` по пути; нигде не подключались — перепишите
    на `ApiController`), `Location::Api`, группа сервисов `api` (уберите её из `provider/services.php` сайта),
    коды `ErrorCodes::APP_METHOD_NOT_FOUND`, `APP_UNSUPPORTED_RESPONSE`, `APP_UNSUPPORTED_RESPONSE_TYPE`.
    Текст `APP_INTERNAL_ERROR` — «Внутренняя ошибка, повторите позже».
  - `admin.js` `request()`: ответ не 2xx с JSON бросает `Error` с `message` из `error.message` конверта и свойствами
    `status`, `code`, `errors`, `response` (раньше — `Error('<статус> <текст>')`); успешный ответ без изменений.
    Код, читавший текст статуса из `message`, должен использовать `error.status`.

- Ajax-действия админки и компоненты вёрстки переведены на конверт JSON API. **Несовместимо:** `Table::searchInt()`,
  `searchMultiKey()`, `searchTags()` отвечают `{"error": …, "items": [{id, name}]}` (раньше — голый массив);
  `deleteField()`, `changeENUM()`, `changeNPP()` (раньше — перенаправление на список), `validate()` (теперь
  `valid` — булево) и `Privilege::switch` отвечают конвертом, ошибка — HTTP-статус и `error.message` вместо
  `success: false` / `ok: false` (`Alert::error()` в `beforeChangeENUM()` заменён на `ApiException`; наследникам
  с такой проверкой — бросать `ApiException`). `ModuleItem::module_param` — `{"error": …, "left": …, "right": …}`.
  Новый `Table::sendJson(\Closure)`. `searchInt()`, `searchMultiKey()`, `validate()`, `moduleParam()` — `never`.
  JS: `Dropdown`, `TagsInput` читают `items`; `table-editor.js`, `list.js`, `moduleitem.js` — под конверт;
  `Common/Form/Callback/script.js` отправляет форму телом JSON и разбирает конверт (`error.errors` — ошибки полей).

- Зависимость `maximebf/debugbar` (заброшен) заменена на `php-debugbar/php-debugbar`

- Фильтр даты в списке — период: у `FieldDate` и `FieldDateTime` в меню фильтра колонки и в окне фильтров поля
  «От» и «До» с календарём (`Fields/tpl/filter-date.tpl`), значение `ГГГГ-ММ-ДД|ГГГГ-ММ-ДД` (`Fields\DateRange`:
  разбор и подпись тега «01.11.2026 — 30.11.2026», «с …», «по …»), `Table::applyFilters()` — от и до
  включительно. Раньше фильтр даты искал один день текстом (`FieldDateTime`) или точное значение (`FieldDate`).
  Выбор дня в календаре больше не закрывает меню фильтра колонки. Перенесено из `hosting` (`FieldDateRange`).

- `Tab`: текст по дизайн-системе (design-ui-tabs.md) — размеры `xs` и `s` — ui/s (14 px, 600), `m` и `l` — ui/m
  (16 px, 600); было t3-b и t2-b. Меняет вид табов и на сайте (шапка, подвал, пагинация, мобильное меню).
- Меню админки по макету: отступы панели 20/16, блоки через 16, логотип 40 px, группы ui/s через 8 с разделителем,
  заголовок группы 4/8/4/4 с иконкой-плашкой 32 (радиус 10), текущая группа — color1/dark; пункты с отступом 4;
  внизу разделитель между кнопками и аккаунтом. Список групп без горизонтальной прокрутки в узком меню. У всех
  пунктов одинаковые отступы (раньше у текущего иконка сдвигалась на 8 px): иконка и текст вровень с группами.
  Меню по умолчанию свёрнуто; раскрытое запоминается в cookie `sf_admin_menu_collapsed` (было — `localStorage`
  `sf-admin-menu-collapsed`), сервер выводит меню сразу свёрнутым или раскрытым (`Page::isMenuCollapsed()`,
  класс `sf-menu-collapsed` на `<html>`).

- `TextInput`, `Textarea`, `Checkbox`: скрипты ищут элементы, когда разметка готова (`DOMContentLoaded`), и не
  инициализируют их повторно. В админке скрипты компонентов подключаются в `<head>` без `defer` и выполнялись до
  разметки: не работали крестик очистки и счётчик полей, частичная отметка чекбоксов.

- Фильтры списка по макету: в заголовке колонки вместо поля — кнопка фильтра с бейджем и меню (`th-filter`,
  шаблон `Table/tpl/show.filter.tpl`): поле поиска или значения переключателями radio, «Применить», «Сбросить».
  Значения для переключателей — новый `Field::getFilterOptions()` (`FieldBool`, `FieldEnum`,
  `FieldExtensionSelect`; `null` — фильтр без готового списка). У колонки с сортировкой или фильтром — «Сбросить»
  (действие `columnReset`, `?column=`), кнопка «Сброс» в колонке «Действия» убрана. Кнопка окна «Фильтры» с числом
  заданных — на всех ширинах; окно с подписями над полями, точкой у заданных, «Сбросить» в шапке. «Где искать»
  (`?qf=`, `Table::getSearchScope()`) — поиск в одной из текстовых колонок. Теги над таблицей — и для поиска,
  справа — «Сбросить всё». Классы: список фильтра `th-filter` → `filter-select`, текстовый фильтр — `filter-search`.
  Сортировка в заголовке колонки — один шеврон (`SortButton::drawSortButton()`, стиль line) вместо двух
  треугольников `drawSort()`: вверх — по возрастанию, вниз — по убыванию, клик — следующее направление.
  Подсказка `help` колонки — при наведении на её название (`th__help`), иконки «i» (`table__head-help`) нет.
  Узкая колонка расширяется под название, сортировку и фильтр (раньше шеврон ID сжимался до нуля). Значения
  в меню фильтра — text/t3, подпись не длиннее 2 строк (полностью — в `title`), больше 5 строк — прокрутка.
  Фильтр числа (`FieldInt` без внешнего ключа) — только цифры: `inputmode="numeric"`, остальное не вводится
  (`data-sf-digits`), нецифровое значение из запроса не применяется. Шаблон `Fields/tpl/filter.tpl` получает
  `$isDigits`.
- `Tooltip`: подсказка внутри предка с `overflow` (прокрутка таблицы) выводится поверх (`tooltip_fixed`) и больше
  не обрезается.
- `Modal::drawModal()`: параметр `headAction` — действие в шапке справа от заголовка. `Dropdown::drawMenu()`:
  пункт `active` — выбранный (`aria-current`).

- Лого админки настраивается сайтом: `ConfigBase::$adminLogo` (`name`, `src`, `srcDark` — пути к статике сайта),
  по умолчанию — Simflex CMS. Шаблоны админки выводят лого через `Page::drawLogo()`.

- Ссылка на запись списка `Table::show()` — `?show_id=<id>`: список открывается на странице с записью (при текущих
  сортировке и фильтрами), прокручивает к ней и подсвечивает. `?save_id=` после сохранения тоже открывает нужную
  страницу (раньше — первую, и подсветки не было). Переменная шаблона `show.tpl` `$saveId` переименована
  в `$highlightId`.

- Меню `Dropdown` внутри контейнера с `overflow` (прокрутка таблицы списка) больше не обрезается: панель, которая
  не помещается в контейнер, показывается поверх (`dropdown__panel_fixed`, координаты экрана) и закрывается при
  прокрутке. Раньше меню «Ещё» строки в коротком списке было видно лишь частично.

- `env()` читает и переменные окружения процесса (`getenv()`), если их нет в `$_ENV`: при `variables_order` без
  `E` (как в `php.ini-production`) переменная, заданная окружением контейнера, раньше молча заменялась значением
  по умолчанию.

- Необработанное исключение вне `devMode` всегда пишется в журнал PHP (`error_log`: класс, сообщение, файл:строка,
  стек), а ответом становится 500 «Внутренняя ошибка сервера» без деталей (`Kernel::handleException()`). Раньше при
  выключенном `enableLogging` исключение исчезало, и клиент получал пустой ответ 200 (белый экран).
- «Аккаунт» (`Admin\Handlers\Account`): пустой e-mail сохраняется как NULL, занятый другим пользователем e-mail
  даёт сообщение «Этот e-mail уже используется», ошибка БД при сохранении — сообщение «Данные не обновлены»
  вместо исключения. `Models\User::$email` — `?string`.

- `Alert::drawAdminMessages()` не забирает сообщения, если ответ — редирект (задан заголовок `Location`):
  раньше обработчик, который ставил `header('Location: …')` и возвращал содержимое, терял уведомление — макет
  выводил его в тело редиректа, которое браузер не показывает.

- Вне режима разработчика (`devMode`) ошибки PHP на сайте и в админке не выводятся в страницу
  (`display_errors=0`, `log_errors=1`): раньше, например, предупреждения устаревшего кода `scssphp` на PHP 8.4
  появлялись над страницей админки. Консоль по-прежнему выводит ошибки.

- Добавлен `DB::withoutSqlModes()`: временное исключение отдельных режимов MySQL для импорта старых данных,
  с восстановлением исходного режима соединения в `finally`, в том числе при исключении.

- Исправлены `isset()` и `??` у моделей: учитываются camelCase-колонки и незагруженные виртуальные связи.
  Геттер связи вызывается один раз и кэшируется; `0`, `false` и пустая строка не заменяются запасным значением.

- Страница редактирования в новом дизайне (`Table/tpl/form.tpl`, `theme/js/form.js`): page-head с «Сохранить»,
  уведомление об ошибках сохранения и ошибка под полем, секции полей (поля без группы — «Основное», `posGroup` и
  группы параметров — свои секции, раскрытие по шапке, сетка 4/3/2/1), правая панель (`pos: 'right'`, параметры
  `right`, «Создано/Изменено» — `Table::getTimeInfo()`) со скрытием, плавающая панель «Сохранить / Сохранить и выйти /
  Отмена», групповое редактирование — «Изменять это поле». Вкладки формы: параметр `tab` у `FieldDefinition`,
  `ParamDefinition`, `ParamGroup`, `ContentTemplateBlock` (вкладки видны, если их больше одной; `#tab-…` в адресе,
  вкладка с ошибкой открывается сама). Поля формы на компонентах Layout: строка и пароль — `TextInput`, текст —
  `Textarea` (с редактором — карточка TinyMCE), переключатель — `ToggleSwitch`, порядок — `Stepper`, цвет — образец и
  код, выпадающие списки (`Field::dropdown()`, внешние ключи, перечисления, выбор расширения, фильтры колонок) —
  `Dropdown` с поиском на сервере (`searchUrl`, `inputAttributes`); шаблоны `dropdown.tpl`, `form.actions.tpl` удалены.
  TinyMCE: скин и стили содержимого по теме админки, неиспользуемые скины удалены. «Профиль» и «Привилегии» — в
  новом дизайне. `Dropdown::drawSelect()`: параметры `searchUrl`, `inputAttributes`.

- Список раздела админки в новом дизайне (`Table/tpl/show.tpl`, `theme/js/list.js`): page-head с «Добавить»,
  карточка таблицы, поиск по текстовым колонкам с фильтром (`?q=`), теги выбранных фильтров, фильтры колонок —
  `TextInput` и `Dropdown` (`Field::filterDropdown()`, подпись значения — `Field::getFilterLabel()`), окно «Фильтры» на
  планшете и телефоне, сортировка `SortButton` с явным направлением (`?o=<поле>&d=0|1`, `aria-sort`), ячейки на
  компонентах Layout (переключатель, статус `Dropdown`, порядок `Stepper`, превью / `Placeholder`), действия строки
  `ButtonIcon` и меню «Ещё», плавающая панель `table-bar` по числу выбранных записей, удаление с подтверждением,
  подвал «Показано 1–20 из 50» + `Pagination`, пустая таблица, карточки на планшете и телефоне, отступ дерева
  классом (`td_level_N`) вместо inline-стиля. `width: 1` — главная колонка. Удалены скрипт ширин колонок в `vw` и
  `Table::$rowActionsCnt`. Что сделать в разделах со своими `showActions()`/`rowActions()`: кнопки на компонентах
  Layout; ссылка `?action=change_enum` вместо `?action=changeENUM`.

- Окна админки на `Common/Modal`: удаление (`alertdialog`), сведения о записи, подтверждение `sfAdmin.confirm()`
  (`theme/js/modals.js`); панель поддержки `support-bar` (форма обращения грузится при первом открытии); страница
  группы меню — карточки подпунктов, виджеты — карточки (обёртка `widgets` перенесена в шаблон); страница «нет доступа»
  в стиле входа. Удалены окна `help`, `context`, `account`, `sidebar`, `mobilebar`.

- Компоненты Layout: `UI/Calendar/CalendarMain` (виды дни, месяцы, годы, время, клавиатура, `min`/`max`, событие
  `calendar:select`), `UI/Input/InputTags` (поле тегов с подсказками и поиском на сервере), `Common/Uploader`
  (загрузка одного файла: перетаскивание, прогресс, «Из библиотеки», удаление). `TextInputKind::Date`, `DateTime`,
  `Time` — поле с маской и календарём.
- Поля админки на новых компонентах: `FieldDate`, `FieldDateTime`, `FieldTime` — маска и календарь (значение
  в форме `ДД.ММ.ГГГГ [ЧЧ:ММ]`, `getPOST()` переводит в формат БД); `FieldTags`, `FieldMultiKey`, `FieldRelation` —
  `TagsInput`; `FieldImage`, `FieldFile` — `Uploader`. Действия `upload_img` и `upload_file` принимают `source` —
  адрес файла в `/uf` (выбор из файлового менеджера): файл копируется в каталог поля (`Media\File::loadFile()`).
  Удалены bootstrap-пикеры `Admin/Plugins/UI` и `Admin/theme/ui` (datepicker, timepicker, datetimepicker,
  fileinput), шаблоны полей `datetime.tpl`, `time.tpl`, `select.tpl` (не использовался); шаблоны `tags.tpl`,
  `file.tpl`, `image.tpl` получают другие переменные (`selected`, `options`, `searchUrl`, `allowNew`).
- Файловый менеджер (пакет `simflex/file-manager` 4.0) — новое окно на компонентах Layout: `body.tpl`
  рендерит `src/tpl/index.tpl` пакета с переменными API, корня файлов, статики и темы, скрипт — модуль
  `file-manager.js` (`Admin\Page::jsModule()` — скрипт-модуль по веб-адресу), стили — со стилями админки. Глобальные
  `fileManager.apiBase`, `rootDir`, `assetsDir` и `styles.css` пакета не подключаются. Открытие —
  `window.fileManager.open({multiple, onSelect})`. В окне строки поля-таблицы у колонок `image` и `file` —
  «Из библиотеки». Плагин TinyMCE `fm` вставляет картинку тегом `img`, другой файл — ссылкой, несколько файлов сразу;
  заглушки `plugin.js`, `plugin.ts` удалены. TinyMCE: `relative_urls: false` — адреса от корня сайта (`/uf/...`).
- `Common/Modal`: окна открываются стопкой — окно поверх открытого (подтверждение, файловый менеджер поверх окна
  строки) при закрытии возвращает предыдущее; раньше второе окно закрывало первое.
- Поля-таблицы `FieldTable` и `FieldVirtualTable` — таблица `edit-table` на разметке списка (карточки на планшете
  и телефоне) и окно строки на компонентах Layout (`Fields/tpl/table.tpl`, ES-модуль `theme/js/table-editor.js` без
  jQuery). Удалены `theme/js/table.js` (`TableEditor`), `theme/js/vtable.js` (`VTableEditor`), `Table/js/struct.table.js`,
  `Fields/tpl/vtable.tpl`, окно `theme/tpl/modals/point.tpl` (`window.openPointModal()`). Контракт действий раздела
  `vtGet`, `vtAdd`, `vtEdit`, `vtDelete`, `upload_table_file` прежний. `Plugins/Editor/Editor::getConfig()` — настройки
  TinyMCE для редактора, который запускается скриптом. У новой записи `FieldVirtualTable` выводит уведомление
  (`vtable-notice.tpl` был пустым).
- Модули сайта (`Handlers\ModuleItem`): `Table/js/moduleitem.js` — ES-модуль без jQuery; параметры модуля
  загружаются при выборе модуля (событие `change` списка), выполняются их скрипты (редактор TinyMCE), редакторы
  прежнего модуля удаляются. Поле `module` без `onchange` (раньше срабатывал и в фильтре списка). Исправлено:
  редактор в параметрах модуля не запускался (`Editor::tinymce('full')` без класса давал селектор `.` и отменял
  инициализацию поля; скрипт TinyMCE не подключался к ajax-ответу — `Editor::addScript()`).
- `Field::isWide()` — поле формы на всю строку (`form-input_wide`): `FieldText`, `FieldTable`, `FieldVirtualTable`,
  `FieldMultiKey`, `FieldRelation`, `FieldTags` и поля с редактором; используется формой и параметрами модуля
  (`form.field.tpl`).

- Вход в админку (`login.tpl`) — карточка `auth-card` на компонентах Layout (логин и пароль с иконками, показ пароля,
  «Запомнить меня»), тема как в админке. Форма отправляется POST (раньше GET — пароль попадал в адрес и журналы
  сервера). При ошибке входа — уведомление «Неверный логин или пароль» (`Admin\Auth::WRONG_LOGIN_MESSAGE`, один текст
  для неверного логина, пароля и пользователя без доступа), при пустых полях — «Введите логин и пароль».

- Сообщения в админке (`Alert`) выводит макет: успех — тост (`Toast`), ошибка, предупреждение, информация —
  уведомление `Notice` в правом верхнем углу (`Alert::drawAdminMessages()`); `Alert::getHTML()` в админке ничего
  не выводит, шаблон `Admin/theme/tpl/alert.tpl` удалён. Старая разметка действий строки — класс `row-tip` вместо
  `tooltip` (класс занят компонентом `Tooltip`); что сделать в расширениях: заменить `class="tooltip"` в своих
  шаблонах админки.

- Каркас админки нового дизайна: меню (`theme/tpl/partial/sidebar.tpl`, сворачивание, поиск, группы, шторка на
  планшете и телефоне), `topbar-mobile`, `page-head` (`Admin\Page::drawPageHead()`), переключатель темы. Иконки
  `MenuItem::$icon` — ID дизайн-системы (`lock-mini` → `lock-on`, `settings` → `setting` и т. д., таблица в плане
  `admin-4.0.md`, 0.2); что сделать на сайте и в расширениях: заменить старые имена иконок пунктов меню. Модуль
  `Breadcrumbs` выводит компонент `Breadcrumbs`. `LayoutManager` подключает `components.scss` глобальной директории
  после стилей компонентов.

- Новые компоненты `Layout`: `Buttons/ButtonIcon` (кнопка-иконка 24 px, Figma `Buttons/icon-small`), `Tooltip`
  (подсказка и иконка «i», задержка 150 мс, `Esc`, `aria-describedby`), `Notice` (уведомление info/error/alert/success),
  `Toast` (тост и стопка, `window.sfToast()`, не меньше 5 секунд, пауза таймера при наведении и фокусе). `Common/Breadcrumbs`
  (сворачивание середины на телефоне), `Common/Pagination` (номера, компактный вид, переход по номеру),
  `Other/Placeholder` (аватар, «нет картинки»). `Tab` стиль `soft`: нажатие и активное состояние по дизайн-системе
  (`main/color1/light`, `main/color1/lighter`; раньше совпадали с `secondary`).
  `Dropdown`: `drawSelect()` (поле-селект со скрытым полем, поиск, `listbox`) и `drawMenu()` (меню действий),
  клавиатура, открытие вверх при нехватке места.
  `SortButton` (кнопка направления и заголовок столбца с сортировкой), `Stepper` (число с кнопками, min/max/step).
  `TextInput`: `TextInputKind::Password` (кнопка «Показать пароль»), параметры `success` и `slot` (HTML справа в
  поле); кнопка очистки — с именем «Очистить» и вне порядка фокуса, пока поле пустое.
- Доработки компонентов `Layout` по дизайн-системе: `ToggleSwitch` — корень `<label>` (подпись — имя переключателя),
  состояние `disabled`, `focus-visible`, галочка из спрайта (`check`) вместо inline-SVG; `RadioOption` — `disabled`
  на `states/disabled`, `focus-visible`; `Modal` — параметр `alert` (`role="alertdialog"`); `LoaderIcon::drawLoader()`
  (размеры xs–xl, primary/monochrome, `role="status"`); `Button` — недоступная кнопка на `states/disabled/*`
  (было `main/gray/medium`), стили `Success` и `Error`; `Tag` — `icon`, `close` (отдельная кнопка «Удалить …»),
  `closeLabel`; `Badge` — метки `badges/product` по дизайну (`Sale`, `New`, `NoStock` — новые цвета; `Hit`, `Info`,
  `Preorder`, `Video`, `ThreeD`); миксин `scrollbar()` (classic/overlay, s/m/l, тёмная тема). Вид на сайте меняется
  у недоступных кнопок и меток `Sale`/`New`/`NoStock`.

- **Меню админки двухуровневое (несовместимо):** группа и её пункты; пункт третьего уровня (`children` у подпункта,
  `Menu::add(..., parent: <подпункт>)`) — `LogicException`. «Редактор страниц» перенесён в новую группу «Контент»:
  группа `/content`, раздел `/content/page` (было `/content`). Что сделать на сайте: ссылки на `/admin/content` как на
  редактор заменить на `/admin/content/page`; `before: '/content'` и `remove('/content')` теперь относятся к группе.

- Админка, основа нового дизайна: компоненты `Layout` выводятся в админке, их стили собираются
  `LayoutManager` в `Admin\Page::getMeta()` с корневым стилем `Admin/theme/styles/style.scss` в отдельный кеш
  `cache/css/admin*.css` (переопределения сайта `Layout/assetsGlobal` не подключаются). Десктоп админки — в px:
  свой `Admin/theme/styles/tokens/_functions.scss` (`vw()`, `vwh()` → px, `vwt()`, `vwm()` → `vw`). Тело макета
  (`theme/tpl/body.tpl`) рендерится до head, `login.tpl` и `denied.tpl` выводят `$page->getMeta()`.
  Спрайт иконок админки `Admin/theme/img/icons.svg` (ID дизайн-системы), `renderIcon()` в `Location::Admin`
  берёт его. `Admin\Page::coreJsModule()` — скрипты-модули (`<script type="module">`). Витрина компонентов
  `/admin/ui` (`Handlers\Ui`) — только в режиме разработки, привилегия `DEV`. Тема админки — cookie `sf_admin_theme`
  (`Admin\Page::getTheme()`, `data-theme` на `<html>`). Шрифт админки — только вариативный Inter (статические
  начертания и InterDisplay удалены). Общий JS-модуль `Admin/theme/js/admin.js` (`window.sfAdmin`: `request()` с
  CSRF-токеном, `register()`, `toast()`, `confirm()`), CSRF-токен страницы — `<meta name="csrf-token">`.

- **Токены цветов `Layout` переименованы по дизайн-системе (несовместимо):** `--gray-*` → `--color-main-gray-*`,
  `--color1-*`/`--color2-*` → `--color-main-color1-*`/`--color-main-color2-*`, `--gradient1-*` →
  `--color-main-gradient1-*`, `--bg-*` → `--color-main-bg-*`, `--error-*`/`--alert-*`/`--success-*` →
  `--color-states-*`, `--disable-*` и `--state-disabled-*` → `--color-states-disabled-*` (значения из дизайн-системы:
  `#616466`, `#C1C7CC`, `#DFE4EB`), `--state-clear-*` → `--color-states-clear-*` (прозрачные), `--uniq-*` →
  `--color-uniq-*`, `--socials-<xx>` → `--color-social-<сервис>-main` (`wt` → `whatsapp`, `tg` → `telegram`,
  `ya` → `yandex`, `in` → `instagram`, `go` → `google`, `yt` → `youtube`, `fg` → `figma`), `--delivery-*` →
  `--color-delivery-*`. `--color-text-icon-*` — свои значения, а не ссылки на заливки. Удалены `--transparent`
  (пишется `transparent`), тени `--shadow-near`/`--shadow-medium`/`--shadow-far` (→ `--shadow-gray-s`/`-m`/`-l`),
  SCSS-переменные `$disable*` и `$transparent`. Новые классы текста `.heading-h1`…, `.text-t1`…, `.ui-m`…,
  `.uniq-hero` (`styles/utils/_text.scss`). Что сделать на сайте: заменить старые имена в стилях темы
  (`public/assets/<тема>/css`) и в переопределённых `Layout/assetsGlobal/styles/*`.

- camelCase-доступ к колонкам ModelBase работает также до вставки записи и сохраняет значения 0, false, пустую строку и null; загрузка связей по-прежнему требует сохранённую модель.

- `User::aqModifyHasPrivileges()` квалифицирует колонку привилегии в подзапросе связи ролей: устранена неоднозначность с `user_role.privilege`.

- Schema сохраняет все безымянные индексы и ограничения: внутренние ключи больше не зависят от microtime(), исключено случайное перезаписывание элементов при быстром создании.

- `System\Session::regenerateId()` обновляет PHP session id при смене авторизации в контроллере сайта.

- Общий `Http\Csrf`: токен сессии, проверка POST-поля `csrf` или заголовка `X-CSRF-Token`,
  отклонение неверного токена. `Auth\SessionStorage::set()` обновляет токен при входе и выходе.
  Сайт подключает проверку явно через `Csrf::check($request)` до изменяющего действия.

- Вход в админку принимает логины с подчёркиванием, соответствующие сохранённым учётным записям.

- Исправлено сохранение новой модели с первичным ключом `id`: идентификатор записывается также в данные модели, последующее `save()` обновляет существующую запись.

- Telegram API поддерживает необязательный прокси: `telegram['proxy']` (в шаблоне — `TELEGRAM_PROXY`). Без значения используется прямое подключение.

- **`./sf` возвращает код завершения (несовместимо):** `Kernel::runConsole()` и `Cli::run()` возвращают `int` (`Cli::SUCCESS` — 0, `Cli::FAILURE` — 1), `Cli::execute()` — тоже. Исключение в команде (теперь любое `Throwable`), неизвестный провайдер или метод и отсутствующий обязательный аргумент дают `FAILURE`; сообщение по-прежнему пишется в лог и дополнительно в stderr. Что сделать на сайте: последняя строка `sf` — `exit(new \Simflex\Core\Kernel(__DIR__)->runConsole());`, иначе процесс по-прежнему завершается с кодом 0.

- Доступ к файловому менеджеру админки задаётся конфигом `fileManagerPrivilege` (по умолчанию `Privilege::ADMIN`): нужен вход в админку и эта привилегия, проверка — `Kernel::canUseFileManager()`.

- Виджет по запросу `?sfwidget=<id>` проверяет привилегию виджета (колонка `privilege`), как страница группы: без неё — 403 и пустое содержимое. Несуществующий, выключенный виджет или класс, не наследующий `WidgetBase`, — 404 без фатальной ошибки.

- Cron: расписания всех заданий `cron/run` сверяются с временем запуска команды, а не с моментом проверки задания — долгое задание не заставляет следующие пропустить свою минуту. `Cron::testTiming()` принимает момент проверки вторым аргументом. Исправлено расписание `*/n`: раньше совпадало только с нулевым значением поля.

- `ModelBase`: после вставки идентификатор берётся из `DB::insertId()`, только если он больше 0 — у таблицы без `AUTO_INCREMENT` остаётся ключ, переданный в данных модели.

Изменения относительно 3.6.0. Главное: структура админки, привилегии, меню, шаблоны страниц, компоненты, модули
и задачи cron объявляются в коде, а не хранятся в базе; раздел админки — один класс; работа с базой — через ORM.

### Несовместимые изменения

- **Имена компонентов Layout** — по схеме `<Раздел>/<Раздел><Блок>/<Раздел><Блок><Набор>`, блок и набор как в Figma:
  `UI/Button/ButtonMain` → `UI/UIButtons/UIButtonsMain`, `drawButtonMain()` → `drawUIButtonsMain()`, `ButtonMainSize` →
  `UIButtonsMainSize`. Переименованы все разделы ядра: `UI`, `Base`, `Parts`, `Info`, `Services`, `Promo`, `Common`.
  Изменились папки, namespace, enum, draw-методы и адреса витрины `/ui?component=`. CSS-классы, data-атрибуты и события JS
  прежние, старые имена удалены без алиасов. Исправьте `use` и вызовы; компоненты сайта, которые заменяют компоненты ядра,
  перенесите в новые папки. В остальных записях этой версии компоненты названы так, как назывались на момент изменения;
  таблица соответствия — `plans/component-naming-map.md` в репозитории `simflex-agents`.
- **Файловый менеджер — отдельный пакет:** ядро передаёт ему запрос как `Simflex\FileManager\Request`
  и вызывает `Manager::setProtectedDirs()`, `setErrorLogger()`. Ядро и `simflex/file-manager` обновляются вместе:
  со старым пакетом API `/admin/fm` падает (нет класса `Request` пакета), новый пакет со старым ядром не защищает системные
  папки. Системные папки задаёт `ConfigBase::$fileManagerProtectedDirs`.
- **`ExtensionConfig`:** свойство `$handlers` переименовано в `$adminHandlers`, метод `getHandlers()` — в `getAdminHandlers()` (разделы админки расширения). Что сделать в расширении: переименовать свойство в `provider/extensions/<имя>.php`.
- **`ModelBase`:** `insert()`, `save()`, `update()`, `bulkUpdate()` и `upsert()` заполняют `COLUMN_TIME_CREATE` и `COLUMN_TIME_UPDATE`; модель таблицы без этих колонок обязана переопределить константы в `null` (журналы, связи, кэши).
- **Пути без конечного «/»:** `content.path` и ключи меню — `/catalog`, `/blog/post` (раньше `/catalog/`); путь страницы в админке строится без слэша, `Resolver` разбирает меню по таким путям, запрос со слэшем на конце (`/catalog/`) отправляет на `/404`. `policyUrl` по умолчанию — `/policy`. Подсветка пункта меню сравнивает путь по границе сегмента (`/blog` не совпадает с `/blog2`). Что сделать на сайте: убрать слэш в `content.path`, `menu.link` и ссылках в шаблонах.
- **`ModelBase`:** публичный `insert()` экземпляра убран — новая модель записывается через `save()`; статический `insertStatic()` переименован в `insert()` (`Model::insert([...])` возвращает модель или `null`).
- **Пакет ядра переименован:** `growtask/simflex` → `simflex/core` (репозиторий `simflex-core`; промежуточное имя
  4.0 — `growtask/simflex-core`). Пакет `growtask/simflex` остаётся для сайтов на 3.x; сайт 4.0 требует
  `"simflex/core": "dev-master"` (тегов 4.0 пока нет). Файловый менеджер — `simflex/file-manager`
  (было `growtask/simflex-file-manager`), ядро ищет его в `vendor/simflex/file-manager`. Что сделать на сайте:
  имена пакетов в `composer.json`, пути `vendor/simflex/core` в `phpstan.neon` и `Extensions/Install/PackageInstaller.php`.
- **PHP 8.4** (`"php": "^8.4"`), обязательно расширение `mbstring`.
- **Структура админки в коде.** Таблицы `struct_table`, `struct_table_right`, `struct_field`, `struct_field_param`,
  `struct_param`, `struct_data`, их модели и разделы «Структура» удалены. Раздел админки описывается классом
  (см. «Разделы админки» ниже).
- **Компоненты, модули, параметры модулей** объявляются в коде: списки классов в `provider/components.php`
  и `provider/modules.php` приложения (`\Simflex\Core\System\ExtensionRegistry`), настройки — статическими методами класса
  (`extensionTitle()`, `modulePostexec()`, `adminParams()`). Таблицы `component`, `component_param`, `module`,
  `module_param` и их модели удалены; `menu.component` и `module_item.module` хранят имя класса.
- **Привилегии в коде:** `\Simflex\Core\System\Privilege` с константами `DEV`, `ADMIN`; приложение расширяет реестр наследником
  (конфиг `privilegeClass`). Роли, пользователи, меню и виджеты ссылаются на привилегию по имени (колонка `privilege`),
  а не по id. Привилегии `admin` и `simplex_admin` объединены в `Privilege::ADMIN`; `dev` имеет все привилегии
  и не выключается. Таблица `user_privilege` необязательна — хранит только переключённую в админке активность.
  Нейминг `priv` заменён на `privilege` (модели `UserRolePrivilege`, `UserPrivilegePersonal`).
- **Меню админки в коде:** `\Simflex\Core\Admin\Menu` (пункты `MenuItem`), приложение расширяет наследником
  (конфиг `adminMenuClass`). Таблица `admin_menu`, модель `AdminMenu` и раздел «Меню» в «Управлении» удалены.
- **Модули админки** (боковое меню, хлебные крошки) — `\Simflex\Core\Admin\AdminModules` (конфиг `adminModulesClass`),
  в `module_item` хранятся только модули сайта; `ModuleType` и `moduleType()` удалены.
- **Шаблоны страниц в коде:** `provider/templates.php` приложения (`ContentTemplate`, `ContentTemplateBlock`,
  `ContentTemplates`); страница хранит ключ шаблона (`content.template`). Таблицы `content_template`,
  `content_template_param` и их модели удалены.
- **Задачи cron в коде:** `provider/cron.php` (`\Simflex\Core\Cron\CronRegistry`, `CronJob`); таблица `cron` хранит
  только активность и расписание.
- **Сидеров больше нет:** начальные данные пишет миграция, создающая таблицу (`$s->seed(callable)`). Удалены
  `Seeder`, `Cli\Seeder` (`./sf seed/run`), модель и таблица `seeder`, атрибут `Manual`.
- **Вывод возвращается строкой:** `content()` компонентов, модулей, полей и разделов админки возвращает HTML,
  а не печатает его (`render()` вместо `include`).
- **Разделы админки переименованы и переразложены:** `Admin\Base` → `Admin\Table\Table` (абстрактный),
  классы-драйверы `Admin\Base\*` и `Extensions\Content\Admin\AdminContent` влиты в разделы `Admin\Handlers\*`,
  модуль `Admin\Modules\Account` → раздел `Admin\Handlers\Account`, `Admin\Plugins\Pagecontrol` → `Pagination`.
- **Геттеры называются с `get`/`is`:** у `Table`, `Repository`, `Menu`, `AdminModules`, `Privilege`
  (`getFields()`, `getParams()`, `Menu::getItems()`, `Privilege::getAll()` и т.д.).
- **Удалён устаревший код:** `Core\User`, `Core\UserInstance` (и колонки `user.hash`, `user.hash_admin`),
  `Core\Auth`, `Core\Service` (→ `Helpers\Tree`, `Str::translite()`), `Core\Alert\Console\Alert`, `DB::bind()`,
  `@SITE_PATH`, `Core::ajax()/uri()/uri_r()/path()/getComponentAPI()/component*()`, `Profiler::start()/output()`,
  `Time::sub_time()`, `BaseMiddleware::setUserModelClass()` (→ `Factory::override()`), `AQ::selectColumn()`,
  `AQ::asScalar()` (→ `AQ::fetchColumn()`), `Admin\InstallBase`.
- **Удалены методы, на которые могли опираться сайты и расширения:** `Alert::output()` админки и сайта
  (→ `echo Alert::getHTML()`), конструктор `ExtensionBase` и свойство `$rootDir`
  (→ `getRootDir()`, не зависит от конструктора; наследникам компонентов и модулей не вызывать
  `parent::__construct()` — это фатальная ошибка), `Admin\Plugins\UI\UI::treeView()`, `FieldImage::loadUI()`,
  `UserRole::addPriv()`, `Chain::getUserModelClass()`, `ModelContent::aqModifyWithTemplate()` (шаблон страницы —
  ключ в `content.template`, см. `ContentTemplates`).
- **Корень веб-сервера — каталог `public/` сайта;** статика ядра публикуется в `public/cache/assets/<hash>/`
  (`\Simflex\Core\Http\Assets`), исходники ядра и сайта снаружи недоступны.
- **Статика сайта — `public/assets/<тема>/`** (название темы, как в `theme/`): `asset()` и `renderIcon()` берут
  тему из `config->theme` (было `public/assets/`).
- **Настройки расширений** лежат в `provider/extensions/` сайта (было `provider/extension/`); в пакете —
  `src/provider/extensions/`.
- **Адрес админки** задаётся конфигом `adminPath` (по умолчанию `/admin`), ссылки меню — относительно него.
- Лог по умолчанию пишется в `log/` (`ConfigBase::$logPath`), в файл — при `logToFile`.
- **Связи записи** (`FieldMultiKey`, `FieldRelation`) у новой записи до вставки ничего не пишут: `Table::save()`
  сохраняет их после вставки, по id записи (`Field::$isSavedById`). Обход `getPOST()` после `parent::save()`
  в разделах не нужен.
- **`FieldMultiKey` без особых случаев каталога:** колонка таблицы связей с id записи — параметр `relation_key`
  (было: `link_id`, если ключ раздела и выбираемых записей — `product_id`), подпись «Имя (Родитель)» — параметр
  `parent_key` (было: только у категорий на таблице `catalog_product`).
- **Загрузка файлов в поля-таблицы** (`FieldTable`, `FieldVirtualTable`) — действие раздела `upload_table_file`
  (`Table::uploadTableFile()`): белый список расширений, случайное имя, каталог `/uf/images|files/<$uploadDir>/`,
  в поле строки — адрес файла. Раньше изображения колонок уходили в `upload_img` (`/uf/images/content/source/`),
  файлы — в `upload_file` (в поле — только имя), а файлы `FieldVirtualTable` — на адрес формы, где их принимал
  `Handlers\Content::ajaxUpload()` (удалён вместе с переопределением `content()`).

- **Namespace ядра — `Simflex\Core\`** (было `Simflex\`), каталог `src/Core` — `src/System`, HTTP-слой и
  самостоятельные подсистемы вынесены из него. Имена 3.6 → 4.0 (все — от `Simflex\`):

    | Было | Стало |
    |---|---|
    | `Core\Container`, `EventManager`, `ConfigBase`, `Privilege`, `CodeRegistry`, `ExtensionRegistry`, `ModelBase`, `ModuleBase`, `Buffer`, `Cache`, `Session`, `Core\DI\*`, `Core\Events\*`, `Core\Errors\*`, `Core\Middleware\*` | `Core\System\…` |
    | `Core\Core` (ядро сайта), `Core\Page` | `Core\Http\Page`; загрузка сайта — `Core\Kernel` |
    | `Admin\Core`, `Admin\Page` | `Core\Admin\Page` |
    | `Core\View`, `Core\Assets`, `Core\SitemapBase` | `Core\Http\View`, `Core\Http\Assets`, `Core\Http\SitemapBase` |
    | `Core\Api\*`, `Core\Cookie\*`, `Core\Html\*`, `Core\Request`, `Core\Response` | `Core\Http\Api\*`, `Core\Http\Cookie\*`, `Core\Http\Html\*`, `Core\Http\Request`, `Core\Http\Response` |
    | `Core\ComponentBase`, `Core\ControllerBase`, `Core\Controller\*`, `Core\Routing\*` | `Core\Http\ComponentBase`, `Core\Http\ControllerBase`, `Core\Http\Controller\*`, `Core\Http\Routing\*` |
    | `Core\Alert\Site\Alert` | `Core\Extensions\Alert\Alert` |
    | `Core\Console\*`, `Core\ConsoleBase` | `Core\Console\*`, `Core\Console\ConsoleBase` |
    | `Core\Cron\*`, `Core\Mail\*`, `Core\Models\*`, `Core\Telegram\*` | `Core\Cron\*`, `Core\Mail\*`, `Core\Models\*`, `Core\Telegram\*` |
    | `Core\DB\*`, `Core\DB` | `Core\DB\*`, `Core\DB\DB` |
    | `Core\Helpers\*`, `Core\Time`, `Core\TimeDiff` | `Core\Helpers\*`, `Core\Helpers\Time`, `Core\Helpers\TimeDiff` |
    | `Core\Logger\*`, `Core\Log` | `Core\Logger\*`, `Core\Logger\Log` |
    | `Core\Sms\*`, `Core\Sms` | `Core\Sms\*`, `Core\Sms\Sms` |
    | `Core\Wrapper\*` (DebugBar, Whoops), `Core\Profiler` | `Core\Debug\*`, `Core\Debug\Profiler` |
    | `Core\HasAdminParams` | `Core\Admin\HasAdminParams` |
    | `Core\Factory` | `Core\System\DI\Factory` |
    | `Core\File`, `Core\Image` | `Core\Media\File`, `Core\Media\Image` |
    | `Models\ModelSettings`, `Extensions\Content\Models\ModelContent` | `Core\Models\Settings`, `Core\Extensions\Content\Models\Content` |
    | `Admin\*`, `Auth\*`, `Extensions\*`, `Layout\*` | `Core\Admin\*`, `Core\Auth\*`, `Core\Extensions\*`, `Core\Layout\*` |

    Autoload пакета: `"Simflex\\Core\\": "src"`. Замена в коде сайта и расширений — по таблице.
- **Загрузка сайта — `Simflex\Core\Kernel`** (в 3.6 — `console.php`, `cron.php` и загрузчик в `index.php` сайта):
  точки входа создают ядро с корнем сайта — `new Kernel(dirname(__DIR__))->runHttp()`,
  `new Kernel(__DIR__)->runConsole()`. События `PreCoreInit`/`PostCoreInit` → `PrePageInit`/`PostPageInit`.
- **Глобальных констант `SF_*` нет:** `SF_ROOT_PATH`, `SF_PUBLIC_PATH`, `SF_CORE_ROOT_PATH` →
  `Container::getPaths()->getRoot()`, `getPublic()`, `getCore()` (`System\Paths`, принимают путь от корня);
  `SF_LOCATION`, `SF_LOCATION_*` → `Container::getLocation()`, перечисление `System\Location` (`Site`, `Admin`, `Api`,
  `Cli`). `src/constants.php` и `ide-stubs.php` удалены; `constants.php` сайту не нужен. В конфиге `$logPath`
  по умолчанию пустой (лог — `log/` сайта, `getLogPath()`), `$files` — только переопределённые файлы `provider/`.
- **Страница — объект в контейнере** (`Container::getPage()`), ядра в контейнере нет (`getCore()` удалён):

    | Было | Стало |
    |---|---|
    | `Core::init()`, `Core::getComponent()`, `Core::execute()`, `Page::init()` | `$page->init()`, `initRequest()`, `getComponent()`, `execute()` (`Http\Page`) |
    | `Page::content()`, `position()`, `meta()`, `metaJS()`, `moduleById()` | `$page->getContent()`, `getPosition()`, `getMeta()`, `getMetaJs()`, `getModuleById()`; в теме — переменная `$page` |
    | `Core::siteParam($key, ...)`, `Core::siteParam()`, `Admin\Core::siteParam($key)` | `System\Settings::get($key, ...)`, `Settings::getAll()` |
    | `Core::menu()`, `Core::menu('by_id')`, `Core::menu('by_link')`, `Core::menuCurItem()` | `Http\Menu::getTree()`, `getById()`, `getByLink()` (ключ — ссылка), `getCurrent()` |
    | `Page::css()`, `js()`, `jsInline()`, `addAsset()`, `metaCSS()` | `Http\PageAssets::css()`, `js()`, `jsInline()`, `add()`, `getCssHtml()` |
    | `Page::seo()`, `addMetaRaw()`, `title()`, `Page::$override`, `Page::$seoTitle` | `Http\PageSeo::seo(..., exactTitle:)`, `addMetaRaw()`, `getFullTitle()`, `getTitle()`, `getDescription()`, `getKeywords()` |
    | `Admin\Core::url()`, `root()`, `isAdminPath()`, `webVendorPath()` | `Admin\Page::url()`, `root()`, `isAdminPath()`, `webVendorPath()` (статические) |
    | `Admin\Core::path()`, `uri()`, `menu()`, `menuCurItem()`, `crumbs()`, `ajax()`, `$isAjax` | `Admin\Page::get()->getPath()`, `getUri()`, `getMenu()`, `getCurrentMenuItem()`, `getCrumbs()`, `isAjax()` |
    | `Admin\Page::css()`, `js()`, `coreCss()`, `coreJs()`, `meta()`, `content()`, `position()` | `Admin\Page::get()->css()`, `js()`, `coreCss()`, `coreJs()`, `getMeta()`, `getContent()`, `getPosition()` |

    Удалены `Core::error404()`, `isHttps()`, `httpProtocol()`, `getExtensions()`, `Page::module()`,
    `Page::$showAside`, `ExtensionBase::root()`, `link()`. `getMeta()` выводит и description, keywords;
    `Resolver::setMenuByLink()` → `setMenu()` (ключ — ссылка пункта).
- **Запрос только через `Request`:** ядро не читает `$_GET`, `$_POST`, `$_REQUEST`, `$_FILES`, `$_SERVER`, сессия —
  `System\Session`. `Request::get()`, `post()`, `request()`, `cookie()`, `file()` с ключом `0` возвращают параметр,
  а не все параметры. Раздел админки получает запрос в `$this->request` (`Admin\Handler`), поле админки читает
  отправленное значение через `getPosted()`, id записи — `getRecordId()`; подмена `$_POST` для групп параметров
  заменена на `Field::setPosted()`. `CliRequest` больше не заполняет `$_GET`/`$_POST`/`$_REQUEST`. Нормализовать
  данные перед сохранением — в `getInsertData()` / `getUpdateData()` раздела, а не правкой `$_POST`.
- **`FieldVirtualTable::$query`** — только `AQ` (`$queryCount`, `$binds` и SQL-строки удалены); `getPOST()` полей
  `FieldDate`, `FieldDateTime`, `FieldAlias` возвращают значение без экранирования (оно передаётся параметром запроса).
- **Сообщения — один класс `Extensions\Alert\Alert`** для сайта и админки (`Admin\Plugins\Alert\Alert` удалён,
  `Core\Alert\Site\Alert` перенесён): вёрстка и ключ сессии выбираются по окружению (`Container::getLocation()`),
  вывод сообщений админки — `Admin/theme/tpl/alert.tpl`. Раздел ошибок в админке — `error` (был `danger`), `has()`
  возвращает `bool`, `getHTML()` удаляет только выведенные сообщения.
- **Удалено поле `FieldCategorySelect`** (таблица `shared_category` не создавалась ни одной миграцией).
- **`Helpers\Time`:** методы в camelCase — `what_format()` → `detectFormat()`, `userfull()` → `userFull()`,
  `sub_times()` → `subTimes()`, `form_dates()` → `formDates()`; удалены `startTimer()`, `getExecTime()`, `getMonths()`,
  `$daysInMonth`. `unix()` возвращает `int`, форматирующие методы — `string`.
- **Транзакции:** `DB::transaction(callable)` вместо `transactionStart()`, `transactionCommit()`,
  `transactionRollback()`, `transactionEnd()`; адаптер реализует `Adapter::inTransaction()`. Сохранение записи
  раздела админки (с переопределениями `save()` наследников), удаление записи раздела (`deleteItem()`)
  и `CronRegistry::sync()` выполняются в транзакции.
- **Одна почта:** старый `Simflex\Core\Mail` (`Mail::create()->send()`, windows-1251, журнал `mail_log` без миграции)
  удалён, письма отправляет `Simflex\Core\Mail\Mailer` (`Mailer::get()->sendText()`, `sendPlain()`, `sendTemplate()`).
- Удалены `Simflex\Core\Path` (вместо `Path::dirToHref()` — `Assets::publish()`), заглушки
  `Core\Component\Stub\*`, умолчания `src/routes.php`, `src/events.php`, `src/services.php`: `ConfigBase::$files`
  по умолчанию указывает на `provider/*.php` сайта, отсутствующий файл — пустой список.

### Добавлено

- **Админка:** слот верхней части — расширение объявляет в `ExtensionConfig::$adminHeadSlots` классы, реализующие
  `Admin\HeadSlot` (`draw(): string`); их HTML выводится в `page-head` (десктоп, перед «На сайт») и в `topbar`
  (планшет и телефон, между логотипом и аватаром); `Admin\Page::drawHeadSlots()`.
- **Админка:** карточка записи (модальное окно с информацией) выводит строки «Создано» и «Изменено» из `COLUMN_TIME_CREATE` и `COLUMN_TIME_UPDATE` модели, если раздел не объявил эти колонки полями; в список и форму они не попадают.
- **Колонки `time_create` и `time_update`:** `Schema::createTable()` сам добавляет их в каждую новую таблицу; `Table::noTimestamps()`, `timestampsOnlyTimeCreate()` и `timestampsOnlyTimeUpdate()` — таблица без колонок или с одной. `ModelBase` заполняет их при `insert()`, `save()`, `update()`, `bulkUpdate()` и `upsert()`; имена колонок — константы `COLUMN_TIME_CREATE` и `COLUMN_TIME_UPDATE`, модель таблицы без колонки переопределяет константу в `null`. Явно заданное значение сохраняется.
- Компонент `Logo` рисует настоящие знаки бренда из `public/assets/<тема>/images/brand` (логотип, «Создано» с флагом, «На базе», тёмные варианты); у `logo-anim` по наведению знак сменяется подписью «Главная» (CSS, `prefers-reduced-motion` отключает смену); новые параметры `caption` и `homeText`. Знак-заглушка из трёх столбиков удалён. Адрес движка в подвале по умолчанию — `https://simflexcms.ru`.
- **Подвал сайта** — компонент `Layout\Components\Common\Footer` (`Footer::drawFooter()`): логотип, кнопка «Связаться
  с нами» (`data-modal="callback"`), телефон, почта, соцсети, колонки меню (`Tab` flat, размер s), вертикальная линия,
  нижняя строка («© компания год», `made-in`, `made-by`); адаптив hd / tablet / mobile по Figma `footer_market`
  (без каталога, ecom и иконок оплаты; на tablet и mobile колонки меню и линия скрыты, как в макете). Не переданные
  значения берутся из настроек (`phone`, `email`, `company`, `site_name`, `vk`, `tg`, `whats_app`). Нижний отступ —
  css-переменная `--footer-indent-bottom` (задаёт css сайта). Колонки меню — `Footer::getMenuColumns()`.
- **Меню: место вывода.** Колонка `menu.place` (`main` — основное меню, `footer` — подвал; константы
  `Models\Menu::PLACE_MAIN`, `PLACE_FOOTER`): корневые пункты подвала — заголовки колонок, вложенные — их ссылки.
  Модуль «Меню» получил параметр `place` (по умолчанию `main`: колонки подвала в шапке не выводятся), `Http\Menu`
  — методы `getRoots($place)` и `getChildren($pid)`, в разделе админки «Меню» — поле «Где выводится».
- Компонент `Common/HeaderBanner` (`drawHeaderBanner()`): строка над шапкой по `Promo/Header/static` - текст, кнопка
  и закрытие; закрытие запоминается в `localStorage` (с `try/catch`, ключ меняется вместе с содержимым строки).
- Компонент `Common/Header` (`drawHeader()`, `drawNav()`, `getMenuItems()`): шапка по `header_market` без каталога,
  поиска, меню пользователя и города - `top` (логотип), `bottom` (слот `geo`, пункты `Tab`/`DropdownTab`, соцсети,
  контакты, кнопка с `data-modal`), `line`; закреплённая копия `header--fixed` появляется при прокрутке без сдвига
  вёрстки (`prefers-reduced-motion`); на tablet и mobile - бургер вместо `bottom`.
- Компонент `Common/MobileMenu` (`drawMobileMenu()`): мобильное меню `role="dialog"` с ловушкой фокуса, `Esc`,
  блокировкой прокрутки, возвратом фокуса и подменю; слот `geo`.
- Компонент `Common/Banner` (`drawBanner()`): баннер-слайдер первого экрана по `Promo/Page/main` - слайды (картинка,
  заголовок, описание, кнопка), стрелки, `StepIndicator`; `script.js` без библиотек: свайп, клавиши, автопрокрутка с паузой
  (наведение, фокус, `prefers-reduced-motion`), `aria-disabled` на крайних стрелках, один слайд - без стрелок и шагов.
- Компонент `Common/Benefit` (`drawBenefit()`, `drawBenefitList()`): преимущество по `Base/benefit` - размеры `s|m|l`,
  `type` (иконка или число), `layout`, `align`, `card`, ссылка, бейдж; разметка `ul/li`.
- Глобальные стили (`Layout/assetsGlobal/styles`) по токенам Figma: переменные `--state-disabled-*`, `--state-clear-*`,
  `--color-text-icon-*`, `--backdrop-fade-*`, оттенки и новые сервисы `--socials-*`, `--delivery-*`, тени
  `--shadow-gray-*` и `--shadow-primary-*`, скругления `--radius-ui-*` и `--radius-blocks` (режим на `:root` через
  `data-radius`), `--font-main`, `--font-mono`; sass-алиасы и миксины `ui-*`, `code`.
- Сверка UI `Components/UI` с Figma (старые css-классы сохранены): `Button` — `iconLeft`/`iconRight`, `load`
  (спиннер вместо содержимого, ширина сохраняется, `aria-busy`), `disabled` (у ссылки `aria-disabled` без `href`),
  `type` не дублируется; `Tab` и `DropdownTab` — стили `filled`/`soft` (названия Figma для `primary`/`secondary`),
  `active` (`aria-current`, `aria-selected`), `disabled`, вкладка только с иконкой, `DropdownTab` — шаблон disclosure
  (`aria-expanded`, `aria-controls`), открытие с клавиатуры, закрытие `Esc`; `Marker` — стили `main|gray|load|success|alert|error`,
  тема, `label` (`role="status"`); `Badge` — счётчик `99+`, бейдж только с иконкой; `Separator` — `decorative`;
  `Checkbox` — размер `l`, `partial` (`data-indeterminate`), `error`, `disabled`, `policyUrl`; у всех кольцо фокуса
  `:focus-visible` и `aria-disabled` как `:disabled`.
- `TextInput`: `kind` (`TextInputKind::Phone` — `type="tel"`, маска `+7 (999) 123-45-67`, счётчик цифр `0/11`, в форму
  уходят цифры; `Email` — проверка при потере фокуса), `error` (`aria-invalid`, `aria-describedby`), `value`
  (состояние `filled`), `counter` и `maxLength`, `disabled`, автоматический `id`.
- `AQ::groupBy()`, `having()`, `unionAll()`, `union()` — группировка и объединение запросов построителем;
  `AQ::insertInto($table, $columns)` — `INSERT INTO ... SELECT` выборкой построителя.
- `FieldVirtualTable::$query` — запрос `AQ`: количество строк считается по нему же.
- `System\Paths` и `System\Location` — пути на диске и окружение (`Container::getPaths()`, `getLocation()`).
- `Request::create()` — запрос из данных (тесты, внутренние запросы); `Request::server()`, `getUri()`, `getIp()`,
  `getUserAgent()`.
- `ModelBase::upsert($data, $update)` — `INSERT ... ON DUPLICATE KEY UPDATE` одним запросом (переключатель привилегий).
- `DB::insert($table, $rows)` — вставка строк в таблицу без модели одним запросом (пара к `DB::delete()`),
  `DB::hasTable()`; `ModelBase::bulkUpdate()` принимает выражения `Expr` (`NOW()` и т.п.).
- Модели `Models\SmsLog`, `SmsDriver`, `AdminWidget`, `UserPrivilege`: `Sms`, виджеты админки и переключатель
  привилегий работают через ORM.
- **Разделы админки в коде.** `\Simflex\Core\Admin\Handler` — раздел (`content()`), `\Simflex\Core\Admin\Table\Table` —
  табличный раздел. Таблица объявляется в самом классе: `protected static string $model` (обязательно),
  `getFields()`, `getParams()`, `$defaultOrderBy`, `$defaultOrderDesc`, `$privilegeAdd/Edit/Delete`, `$perPage`;
  поведение — методы того же класса. Реестр разделов — `Admin/handlers.php` ядра и приложения.
- `FieldDefinition` с параметрами поля именованными аргументами, `ParamDefinition`, `ParamGroup`;
  пресеты полей `IdField`, `ActiveField`, `NppField`, `ParentField`, `ForeignKeyField`.
- Разделы без таблицы: «Привилегии» (список и переключатель), «Аккаунт», страница группы меню с виджетами
  (`Handlers\Group`).
- Разделы «Привилегии ролей» и «Персональные привилегии» (только для разработчика).
- **Расширения объявляют свои сущности:** `ExtensionConfig` — компоненты (`$components`), модули (`$modules`),
  разделы админки (`$adminHandlers`), задачи cron (`getCronJobs()`), привилегии (`getPrivileges()`), пункты меню админки
  (`getAdminMenu()`); `ExtensionConfig::getAll()` — загруженные расширения в порядке `loadOrder`. Ядро объединяет их
  с объявлениями сайта, сайт главнее: его наследник заменяет класс расширения, задача с тем же ключом — задачу.
- Маршруты, сервисы, события и консольные команды расширений (`$routes`, `$services`, `$events`, `$commands`
  `ExtensionConfig`) подключаются: `ConfigBase::getRoutes()`, `getServices()`, `getEvents()`, `getCommands()`
  объединяют их с `provider/*.php` сайта; маршрут, команда и сервис сайта с тем же именем главнее, слушатели
  одного события складываются. Конфиг сайта больше не собирает их сам (в шаблоне убраны `loadExtensions()`,
  `loadFiles()` и кэш `cache/*.php`, установщик пакетов кэш не чистит).
- Установщик пакетов копирует миграции пакета в сайт следующими свободными номерами сайта и не дублирует уже
  скопированные (`PackageInstaller::copyMigrations()`).
- `Menu::add(..., parent:, before:)`, `remove()`, `setHandler()` — свой обработчик пункта меню ядра;
  `AdminModules` с привязкой модулей к разделам (`sections`).
- `\Simflex\Core\System\CodeRegistry` — общий базовый класс реестров в коде (`Privilege`, `Menu`, `AdminModules`).
- Поля выбора из реестров (привилегия, компонент, модуль, задача cron, шаблон страницы) — выпадающий список с поиском,
  как у внешнего ключа.
- `\Simflex\Core\Http\View` — вывод шаблона в строку; HTML полей админки вынесен в `Admin/Fields/tpl/*.tpl`.
- `\Simflex\Core\Http\Assets` — публикация статики ядра; `asset()` добавляет к адресу версию файла (`?v=mtime`).
- `env()`, `asset()`, `getSimflexVersion()` — в `src/functions.php` ядра (composer `autoload.files`).
- ORM: `AQ::fetchColumn()`, `AQ::getBinds()`, псевдоним таблицы в `join()`/`leftJoin()` (`alias:`),
  `ModelSettings::values()`, модели `Log`, `Seo`, `UserPrivilegePersonal`.
- Миграции: `$s->seed()` для начальных данных; `./sf migrate/create` нумерует миграции по порядку.
- `./sf layout/generate` печатает код полей компонентов страницы для `provider/templates.php`.
- Транслитерация алиасов по-русски (`я` → `ya`, `ж` → `zh`).
- `AGENTS.md` — правила работы с кодом ядра для агентов (комментарии на русском, геттеры с `get`, и др.).
- `ide-stubs.php` — подсказки IDE.
- `FieldDefinition` — аргумент `params`: параметры типа поля (`struct` у `FieldTable`, таблицы `FieldMultiKey`
  и `FieldRelation`, формат `FieldDouble`, `subquery` у `FieldVirtual`), попадают в `params['main']` поля.
- Пресеты полей `MultiKeyField` (связи «многие ко многим», `relationKey`, `parentKey`) и `PriceField` (цена
  с разделителем разрядов).
- `Table::$uploadDir`, `$uploadImageExtensions`, `$uploadFileExtensions` — каталог и белый список загрузки файлов
  полей-таблиц; `FieldVirtualTable::$binds` — параметры запросов строк; `FieldMultiKey::getValues()` (с поиском
  и лимитом), `getRelationKey()`.
- `DB::delete()` — удаление строк таблицы без модели (таблицы связей, кэши) по условию `Where`, пустое условие —
  исключение.
- **Форма «Связаться с нами» и окно (UI 4.0, `Layout/Components/Common`).**
  - `Common/Modal` (`Layout::drawModal()`, `ModalSize`, `ModalTheme`): окно `role="dialog"` с `aria-modal`, ловушкой
    фокуса, `Esc`, закрытием по подложке и кнопке, блокировкой прокрутки, `inert` для фона и возвратом фокуса.
    Открывается кнопкой с `data-modal="<id>"` или `window.SimflexModal.open(id)`; на tablet и mobile — шторка снизу.
  - `Common/Form/Callback` (`Layout::drawCallback()`, `CallbackLayout` `grid|stack`, `CallbackState`
    `default|error|sending`, `CallbackTheme`): поля имени, телефона, почты, комментария (счётчик 0/300), согласие
    и кнопка; клиентская проверка, фокус на первое поле с ошибкой, `aria-invalid`; отправка `fetch` на `action`
    (по умолчанию `/form/callback`), ответ `{success, errors, message}`, результат встаёт на место формы.
  - `Common/Form/Result` (`Layout::drawResult()`, `ResultStyle` `success|error`, `ResultType`
    `horizontal|vertical`): маркер, заголовок, текст, кнопка; `role="status"` / `role="alert"`.
  - `Extensions\Form\FormGuard`: защита формы от ботов без внешних сервисов (поле-ловушка и подписанный токен
    с временем показа формы).

### Изменено

- Сверка главной с Figma (`pf/ph/pt/pm-index`): база mobile-размеров `vwm()` — 414 (ширина макета `pm-*`), было 375;
  шапка `bottom` 52 (пункты 40, отступ снизу 8), контакты шапки — `Contact` `filled` размера `xs` (`xs` теперь bold);
  `HeaderBanner`: текст слева, белая кнопка справа, на tablet и mobile кнопки нет; `Banner`: шаги высотой 16, текст
  `700/700/480/302`, описание на tablet и mobile 16, стрелки 48 × 48 и без них на tablet и mobile; `Callback`:
  комментарий на 2 строки (поле 96); `Modal`: кнопка закрытия 48 × 48, шапка шторки на tablet и mobile (кнопка
  в шапке 66 с линией); `MobileMenu`: шапка и линия с отступом 8, кнопка закрытия 48, контакты по центру;
  `Footer`: зазор `contact-us` на tablet и mobile 32.

- `Badge`: цвета `primary`, `secondary`, `accent`, `gray`, `gradient-light` и капсульный радиус `xs`, `s` приведены к Figma; `Tab`,
  `DropdownTab` размер `xs` — высота 32, иконки 24; `Marker` размер `l` — радиус 12; состояние `loading` у `Button`
  сохраняет ширину (`visibility` вместо `display: none`); `Marker` по умолчанию рисует иконку `check` (было `true`).
- `--bg-gradient` и `--uniq-red` приведены к Figma; миксин `hero`: 200px (на tablet и mobile 120px) вместо 340px и 200px.
- `Str::sizeToStr()` — размер с пробелом («12 кб»), для отсутствующего файла — «0 б»; поля `FieldFile`,
  `FieldImage` показывают размер через него.
- Запросы к базе в ядре — через модели и `AQ` (страница сайта, меню, SEO, модули, виджеты и вход в админку,
  поля-связи, привилегии пользователя, `Sms`, списки страниц `Content`); прямой SQL остался только в слое ORM
  (`DB`, `AQ`, `Where`, `ModelBase`, `Schema`).
- `ConsoleBase::toBackground()` запускает команду через `sf` сайта.
- Список раздела, количество и карточка записи собираются через `AQ`: значения фильтров передаются параметрами
  запроса, внешние ключи присоединяются `JOIN` с псевдонимом, ограничения по привилегиям — `Table::getScope()`.
- Запись раздела сохраняется через модель (`insert()`, `update()`, `bulkUpdate()`): срабатывают хуки
  и события модели; простые действия списка (переключатель, порядок, копирование, удаление) — тоже через модель.
- Сортировка и страницы списка: `changeSorting()`, `getSortColumn()`, `isSortDesc()` поверх сессии, `Pagination`.
- Настройки сайта читаются через модель (`ModelSettings::values()`).
- Правая колонка формы группирует поля без группы по `group_name`, как левая; подсказка поля (`help`)
  показывается и в шапке списка.
- Значения по умолчанию «Показывать заголовок» и «Выводить обёртку» модуля в форме — как у модуля (выключено).
- Тема админки очищена от неиспользуемых библиотек (старая тема conquer, дубль TinyMCE, jstree, остатки TinyMCE 3,
  шрифты FontAwesome/Simple-Line-Icons), `theme/new` выпрямлена в `theme/{css,js,img}`.
- Комментарии в коде — на русском.
- `FieldMultiKey`, `FieldRelation`, поиск для фильтров (`Table::searchMultiKey()`, `searchInt()`) и фильтр списка
  по `FieldMultiKey` — запросы через `AQ`, значения параметрами, имена — `DB::wrapName()`.
- Форма выводит пустую (NULL) колонку и поле без колонки пустой строкой (`Table::formFieldInput()`, шаблоны полей).
- `FieldDouble` без параметров формата выводит значение с точкой и пробелами между разрядами в списке.
- Стили компонентов `Layout/Components`: размеры и отступы через `spacing`/`vw*()`, границы через `border-w`, радиусы
  через токены `--radius-*` или `border-r`, переходы через `transition` (правила — `styles-rules.md` в `simflex-agents`).
- **Несовместимо:** значения полей в списке и карточке записи админки больше не пропускают теги (`<br>`, `<b>`,
  `<i>`, `<strong>`, `<em>`, `<span>`) и показываются текстом: `Field::show()`/`showDetail()` экранируют значение
  (главная колонка `name`, обычные ячейки, имя файла, метки `FieldMultiKey` и `FieldEnum`; подставляемые в `text`/`href`
  `FieldVirtual` значения строки). Раньше теги проходили вместе с атрибутами (stored XSS через название записи).
  Разметку в ячейке отдаёт только переопределённый `Table::showCell()` раздела (его результат не экранируется), шаблоны
  `text`/`href` у `FieldVirtual` — разработчика, не экранируются.

### Удалено

- Раздел «Меню» админки, разделы «Структура», «Компоненты», «Модули» (справочник), «Шаблоны страниц»
  и их параметры — всё это теперь в коде.
- `FieldTypeSelect`, `FieldTableSelect`, `typeLabel()`/`typeParams()` полей, `TableDefinition`, `FieldParams`.
- Старая вёрстка админки: `Admin/theme/css/styles.css`, `theme/js/app.js`, `theme/js/extra.js`, отдельные иконки
  `theme/img/icons/*` и `svg-defs.svg`, `theme/img/logo.svg`, `user.jpg`; jQuery (CDN `cdn.sn9.ru`), simplebar,
  `window.sfAdminUrl`. Классы старой вёрстки (`Btn*`, `form-control*`, `table__body-item-*`, `modal-point`,
  `row-tip`, `list1`) больше не стилизуются: шаблоны и скрипты расширений переводятся на компоненты Layout
  (`Button`, `TextInput`, `Dropdown`, `Common/Modal`, `Tooltip`) и `window.sfAdmin` (`request`, `confirm`, `toast`).

### Исправлено

- `Str::toUnderscore()` терял слово из одной буквы: свойство модели `aRecords` читало колонку `records`
  вместо `a_records`.
- `Schema::table()` для существующей таблицы не добавлял новые ограничения и индексы (`addConstraint()`,
  `addIndex()`): в `ALTER TABLE` попадали только колонки.
- Список админки с JOIN: после сохранения (`?save_id=`) запрос падал с «Column … in order clause is ambiguous» —
  `Table::getListOrder()` теперь указывает колонку сортировки с именем таблицы (вычисляемые поля — по псевдониму).
- В режиме разработчика исключение консольной команды (`./sf`) не выводилось: Whoops в консоли печатает его текстом
  (`PlainTextHandler`), а не страницей.
- Выпадающий список полей админки (`Field::dropdown()`: `FieldEnum` и др.) показывал «—» вместо выбранного значения,
  пока не отработает скрипт админки: подпись выбранного пункта выводится сразу в разметке.
- `Response::redirectNow()` не отправлял заголовки (ответ 200 без `Location`), а `redirect()` не ставил код 302 —
  редирект не срабатывал.
- `Content::getChildren()` возвращал каждую страницу дважды; поиск по параметрам (`?search[]=`) и порядковый номер
  новой записи (`FieldNPP` с фильтрами раздела) подставляли значения в SQL — теперь параметрами запроса.
- Поля `FieldDate`, `FieldDateTime`, `FieldAlias` экранировали значение, которое затем ещё раз передавалось
  параметром: кавычка сохранялась с обратной косой чертой.
- Description и keywords страницы не выводились: тема читала `Page::$override` (всегда пустой), а заголовок из
  блока «Мета» страницы (`meta_title`) не применялся.
- Ajax-запрос модуля (`sf_module_id`) не возвращал HTML модуля.
- Маршрут по меню сайта: базовым путём компонента считался весь путь запроса, а не ссылка пункта меню; путь
  без пункта с компонентом падал с `TypeError` вместо маршрута по умолчанию.
- `Mail::setBodyFromTemplate()`: текстовая версия письма не очищалась от тегов (регулярные выражения без
  разделителей).
- Транспорт `PhpMailer`: порт из конфига `mail.port` не применялся; без `mail.username` отправка шла с авторизацией
  и пустым отправителем.
- `ActionMatcher`: действия контроллера с HTTP-методом (`#[Action('/x', 'post')]`) не срабатывали (метод запроса
  в верхнем регистре); у контроллера на маршруте `/` путь действия терял первый символ; переменные пути
  неудачного сопоставления оставались в следующем.
- Загрузка файлов админки: `upload_file` принимала любые файлы (в том числе `.php`), `upload_img` брала путь
  из запроса без проверки, обе — без проверки прав. Теперь нужно право добавлять или менять записи раздела,
  путь — без `..`, расширения `upload_file` — белый список раздела; `File::loadPost()` не сохраняет исполняемые
  файлы (`File::FORBIDDEN_EXTENSIONS`).
- Пустой экран при ошибке сохранения формы.
- Окно «Информация» строки показывало главную страницу; кнопки строки показывались без прав.
- Выпадающий список с поиском не сбрасывал введённый текст без выбора — форма не сохранялась без ошибки.
- Сохранение формы модуля без изменений добавляло заголовок и обёртку и ломало хлебные крошки админки.
- Сохранение модуля до загрузки его полей по ajax падало на отсутствующем поле.
- Раздел «Роли» у не-разработчика падал на подзапросе к `user_role`.
- Мобильная кнопка «Удалить» строки открывала форму вместо удаления.
- Копирование записи вставляло значения в SQL без экранирования; кавычка в фильтре списка ломала запрос.
- `AQ`: параметры дополнительных условий `ON` у `JOIN` не передавались в запрос.
- `FieldMultiKey` падал в форме новой записи; подписи связей в списке брались из общего на все поля буфера —
  второе поле раздела показывало связи первого.
- `FieldRelation`: пары связей новой записи записывались дважды, форма падала без id записи в запросе, при
  сохранении удалялись пары только в одном направлении.
- `FieldVirtualTable`: сортировка изображений `img_json` булевым компаратором, неверное значение по умолчанию.
- Шаблоны полей `input`, `textarea`, `input-hidden`, `color` и `FieldTable` падали на NULL.
- Загрузка файлов в разделе «Страницы» принимала любой файл (в том числе `.php`) с исходным именем и без проверки
  прав.

### Переход с 3.6

1. PHP 8.4, расширение `mbstring`; корень веб-сервера — `public/`.
2. Описания таблиц из `struct_*` — в классы разделов `App\Admin\Handlers\*` (`extends \Simflex\Core\Admin\Table\Table`,
   `$model`, `getFields()`), классы — в `Admin/handlers.php` сайта.
3. Пункты `admin_menu` — в `App\Admin\Menu` (`static::add(new MenuItem(...))`), конфиг `adminMenuClass`.
4. Компоненты и модули — в `provider/components.php` и `provider/modules.php`; параметры модулей — `adminParams()`.
5. Привилегии проекта — в наследнике `\Simflex\Core\System\Privilege` (конфиг `privilegeClass`); в ролях и меню —
   имя привилегии вместо id.
6. Шаблоны страниц — в `provider/templates.php`, задачи cron — в `provider/cron.php`.
7. Начальные данные сидеров — в `$s->seed()` миграций.
8. Вывод компонентов, модулей и полей — `return $this->render(...)` вместо `echo`/`include`.
9. Имена классов ядра — `Simflex\Core\…` по таблице «Namespace ядра»; точки входа — `new Kernel(<корень>)->runHttp()`
   и `->runConsole()`, без `constants.php`; `SF_*` — `Container::getPaths()`, `Container::getLocation()`.
10. Тема: `Page::meta()`, `content()`, `metaJS()` → `$page->getMeta()`, `getContent()`, `getMetaJs()`.
11. `$_GET`, `$_POST`, `$_REQUEST`, `$_SERVER`, `$_FILES` → `Request` (`Container::getRequest()`, в разделах админки —
    `$this->request`), `$_SESSION` → `System\Session`; прямой SQL — модели и `AQ`.

Подробнее — документация (`simflex-docs`): «Как устроен сайт», «Создание таблиц», «Навигация», «Привилегии»,
«Модели и запросы (ORM)», «Новый раздел в админке», «Подмена обработчика раздела ядра».
