<?php get_header(); ?>

<?php if ( have_posts() ) : while ( have_posts() ) : the_post(); ?>
    <section class="game-single-hero">
        <?php $image_url = get_the_post_thumbnail_url( get_the_ID(), 'full' ); ?>
        <div class="hero-slide-bg" style="background-image: url('<?php echo esc_url( $image_url ); ?>');"></div>
        <div class="hero-overlay" style="background: linear-gradient(0deg, var(--bg-primary) 0%, rgba(18, 20, 26, 0.4) 100%);"></div>
        
        <div class="container" style="position: relative; z-index: 10;">
            <div class="hero-content reveal active">
                <span class="hero-tag">Игра</span>
                <h1 class="hero-title" style="font-size: 4.5rem;"><?php the_title(); ?></h1>
            </div>
        </div>
    </section>

    <main class="game-content-section section-padding" style="padding-top: 0;">
        <div class="container">
            <div class="glass-panel game-meta-box" style="margin-top: -60px; position: relative; z-index: 10;">
                <div class="meta-item">
                    <h4>Статус</h4>
                    <p>В разработке</p>
                </div>
                <div class="meta-item">
                    <h4>Жанр</h4>
                    <p>Horror / Survival</p>
                </div>
                <div class="meta-item">
                    <h4>Платформы</h4>
                    <p>PC / Steam</p>
                </div>
            </div>

            <div class="game-main-grid">
                <div class="game-description-wrapper reveal">
                    <h2 style="color: var(--accent-neon); margin-bottom: 20px;">О проекте</h2>
                    <div class="game-text" style="font-size: 1.1rem; line-height: 2; color: var(--text-secondary);">
                        <?php the_content(); ?>
                    </div>
                </div>

                <div class="game-sidebar reveal">
                    <div class="glass-panel" style="padding: 30px;">
                        <h3 style="font-size: 1.2rem; margin-bottom: 20px;">Следить за проектом</h3>
                        <div class="sidebar-links" style="display: grid; gap: 10px;">
                            <a href="#" class="btn btn-primary" style="padding: 12px; font-size: 0.8rem;">Вишлист в Steam</a>
                            <a href="#" class="btn btn-outline" style="padding: 12px; font-size: 0.8rem;">Следовать на Itch.io</a>
                        </div>
                    </div>
                </div>
            </div>

<?php
$gallery_images = get_attached_media( 'image', get_the_ID() );
if ( $gallery_images ) :
?>
    <div class="game-gallery section-padding reveal">
        <h2 style="text-align: center; margin-bottom: 40px;">Галерея скриншотов</h2>
        <div class="gallery-grid">
            <?php foreach ( $gallery_images as $img ) : ?>
                <div class="glass-panel">
                    <?php echo wp_get_attachment_image( $img->ID, 'large', false, ['style'=>'width:100%;height:auto;'] ); ?>
                </div>
            <?php endforeach; ?>
        </div>
    </div>
<?php endif; ?>
        </div>
    </main>
<?php endwhile; endif; ?>

<?php get_footer(); ?>
