# frozen_string_literal: true

module Linux
  module Arch
    Rutoken = Packager::Package::Builder.build do
      title 'Rutoken'
      command 'yay -S --needed --noconfirm rutoken'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require false
    end
  end
end
