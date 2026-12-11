# frozen_string_literal: true

module Linux
  module Arch
    Taskdog = Packager::Package::Builder.build do
      title 'Taskdog'
      command 'yay -S --needed --noconfirm taskdog'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require false
      post_install 'systemctl --user enable --now taskdog-server.service'
    end
  end
end
