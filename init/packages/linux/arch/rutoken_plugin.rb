# frozen_string_literal: true

module Linux
  module Arch
    RutokenPlugin = Packager::Package::Builder.build do
      title 'Rutoken Plugin'
      command 'yay -S --needed --noconfirm rutoken-plugin'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require false
    end
  end
end
