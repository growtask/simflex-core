<div id="admin-filter">
    <form id="admin-filter-form" method="post" action="<?= \Simflex\Core\Admin\Page::get()->getPath() ?>">
        <input type="hidden" name="<?= \Simflex\Core\Http\Csrf::FIELD ?>" value="<?= \Simflex\Core\Http\Csrf::token() ?>"/>
        <table>
            <tr>
                <td>
                    <?php foreach ($this->fields as $field): ?>
                        <?= $this->filterField($field) ?>
                    <?php endforeach ?>
                </td>
            </tr>
        </table>
    </form>
</div>
