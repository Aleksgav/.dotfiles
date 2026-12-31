# frozen_string_literal: true

module Linux
  module Arch
    ChromiumGost = Packager::Package::Builder.build do
      title 'Chromium GOST'
      command 'yay -S --needed --noconfirm chromium-gost'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require false
    end
  end
end
