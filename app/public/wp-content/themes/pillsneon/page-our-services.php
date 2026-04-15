<?php
/**
 * Название шаблона: Наши услуги
 * Template Name: Our Services
 */
get_header(); ?>

<section class="page-hero">
    <div class="hero-gradient"></div>
    <div class="container reveal active">
        <h1>Наши услуги</h1>
    </div>
</section>

<main class="services-page section-padding">
    <div class="container">
        <!-- Фильтр категорий -->
        <div class="services-filter reveal" style="margin-bottom: 60px; text-align: center;">
            <ul id="filter-list" style="list-style: none; display: inline-flex; gap: 20px; padding: 15px 30px; background: var(--bg-secondary); border-radius: 40px; border: 1px solid var(--glass-border);">
                <li class="active-filter" data-filter="all" style="cursor: pointer; font-weight: 800; text-transform: uppercase; color: var(--accent-neon);">Все</li>
                <?php
                $terms = get_terms( array(
                    'taxonomy' => 'service_cat',
                    'hide_empty' => true,
                ) );
                if ( ! empty( $terms ) && ! is_wp_error( $terms ) ) :
                    foreach ( $terms as $term ) :
                        echo '<li data-filter="' . esc_attr( $term->slug ) . '" style="cursor: pointer; font-weight: 800; text-transform: uppercase;">' . esc_html( $term->name ) . '</li>';
                    endforeach;
                endif;
                ?>
            </ul>
        </div>

        <div id="services-container" class="services-grid">
            <?php
            $args = array(
                'post_type'      => 'pills_service',
                'posts_per_page' => 12,
            );
            $query = new WP_Query( $args );

            if ( $query->have_posts() ) :
                while ( $query->have_posts() ) : $query->the_post();
                    ?>
                    <div class="service-card glass-panel reveal">
                        <div class="service-media" style="margin-bottom: 30px; position: relative; overflow: hidden; border-radius: 8px;">
                            <?php if ( has_post_thumbnail() ) : ?>
                                <?php the_post_thumbnail( 'large', array('style' => 'width: 100%; height: auto; display: block;') ); ?>
                            <?php else : ?>
                                <div class="placeholder-icon" style="height: 200px; display: flex; align-items: center; justify-content: center; font-size: 3rem; background: rgba(0,0,0,0.2);">⚡</div>
                            <?php endif; ?>
                        </div>
                        <div class="service-content">
                            <h3 style="margin-bottom: 20px;"><?php the_title(); ?></h3>
                            <div class="service-description" style="color: var(--text-secondary); line-height: 1.8; margin-bottom: 30px;">
                                <?php echo get_the_excerpt(); ?>
                            </div>
                            <a href="<?php the_permalink(); ?>" class="btn btn-outline" style="width: 100%; font-size: 0.8rem;">Подробнее</a>
                        </div>
                    </div>
                <?php
                endwhile;
                wp_reset_postdata();
            else :
                echo '<p class="no-posts">Услуги пока не добавлены.</p>';
            endif;
            ?>
        </div>
    </div>
</main>

<?php get_footer(); ?>
