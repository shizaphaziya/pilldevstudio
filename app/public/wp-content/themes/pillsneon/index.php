<?php
/**
 * The main template file
 */

get_header(); ?>

<main id="primary" class="site-main">
    <section class="container default-page-content">
        <?php
        if ( have_posts() ) :
            while ( have_posts() ) :
                the_post();
                the_content();
            endwhile;
        else :
            echo '<p>No content found.</p>';
        endif;
        ?>
    </section>
</main>

<?php
get_footer();
