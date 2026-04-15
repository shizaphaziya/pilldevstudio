<?php
/**
 * The base configuration for WordPress
 *
 * The wp-config.php creation script uses this file during the installation.
 * You don't have to use the web site, you can copy this file to "wp-config.php"
 * and fill in the values.
 *
 * This file contains the following configurations:
 *
 * * Database settings
 * * Secret keys
 * * Database table prefix
 * * Localized language
 * * ABSPATH
 *
 * @link https://wordpress.org/support/article/editing-wp-config-php/
 *
 * @package WordPress
 */

// ** Database settings - You can get this info from your web host ** //
/** The name of the database for WordPress */
define( 'DB_NAME', 'local' );

/** Database username */
define( 'DB_USER', 'root' );

/** Database password */
define( 'DB_PASSWORD', 'root' );

/** Database hostname */
define( 'DB_HOST', 'localhost' );

/** Database charset to use in creating database tables. */
define( 'DB_CHARSET', 'utf8' );

/** The database collate type. Don't change this if in doubt. */
define( 'DB_COLLATE', '' );

/**#@+
 * Authentication unique keys and salts.
 *
 * Change these to different unique phrases! You can generate these using
 * the {@link https://api.wordpress.org/secret-key/1.1/salt/ WordPress.org secret-key service}.
 *
 * You can change these at any point in time to invalidate all existing cookies.
 * This will force all users to have to log in again.
 *
 * @since 2.6.0
 */
define( 'AUTH_KEY',          '8U:)5Qp?b;DR[91%|Gcti]][9%,JDy<2 ;C-9^{E7j?KcsB{,Oa[;GL^doAGqWc*' );
define( 'SECURE_AUTH_KEY',   ')zILkv1N$,K6V/[5<NwptbKeuy&200u4|SKb 2,aL)~Z,>iifrYiO(X0jB@8n/LH' );
define( 'LOGGED_IN_KEY',     '64/C5-JZ_J=)<*_/R8!tpiZif8|8n{?raevzF<v>;vS_OS<l[e3}+Yh+VRW,/.;N' );
define( 'NONCE_KEY',         'v*.m@V^JwGNZkn6 &~e0Xp}66~&{PBxAPiMV#l(23oK$i^}()C3Z 87!/Py19Q$K' );
define( 'AUTH_SALT',         's`7%W,5pnhggfZ &$:R$$[7{yz#7w#dRi4B$x}Y+uwFfpC/j#-Mg bXON5D61y$v' );
define( 'SECURE_AUTH_SALT',  'fM*/7i&2B&v2nL+VzqXC1GL C!_^}~;W_5*<:kF,6etp-ZRtt^zw.?ObP$so+-V0' );
define( 'LOGGED_IN_SALT',    'KTv&)0?:Q bGN{K^i e{l*R ~f,z~-ImUjfw.[a@paj~Z=H{3p4IYS!/O+od8u7(' );
define( 'NONCE_SALT',        'UmoB^^[u)E||0fil&DKeXEYfiz<j?I9K90XiAK%PZ9q:{HWY6aJF3bfy143uL|)#' );
define( 'WP_CACHE_KEY_SALT', 'X*3of))t3WZ[yMq@W#*7LCEfwuUEHmJf/$$BH2`n2Ge5i_R|Hu^8<ZkB={A0Ps]W' );


/**#@-*/

/**
 * WordPress database table prefix.
 *
 * You can have multiple installations in one database if you give each
 * a unique prefix. Only numbers, letters, and underscores please!
 */
$table_prefix = 'wp_';


/* Add any custom values between this line and the "stop editing" line. */



/**
 * For developers: WordPress debugging mode.
 *
 * Change this to true to enable the display of notices during development.
 * It is strongly recommended that plugin and theme developers use WP_DEBUG
 * in their development environments.
 *
 * For information on other constants that can be used for debugging,
 * visit the documentation.
 *
 * @link https://wordpress.org/support/article/debugging-in-wordpress/
 */
if ( ! defined( 'WP_DEBUG' ) ) {
	define( 'WP_DEBUG', false );
}

define( 'WP_ENVIRONMENT_TYPE', 'local' );
/* That's all, stop editing! Happy publishing. */

/** Absolute path to the WordPress directory. */
if ( ! defined( 'ABSPATH' ) ) {
	define( 'ABSPATH', __DIR__ . '/' );
}

/** Sets up WordPress vars and included files. */
require_once ABSPATH . 'wp-settings.php';
