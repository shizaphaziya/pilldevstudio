<footer id="colophon" class="site-footer">
    <div class="container footer-container">
        <div class="footer-widgets">
            <div class="footer-logo">
                <a href="<?php echo esc_url( home_url( '/' ) ); ?>" rel="home" class="site-logo">
                    PillsNeon
                </a>
            </div>
            <div class="footer-menu">
                <?php
                wp_nav_menu( array(
                    'theme_location' => 'footer',
                    'menu_id'        => 'footer-menu',
                    'container'      => false,
                ) );
                ?>
            </div>
        </div>

        <div class="footer-info">
            <div class="registry-info">
                <?php echo esc_html( get_theme_mod( 'pillsneon_legal', 'PillDevStudio, ОГРН 1234567890, ИНН 0987654321' ) ); ?>
            </div>
            <div class="social-links footer-social">
                <a href="<?php echo esc_url( get_theme_mod( 'pillsneon_social_vk', '#' ) ); ?>"><i class="fab fa-vk"></i></a>
                <a href="<?php echo esc_url( get_theme_mod( 'pillsneon_social_tg', '#' ) ); ?>"><i class="fab fa-telegram"></i></a>
                <a href="<?php echo esc_url( get_theme_mod( 'pillsneon_social_steam', '#' ) ); ?>"><i class="fab fa-steam"></i></a>
                <a href="<?php echo esc_url( get_theme_mod( 'pillsneon_social_itch', '#' ) ); ?>"><i class="fab fa-itch-io"></i></a>
            </div>
        </div>
    </div>
</footer>

<?php wp_footer(); ?>
</body>
</html>
