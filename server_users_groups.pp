# ── Groups ──────────────────────────────────────────
group { 'group01':
  ensure => present,
  gid    => 1501,
}

group { 'group02':
  ensure => present,
  gid    => 1002,
}

# ── Users ───────────────────────────────────────────
user { 'user04':
  ensure     => present,
  uid        => 2004,
  gid        => 1501,
  comment    => 'User 04',
  managehome => true,
  shell      => '/bin/bash',
  require    => Group['group01'],
}

user { 'user05':
  ensure     => present,
  uid        => 2005,
  gid        => 1501,
  comment    => 'User 05',
  managehome => true,
  shell      => '/bin/bash',
  require    => Group['group01'],
}

user { 'user06':
  ensure     => present,
  uid        => 2006,
  gid        => 1002,
  comment    => 'User 06',
  managehome => true,
  shell      => '/bin/bash',
  require    => Group['group02'],
}

user { 'user07':
  ensure     => present,
  uid        => 2007,
  gid        => 1002,
  comment    => 'User 07',
  managehome => true,
  shell      => '/bin/bash',
  require    => Group['group02'],
}