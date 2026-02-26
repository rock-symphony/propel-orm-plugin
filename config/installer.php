<?php

$this->installDir(__DIR__.'/skeleton');
if (method_exists($this, 'enablePlugin')) {
    $this->enablePlugin('propelOrmPlugin');
}
$this->reloadTasks();
