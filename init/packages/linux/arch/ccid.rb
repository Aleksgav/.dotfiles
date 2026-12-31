# frozen_string_literal: true

module Linux
  module Arch
    Ccid = Packager::Package::Builder.build do
      title 'CCID driver'
      command 'pacman -S --needed --noconfirm ccid'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require true
    end
  end
end
