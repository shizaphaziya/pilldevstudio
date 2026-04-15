<?php get_header(); ?>

<main class="site-main">
    <!-- Hero Carousel (replaces previous hero) -->
    <section id="hero-carousel" class="projects-carousel section-padding">
        <div class="carousel-wrapper" id="carousel-wrapper">
            <?php
            $projects_query = new WP_Query( array(
                'post_type' => 'game',
                'posts_per_page' => 6,
                'orderby' => 'date',
                'order' => 'DESC',
            ) );
            
            $total_projects = $projects_query->found_posts;
            if ($total_projects > 6) {
                $total_projects = 6;
            }

            if ( $projects_query->have_posts() ) :
                $current_project = 1;
                while ( $projects_query->have_posts() ) : $projects_query->the_post();
                    $proj_img = get_the_post_thumbnail_url( get_the_ID(), 'full' );
            ?>
                <div class="carousel-slide glass-panel">
                    <a href="<?php the_permalink(); ?>" class="slide-link">
                        <div class="slide-bg" style="background-image:url('<?php echo esc_url($proj_img); ?>');"></div>
                        <div class="hero-overlay"></div>
                        <div class="container slide-content-container">
                            <div class="slide-content reveal active">
                                <div class="slide-counter">Проект <?php echo $current_project; ?> / <?php echo $total_projects; ?></div>
                                <h2 class="slide-title"><?php the_title(); ?></h2>
                                <?php if ( has_excerpt() ) : ?>
                                    <p class="hero-desc"><?php echo get_the_excerpt(); ?></p>
                                <?php endif; ?>
                                <div class="slide-actions">
                                    <span class="btn btn-primary">Погрузиться</span>
                                </div>
                            </div>
                        </div>
                    </a>
                </div>
            <?php
                    $current_project++;
                endwhile;
                wp_reset_postdata();
            else :
            ?>
                <div class="container hero-content-wrapper">
                    <div class="hero-content reveal active">
                        <h1 class="hero-title">PillDevStudio</h1>
                        <p class="hero-desc">Мы создаем миры. Добавьте свою первую игру, чтобы начать.</p>
                        <a href="<?php echo esc_url( admin_url( 'post-new.php?post_type=game' ) ); ?>" class="btn btn-primary">Добавить игру</a>
                    </div>
                </div>
            <?php endif; ?>
        </div>
        
        <?php if ( isset($total_projects) && $total_projects > 1 ) : ?>
        <div class="carousel-indicators" style="position: absolute; bottom: 30px; left: 50%; transform: translateX(-50%); display: flex; gap: 10px; z-index: 20;">
            <?php for ($i = 0; $i < $total_projects; $i++) : ?>
                <div class="indicator-dot <?php echo $i === 0 ? 'active' : ''; ?>" data-index="<?php echo $i; ?>" style="width: 12px; height: 12px; border-radius: 50%; background: var(--text-secondary); cursor: pointer; transition: var(--transition-smooth);"></div>
            <?php endfor; ?>
        </div>
        <?php endif; ?>
    </section>

    <!-- Services Section -->
    <section id="services-block" class="services-section section-padding">
        <div class="container">
            <div class="section-title reveal">
                <h2>Наши услуги</h2>
                <div class="neon-line"></div>
            </div>
            <div class="services-grid">
                <?php
                $services_query = new WP_Query( array(
                    'post_type' => 'pills_service',
                    'posts_per_page' => 6,
                ) );
                if ( $services_query->have_posts() ) :
                    while ( $services_query->have_posts() ) : $services_query->the_post();
                ?>
                <div class="service-card glass-panel reveal">
                    <div class="service-icon">
                        <?php if ( has_post_thumbnail() ) : ?>
                            <?php the_post_thumbnail( 'thumbnail' ); ?>
                        <?php else : ?>
                            <span>⚡</span>
                        <?php endif; ?>
                    </div>
                    <h3><?php the_title(); ?></h3>
                    <p><?php echo get_the_excerpt(); ?></p>
                    <a href="<?php the_permalink(); ?>" class="btn btn-outline" style="margin-top:20px;padding:10px 20px;font-size:0.8rem;">Подробнее</a>
                </div>
                <?php
                    endwhile;
                    wp_reset_postdata();
                endif;
                ?>
            </div>
        </div>
    </section>

    <!-- Collaboration Section -->
    <section id="collaboration" class="collaboration-section section-padding">
        <div class="container">
            <div class="glass-panel contact-form-wrapper reveal">
                <h2 class="section-title" style="margin-top:0;">Сотрудничество</h2>
                <p style="text-align:center;color:var(--text-secondary);margin-bottom:40px;">Готовы обсудить ваш проект? Заполните форму ниже.</p>
                <form action="<?php echo esc_url( admin_url('admin-post.php') ); ?>" method="post" id="collab-form">
                    <input type="hidden" name="action" value="pillsneon_collab_request">
                    <?php wp_nonce_field( 'pillsneon_collab_nonce', 'pillsneon_nonce' ); ?>
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="pills_type">Тип проекта</label>
                            <select name="pills_type" id="pills_type" required>
                                <option value="Разработка игры">Разработка игры</option>
                                <option value="Арт и Дизайн">Арт и Дизайн</option>
                                <option value="Консультация">Консультация</option>
                                <option value="Другое">Другое</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="pills_name">Ваше имя / Студия</label>
                            <input type="text" name="pills_name" id="pills_name" placeholder="Иван Иванов" required>
                        </div>
                        <div class="form-group">
                            <label for="pills_phone">Телефон</label>
                            <input type="tel" name="pills_phone" id="pills_phone" placeholder="+7 (999) 000-00-00" required>
                        </div>
                        <div class="form-group">
                            <label for="pills_email">Электронная почта</label>
                            <input type="email" name="pills_email" id="pills_email" placeholder="mail@example.com" required>
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="pills_date">Желаемая дата старта</label>
                        <input type="date" name="pills_date" id="pills_date" required>
                    </div>
                    <div class="form-actions" style="text-align:center;">
                        <button type="submit" class="btn btn-primary" style="min-width:250px;">Отправить запрос</button>
                    </div>
                </form>
            </div>
        </div>
    </section>
</main>

<?php get_footer(); ?>