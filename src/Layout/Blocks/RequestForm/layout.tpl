<?php
/** @var array $data */

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
?>
<section class="<?= $esc(trim('page-section request-form ' . $data['className'])) ?>" <?= buildAttrs($data['attributes']) ?>>
    <div class="request-form__container">
        <div class="request-form__body">
            <?php if ($data['title'] !== '' || $data['text'] !== ''): ?>
                <div class="request-form__head">
                    <?php if ($data['title'] !== ''): ?>
                        <h2 class="request-form__title"><?= $esc($data['title']) ?></h2>
                    <?php endif; ?>
                    <?php if ($data['text'] !== ''): ?>
                        <p class="request-form__text"><?= $esc($data['text']) ?></p>
                    <?php endif; ?>
                </div>
            <?php endif; ?>
            <?= $data['form'] ?>
        </div>
        <?php if ($data['image'] !== ''): ?>
            <div class="request-form__image"><img src="<?= $esc($data['image']) ?>" alt="" loading="lazy"></div>
        <?php endif; ?>
    </div>
</section>
