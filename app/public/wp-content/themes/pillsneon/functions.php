<?php
/**
 * Функции и определения темы PillsNeon
 * Только основной функционал согласно заданию.
 */

if ( ! function_exists( 'pillsneon_setup' ) ) :
    function pillsneon_setup() {
        // Поддержка темы
        add_theme_support( 'title-tag' );
        add_theme_support( 'post-thumbnails' );
        add_theme_support( 'html5', array( 'search-form', 'comment-form', 'comment-list', 'gallery', 'caption' ) );

        // Регистрация меню
        register_nav_menus( array(
            'primary' => 'Основное меню',
            'footer'  => 'Меню в футере',
        ) );
    }
endif;
add_action( 'after_setup_theme', 'pillsneon_setup' );

/**
 * Подключение скриптов и стилей
 */
function pillsneon_scripts() {
    // Обновленный шрифт с поддержкой кириллицы
    wp_enqueue_style( 'pillsneon-fonts', 'https://fonts.googleapis.com/css2?family=Exo+2:wght@400;600;800&display=swap&subset=cyrillic', array(), null );
    wp_enqueue_style( 'font-awesome', 'https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css', array(), '6.5.1' );
    wp_enqueue_style( 'flatpickr-css', 'https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css', array(), '4.6.13' );
    wp_enqueue_style( 'pillsneon-style', get_stylesheet_uri(), array(), '1.1.2' );
    
    wp_enqueue_script( 'flatpickr-js', 'https://cdn.jsdelivr.net/npm/flatpickr', array(), '4.6.13', true );
    wp_enqueue_script( 'flatpickr-ru', 'https://npmcdn.com/flatpickr/dist/l10n/ru.js', array('flatpickr-js'), '4.6.13', true );
    wp_enqueue_script( 'pillsneon-scripts', get_template_directory_uri() . '/js/main.js', array('flatpickr-js'), '1.1.2', true );
}
add_action( 'wp_enqueue_scripts', 'pillsneon_scripts' );

/**
 * Регистрация произвольных типов записей (Игры и Услуги)
 */
function pillsneon_register_post_types() {
    register_post_type( 'game', array(
        'labels'      => array(
            'name'          => 'Игры',
            'singular_name' => 'Игра',
            'add_new'       => 'Добавить игру',
            'add_new_item'  => 'Добавить новую игру',
            'edit_item'     => 'Редактировать игру',
        ),
        'public'      => true,
        'has_archive' => true,
        'menu_icon'   => 'dashicons-games',
        'supports'    => array( 'title', 'editor', 'thumbnail', 'excerpt' ),
        'show_in_rest' => true,
    ) );

    register_post_type( 'pills_service', array(
        'labels'      => array(
            'name'          => 'Услуги',
            'singular_name' => 'Услуга',
            'add_new'       => 'Добавить услугу',
            'add_new_item'  => 'Добавить новую услугу',
            'edit_item'     => 'Редактировать услугу',
        ),
        'public'      => true,
        'has_archive' => true,
        'menu_icon'   => 'dashicons-star-filled',
        'supports'    => array( 'title', 'editor', 'thumbnail', 'excerpt' ),
        'show_in_rest' => true,
    ) );
}
add_action( 'init', 'pillsneon_register_post_types' );

/**
 * Регистрация таксономии для услуг
 */
function pillsneon_register_taxonomies() {
    register_taxonomy( 'service_cat', 'pills_service', array(
        'label'        => 'Категории услуг',
        'rewrite'      => array( 'slug' => 'service-category' ),
        'hierarchical' => true,
        'show_in_rest' => true,
    ) );
}
add_action( 'init', 'pillsneon_register_taxonomies' );

/**
 * Регистрация настроек в Customizer
 */
function pillsneon_customize_register( $wp_customize ) {
    $wp_customize->add_section( 'pillsneon_contact_section', array(
        'title'    => 'Контактная информация',
        'priority' => 30,
    ) );

    $wp_customize->add_setting( 'pillsneon_phone', array( 'default' => '+7 (123) 456-78-90' ) );
    $wp_customize->add_control( 'pillsneon_phone', array( 'label' => 'Телефон', 'section' => 'pillsneon_contact_section', 'type' => 'text' ) );

    $wp_customize->add_setting( 'pillsneon_email', array( 'default' => 'hello@pilldevstudio.com' ) );
    $wp_customize->add_control( 'pillsneon_email', array( 'label' => 'Email', 'section' => 'pillsneon_contact_section', 'type' => 'email' ) );

    // Новое поле: Адрес
    $wp_customize->add_setting( 'pillsneon_address', array( 'default' => 'г. Москва, ул. Пушкина, дом Колотушкина' ) );
    $wp_customize->add_control( 'pillsneon_address', array( 'label' => 'Адрес', 'section' => 'pillsneon_contact_section', 'type' => 'text' ) );

    $wp_customize->add_setting( 'pillsneon_legal', array( 'default' => 'PillDevStudio, ОГРН 1234567890, ИНН 0987654321' ) );
    $wp_customize->add_control( 'pillsneon_legal', array( 'label' => 'Реквизиты компании', 'section' => 'pillsneon_contact_section', 'type' => 'textarea' ) );

    // Социальные сети
    $wp_customize->add_section( 'pillsneon_social_section', array( 'title' => 'Социальные сети', 'priority' => 31 ) );
    foreach(array('vk' => 'VK', 'tg' => 'Telegram', 'steam' => 'Steam', 'itch' => 'Itch.io') as $key => $label) {
        $wp_customize->add_setting( 'pillsneon_social_' . $key, array( 'default' => '#' ) );
        $wp_customize->add_control( 'pillsneon_social_' . $key, array( 'label' => $label, 'section' => 'pillsneon_social_section', 'type' => 'url' ) );
    }
}
add_action( 'customize_register', 'pillsneon_customize_register' );

/**
 * Обработка формы сотрудничества
 */
function pillsneon_handle_collaboration() {
    if ( isset($_POST['action']) && $_POST['action'] == 'pillsneon_collab_request' ) {
        if ( ! isset($_POST['pillsneon_nonce']) || ! wp_verify_nonce($_POST['pillsneon_nonce'], 'pillsneon_collab_nonce') ) {
            wp_die('Ошибка безопасности');
        }

        $type     = sanitize_text_field($_POST['pills_type']);
        $name     = sanitize_text_field($_POST['pills_name']);
        $phone    = sanitize_text_field($_POST['pills_phone']);
        $email    = sanitize_email($_POST['pills_email']);
        $date     = sanitize_text_field($_POST['pills_date']);

        $to      = get_theme_mod('pillsneon_email', get_option('admin_email'));
        $subject = 'Запрос на сотрудничество: ' . $type;
        $message = "Получен новый запрос:\n\nТип: $type\nОт кого: $name\nТелефон: $phone\nEmail: $email\nДата старта: $date\n";
        $headers = array('Content-Type: text/plain; charset=UTF-8');

        wp_mail($to, $subject, $message, $headers);
        wp_redirect(add_query_arg('status', 'success', home_url('/')));
        exit;
    }
}
add_action( 'admin_post_pillsneon_collab_request', 'pillsneon_handle_collaboration' );
add_action( 'admin_post_nopriv_pillsneon_collab_request', 'pillsneon_handle_collaboration' );
