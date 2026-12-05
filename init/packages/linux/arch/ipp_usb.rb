# frozen_string_literal: true

module Linux
  module Arch
    IppUsb = Packager::Package::Builder.build do
      title 'IPP over USB'
      command 'pacman -S --needed --noconfirm ipp-usb'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require true
      post_install 'systemctl enable ipp-usb.service', sudo: true
    end
  end
end
