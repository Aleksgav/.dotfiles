# frozen_string_literal: true

module Linux
  module Arch
    ClaudeDesktop = Packager::Package::Builder.build do
      title 'Claude Desktop'
      command 'yay -S --needed --noconfirm claude-desktop'
      os TARGET_OS
      distro TARGET_DISTRO
      sudo_require false
    end
  end
end
