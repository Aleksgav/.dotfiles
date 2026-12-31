# frozen_string_literal: true

module Linux
  module Arch
    Pcsclite = Packager::Package::Builder.build do
      title 'PC/SC Lite'
      command 'pacman -S --needed --noconfirm pcsclite'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require true
      post_install 'systemctl enable --now pcscd.socket', sudo: true
    end
  end
end
