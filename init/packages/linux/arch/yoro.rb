# frozen_string_literal: true

module Linux
  module Arch
    Yoro = Packager::Package::Builder.build do
      title 'Yoro'
      command 'yay -S --needed --noconfirm yoro-bin'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require false
      post_install { Linker.link 'yoro', "#{CONFIG_DIR}/yoro" }
    end
  end
end
