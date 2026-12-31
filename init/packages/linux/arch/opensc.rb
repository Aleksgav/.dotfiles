# frozen_string_literal: true

module Linux
  module Arch
    Opensc = Packager::Package::Builder.build do
      title 'OpenSC'
      command 'pacman -S --needed --noconfirm opensc'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require true
    end
  end
end
