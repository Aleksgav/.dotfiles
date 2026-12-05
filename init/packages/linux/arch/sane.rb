# frozen_string_literal: true

module Linux
  module Arch
    Sane = Packager::Package::Builder.build do
      title 'SANE'
      command 'pacman -S --needed --noconfirm sane'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require true
    end
  end
end
