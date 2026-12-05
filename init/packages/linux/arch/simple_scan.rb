# frozen_string_literal: true

module Linux
  module Arch
    SimpleScan = Packager::Package::Builder.build do
      title 'Simple Scan'
      command 'pacman -S --needed --noconfirm simple-scan'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require true
    end
  end
end
