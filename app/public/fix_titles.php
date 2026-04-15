<?php
define('WP_USE_THEMES', false);
require_once('wp-load.php');

// Fix Game Titles
$games = get_posts(array('post_type' => 'game', 'posts_per_page' => -1));
foreach($games as $g) {
    if (stripos($g->post_title, 'Neon Shadows') !== false) {
        wp_update_post(array('ID' => $g->ID, 'post_title' => 'Проект: Неоновые тени', 'post_excerpt' => 'Киберпанк-платформер с захватывающим сюжетом.'));
    }
    if (stripos($g->post_title, 'Cyber Pulse') !== false) {
        wp_update_post(array('ID' => $g->ID, 'post_title' => 'Кибер Пульс', 'post_excerpt' => 'Ритм-игра в неоновом мире.'));
    }
}

// Fix Service Titles
$services = get_posts(array('post_type' => 'pills_service', 'posts_per_page' => -1));
foreach($services as $s) {
    if (stripos($s->post_title, 'Turnkey') !== false) {
        wp_update_post(array('ID' => $s->ID, 'post_title' => 'Разработка под ключ', 'post_excerpt' => 'Полный цикл создания игры от идеи до релиза.'));
    }
    if (stripos($s->post_title, 'Art') !== false) {
        wp_update_post(array('ID' => $s->ID, 'post_title' => 'Арт и Анимация', 'post_excerpt' => 'Создание персонажей, окружения и спецэффектов.'));
    }
}

// Fix Interior Studios Page
$interior_page = get_page_by_title('Interior Studios');
if ($interior_page) {
    wp_update_post(array('ID' => $interior_page->ID, 'post_title' => 'Интерьерные студии'));
}

// Ensure Menu is RU
// (Manual browser check is better for menu but this covers titles)
echo "Titles updated successfully.";
