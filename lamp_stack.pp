# ── Apache ──────────────────────────────────────────
package { 'apache2':
  ensure => installed,
}

service { 'apache2':
  ensure  => running,
  enable  => true,
  require => Package['apache2'],
}

# ── PHP and modules ─────────────────────────────────
package { ['php', 'libapache2-mod-php', 'php-mysql']:
  ensure  => installed,
  require => Package['apache2'],
}

# ── MySQL ────────────────────────────────────────────
package { 'mysql-server':
  ensure => installed,
}

service { 'mysql':
  ensure  => running,
  enable  => true,
  require => Package['mysql-server'],
}

# ── PHP Info Test Page ───────────────────────────────
file { '/var/www/html/phpinfo.php':
  ensure  => present,
  content => '<?php phpinfo(); ?>',
  require => Package['php'],
}