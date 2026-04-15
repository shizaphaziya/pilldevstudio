<?php get_header(); ?>

<?php if ( have_posts() ) : while ( have_posts() ) : the_post(); ?>
    <section class="service-hero section-padding" style="background: var(--bg-secondary); border-bottom: 2px solid var(--accent-neon);">
        <div class="container">
            <div class="hero-content reveal active">
                <span class="hero-tag">Услуга студии</span>
                <h1 class="hero-title" style="font-size: 3.5rem;"><?php the_title(); ?></h1>
                <p class="hero-desc" style="max-width: 800px;"><?php echo get_the_excerpt(); ?></p>
            </div>
        </div>
    </section>

    <main class="service-content-section section-padding">
        <div class="container">
            <div class="service-main-layout" style="display: grid; grid-template-columns: 2fr 1fr; gap: 60px;">
                <div class="service-description reveal">
                    <h2 style="color: var(--accent-purple); margin-bottom: 30px;">Детальное описание</h2>
                    <div class="service-text" style="font-size: 1.15rem; line-height: 2; color: var(--text-secondary);">
                        <?php the_content(); ?>
                    </div>
                </div>

                <div class="service-cta reveal">
                    <div class="glass-panel" style="padding: 40px; position: sticky; top: 120px;">
                        <h3 style="margin-bottom: 20px;">Заказать услугу</h3>
                        <p style="margin-bottom: 30px; font-size: 0.95rem; color: var(--text-secondary);">Обсудите ваш проект с нашими экспертами. Мы ответим в течение 24 часов.</p>
                        <a href="<?php echo esc_url( home_url( '/#collaboration' ) ); ?>" class="btn btn-primary" style="width: 100%;">Связаться с нами</a>
                    </div>
                </div>
            </div>

            <!-- Другие услуги (Modern Slider) -->
            <div class="related-services section-padding reveal">
                <h2 style="text-align: center; margin-bottom: 50px;">Другие услуги</h2>
                <div class="services-grid">
                    <?php
                    $other_services = new WP_Query( array(
                        'post_type' => 'pills_service',
                        'posts_per_page' => 3,
                        'post__not_in' => array( get_the_ID() )
                    ) );

                    if ( $other_services->have_posts() ) :
                        while ( $other_services->have_posts() ) : $other_services->the_post();
                            ?>
                            <div class="service-card glass-panel">
                                <h3><?php the_title(); ?></h3>
                                <p><?php echo get_the_excerpt(); ?></p>
                                <a href="<?php the_permalink(); ?>" class="btn btn-outline" style="margin-top: 20px; font-size: 0.8rem;">Подробнее</a>
                            </div>
                        <?php
                        endwhile;
                        wp_reset_postdata();
                    endif;
                    ?>
                </div>
            </div>
        </div>
    </main>
<?php endwhile; endif; ?>

<?php get_footer(); ?>
