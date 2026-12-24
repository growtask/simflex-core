<?php

/**
 * Демо BasePlayerAudio: размеры, с обложкой и без, без названия и времени, стиль волны (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Base\BasePlayer\BasePlayerAudio\Layout as BasePlayerAudio;
use Simflex\Core\Layout\Components\Base\BasePlayer\BasePlayerAudio\BasePlayerAudioSize;
use Simflex\Core\Layout\Components\Base\BasePlayer\BasePlayerAudio\BasePlayerAudioTheme;
use Simflex\Core\Layout\Components\Base\BasePlayer\BasePlayerWave\BasePlayerWaveStyle;

$audioTheme = BasePlayerAudioTheme::from($theme);
// тишина 3 секунды (WAV, 8 кГц, 8 бит): плеер в витрине работает без внешних файлов
$silence = 'data:audio/wav;base64,' . base64_encode('RIFF' . pack('V', 36 + 24000) . 'WAVEfmt ' . pack('VvvVVvv', 16, 1, 1, 8000, 8000, 1, 8)
    . 'data' . pack('V', 24000) . str_repeat(chr(128), 24000));
$cover = asset('images/banner/main.webp');

?>
<?php foreach (BasePlayerAudioSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row" style="align-items:flex-start">
        <div style="width:560px"><?= BasePlayerAudio::drawBasePlayerAudio($silence, 'Название трека', 'Исполнитель', $cover, 'Обложка', duration: 3, size: $size, theme: $audioTheme) ?></div>
        <div style="width:420px"><?= BasePlayerAudio::drawBasePlayerAudio($silence, 'Голосовое сообщение', duration: 3, size: $size, wave: BasePlayerWaveStyle::Primary, theme: $audioTheme) ?></div>
        <div style="width:320px"><?= BasePlayerAudio::drawBasePlayerAudio($silence, size: $size, theme: $audioTheme, time: false) ?></div>
    </div>
<?php endforeach; ?>
