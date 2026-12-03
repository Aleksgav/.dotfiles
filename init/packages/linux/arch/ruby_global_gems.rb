# frozen_string_literal: true

module Linux
  module Arch
    RubyGlobalGems = Packager::Package::Builder.build do
      title 'Ruby global gems (ruby/Gemfile)'
      command 'bundle install --gemfile "$HOME/.dotfiles/ruby/Gemfile"'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require false
      post_install { Linker.link '.gemrc', '~/.gemrc' }
    end
  end
end
