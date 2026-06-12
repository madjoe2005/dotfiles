// ===== Особисті overrides поверх arkenfox =====
// Після зміни цього файлу запусти ./updater.sh -s -d, щоб він влився в user.js

// Мова
user_pref("intl.accept_languages", "uk-UA, uk, en-US, en");

// Дозволяємо WebGL (потрібен для багатьох сайтів)
user_pref("webgl.disabled", false);

// Дозволяємо autoplay для відео (закоментуй якщо не треба)
// user_pref("media.autoplay.default", 0);

// НЕ чистити куки/сесії/історію при закритті + відновлювати вкладки.
// Увага: старі назви privacy.clearOnShutdown.* Firefox 128+ ігнорує,
// працюють лише _v2 (тому старі прибрані).
user_pref("privacy.clearOnShutdown_v2.cookiesAndStorage", false);
user_pref("privacy.clearOnShutdown_v2.browsingHistoryAndDownloads", false);
user_pref("browser.startup.page", 3);

// Апаратне декодування відео VAAPI (Intel UHD 620 — менше гріється на YouTube)
user_pref("media.ffmpeg.vaapi.enabled", true);

// Дозволяємо збереження паролів (якщо не використовуєш менеджер паролів)
// user_pref("signon.rememberSignons", false);

// Smooth scrolling
user_pref("general.smoothScroll", true);
