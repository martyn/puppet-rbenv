class rbenv::dependencies {
  $os_family = $facts['os']['family']
  case $os_family {
    'Archlinux'        : { require rbenv::dependencies::archlinux }
    'Debian'           : { require rbenv::dependencies::ubuntu    }
    'RedHat', 'Linux'  : { require rbenv::dependencies::centos    }
    'Suse'             : { require rbenv::dependencies::suse      }
    default            : { notice("Could not load dependencies for ${os_family}") }
  }
}
