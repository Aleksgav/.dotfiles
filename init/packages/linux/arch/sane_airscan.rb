# frozen_string_literal: true

module Linux
  module Arch
    SaneAirscan = Packager::Package::Builder.build do
      title 'SANE AirScan'
      command 'pacman -S --needed --noconfirm sane-airscan'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require true
    end
  end
end
