<?php
/**
 * Название шаблона: Контакты
 * Template Name: Contacts
 */

get_header(); ?>

<section class="page-hero">
    <div class="hero-gradient"></div>
    <div class="container reveal active">
        <h1>Контакты</h1>
    </div>
</section>

<main id="primary" class="site-main container section-padding">
    <section class="contacts-grid">
        <div class="contact-info-panel reveal">
            <div class="glass-panel contact-item neon-border-cyan">
                <h3 class="contact-label label-cyan">Телефон</h3>
                <p class="contact-value">


                    <?php echo esc_html(get_theme_mod('pillsneon_phone', '+7 (123) 456-78-90')); ?>
                </p>
            </div>
            <div class="glass-panel contact-item neon-border-purple">
                <h3 class="contact-label 
                    label-purple">Email</h3>

                <p class="contact-value">
                    <?php echo esc_html(get_theme_mod('pillsneon_email', 'hello@pilldevstudio.com')); ?>
                </p>
            </div>
            <div class="glass-panel contact-item neon
                    -border-magenta">
                <h3 class="contact-label label-magenta">Адрес</h3>
                <p class="contact-value value-small">
                    <?php echo esc_html(get_theme_mod('pillsneon_address', 'г. Москва, ул. Пушкина, дом Колотушкина')); ?>
                </p>
            </div>
        </div>

        <div class="contact-details-box glass-panel reveal">
            <h2 class="details-title">Будьте на связи</h2>
            <p class="details-desc">Если у вас есть вопросы по нашим проектам или предложения по сотрудничеству, не
                стесняйтесь обращаться. Мы открыты для новых идей и предложений.</p>

            <div class="social-grid">
                <h3 class="social-title">Социальные сети</h3>
                <div class="social-icons">
                    <a href="<?php echo esc_url(get_theme_mod('pillsneon_social_vk', '#')); ?>"
                        class="btn btn-outline"><i class="fab fa-vk"></i> VK</a>
                    <a href="<?php echo esc_url(get_theme_mod('pillsneon_social_tg', '#')); ?>"
                        class="btn btn-outline"><i class="fab fa-telegram"></i> Telegram</a>
                    <a href="<?php echo esc_url(get_theme_mod('pillsneon_social_steam', '#')); ?>"
                        class="btn btn-outline"><i class="fab fa-steam"></i> Steam</a>
                    <a href="<?php echo esc_url(get_theme_mod('pillsneon_social_itch', '#')); ?>"
                        class="btn btn-outline"><i class="fab fa-itch-io"></i> Itch.io</a>
                </div>
            </div>
        </div>
    </section>
</main>

<?php get_footer(); ?>