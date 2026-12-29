<?php
/** @var array $data */

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
?>
<section class="<?= $esc(trim('page-section mailing-form ' . $data['className'])) ?>" <?= buildAttrs($data['attributes']) ?>>
    <div class="mailing-form__container">
        <div class="mailing-form__head">
            <?php if ($data['title'] !== ''): ?>
                <h2 class="mailing-form__title"><?= $esc($data['title']) ?></h2>
            <?php endif; ?>
            <?php if ($data['text'] !== ''): ?>
                <p class="mailing-form__text"><?= $esc($data['text']) ?></p>
            <?php endif; ?>
        </div>
        <?= $data['form'] ?>
    </div>
</section>
