# typed: false
# frozen_string_literal: true

class GoWebApp < Formula
  desc "Go web application with TailwindCSS"
  homepage "https://github.com/xanderxfz/go-web-app"
  version "0.2.0"
  depends_on :macos
  depends_on arch: :arm64

  on_arm do
    url "https://github.com/xanderxfz/go-web-app/releases/download/v0.2.0/go-web-app_0.2.0_darwin_arm64.tar.gz"
    sha256 "c5ee7d1cf3c9ed96433467aba852796f73a20f7d922ba43066c302b01358e8dd"
  end

  def install
    bin.install "go-web-app"
  end

  test do
    assert_predicate bin/"go-web-app", :executable?
  end
end
