<!DOCTYPE html>
<html <?php language_attributes(); ?>>
<head>
    <meta charset="<?php bloginfo( 'charset' ); ?>">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="profile" href="https://gmpg.org/xfn/11">
    <?php wp_head(); ?>
    <script>
        (function() {
            const theme = localStorage.getItem('theme') || (window.matchMedia('(prefers-color-scheme: light)').matches ? 'light' : 'dark');
            document.documentElement.setAttribute('data-theme', theme);
        })();
    </script>
</head>

<body <?php body_class(); ?>>
<?php wp_body_open(); ?>

<header id="masthead" class="site-header">
    <div class="container header-container">
        <!-- Логотип -->
        <div class="site-branding">
            <a href="<?php echo esc_url( home_url( '/' ) ); ?>" rel="home" class="logo-text">
                <?php bloginfo( 'name' ); ?>
            </a>
        </div>

        <!-- Мобильное меню (Бургер) -->
        <button class="menu-toggle" aria-controls="primary-menu" aria-expanded="false">
            <span></span>
            <span></span>
            <span></span>
        </button>

        <!-- Навигация -->
        <nav id="site-navigation" class="main-nav">
            <div class="nav-active-indicator"></div>
            <?php
            wp_nav_menu( array(
                'theme_location' => 'primary',
                'menu_id'        => 'primary-menu',
                'container'      => false,
            ) );
            ?>
        </nav>

        <!-- Контакты и Соцсети (Сгруппировано) -->
        <div class="header-aside">
            <div class="header-contact-info">
                <span class="nav-phone"><?php echo esc_html( get_theme_mod( 'pillsneon_phone', '+7 (123) 456-78-90' ) ); ?></span>
                <span class="nav-email"><?php echo esc_html( get_theme_mod( 'pillsneon_email', 'hello@pilldevstudio.com' ) ); ?></span>
            </div>
            <div class="social-links head-social">
                <a href="<?php echo esc_url( get_theme_mod( 'pillsneon_social_vk', '#' ) ); ?>" title="ВКонтакте"><i class="fab fa-vk"></i></a>
                <a href="<?php echo esc_url( get_theme_mod( 'pillsneon_social_tg', '#' ) ); ?>" title="Telegram"><i class="fab fa-telegram"></i></a>
                <a href="<?php echo esc_url( get_theme_mod( 'pillsneon_social_steam', '#' ) ); ?>" title="Steam"><i class="fab fa-steam"></i></a>
            </div>
            
            <!-- Переключатель темы -->
            <div class="theme-switch-container">
                <button id="theme-toggle" class="theme-toggle-btn" aria-label="Переключить тему">
                    <i class="fas fa-moon"></i>
                    <i class="fas fa-sun"></i>
                </button>
            </div>
        </div>
    </div>
</header>
