<?php
/**
 * Название шаблона: О нас
 * Template Name: About Us
 */

get_header(); ?>

<section class="page-hero">
    <div class="hero-gradient"></div>
    <div class="container reveal active">
        <h1>О нашей студии</h1>
    </div>
</section>

<main id="primary" class="site-main container section-padding">
    <div class="about-content-wrapper reveal">
        <div class="about-image glass-panel" style="overflow: hidden; box-shadow: var(--neon-glow);">
            <?php if ( has_post_thumbnail() ) : ?>
                <?php the_post_thumbnail('large'); ?>
            <?php else : ?>
                <div class="placeholder-icon" style="height: 400px; display: flex; align-items: center; justify-content: center; font-size: 5rem;">🎮</div>
            <?php endif; ?>
        </div>
        <div class="about-content" style="padding-top: 40px;">
            <?php
            if ( have_posts() ) :
                while ( have_posts() ) :
                    the_post();
                    $content = get_the_content();
                    
                    if ( empty( $content ) ) :
                        ?>
                        <div class="default-about-text glass-panel" style="padding: 40px;">
                            <h2 style="color: var(--accent-neon); margin-bottom: 20px;">Кто мы такие</h2>
                            <p style="font-size: 1.15rem; line-height: 2; color: var(--text-secondary);">PillDevStudio — это независимая студия разработки игр. Мы создаем уникальные игровые миры, уделяя максимум внимания атмосфере и сюжету.</p>
                            
                            <h3 style="margin-top: 30px; margin-bottom: 20px; color: var(--accent-magenta);">Наша миссия</h3>
                            <p style="font-size: 1.1rem; line-height: 1.8; color: var(--text-secondary);">Дарить игрокам новые эмоции через качественные инди-проекты.</p>
                        </div>
                        <?php
                    else :
                        the_content();
                    endif;
                endwhile;
            endif;
            ?>
        </div>
    </div>
</main>

<?php
get_footer();
