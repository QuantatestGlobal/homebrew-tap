# Copyright (c) 2026 Quantatest Global Inc.
# SPDX-License-Identifier: Apache-2.0

# Homebrew formula for the Quantatest Global qverify and qreadiness Lite
# v1.0.1 release binaries. Installs qverify and qreadiness.
class Qverify < Formula
  desc "Offline ML-DSA-87 evidence verifier and Q Readiness Lite scanner"
  homepage "https://github.com/QuantatestGlobal/qverify"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/QuantatestGlobal/qverify/releases/download/v1.0.1/qverify-darwin-arm64"
      sha256 "b125acd7ddb1808333ef42c65466ace7f9be7f51f60dbc64ca8da7142be417ac"

      resource "qreadiness" do
        url "https://github.com/QuantatestGlobal/qverify/releases/download/v1.0.1/qreadiness-darwin-arm64"
        sha256 "c31d243532f70635f22e6845a1419d6f5e3864ea478e8467dc301f329eccca77"
      end
    end

    on_intel do
      url "https://github.com/QuantatestGlobal/qverify/releases/download/v1.0.1/qverify-darwin-amd64"
      sha256 "d3779fd05e23b59d59b7ed1ae00633f1a3d88e7afc4008eb879299602462c0c5"

      resource "qreadiness" do
        url "https://github.com/QuantatestGlobal/qverify/releases/download/v1.0.1/qreadiness-darwin-amd64"
        sha256 "6f2ebfc7b621e90a25a71a0c0bab4e17b2fd6612778d25dd17f8cdd7c70899d2"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/QuantatestGlobal/qverify/releases/download/v1.0.1/qverify-linux-arm64"
      sha256 "0e41bfdaee07ad77ecc0354e5bb3d23e24809beba6080851e76cea32c2abbcb8"

      resource "qreadiness" do
        url "https://github.com/QuantatestGlobal/qverify/releases/download/v1.0.1/qreadiness-linux-arm64"
        sha256 "71e28663b4dc54f2a3f920e1dcc78bcfa6be532a33dd1a62d783c34a8ac26794"
      end
    end

    on_intel do
      url "https://github.com/QuantatestGlobal/qverify/releases/download/v1.0.1/qverify-linux-amd64"
      sha256 "7056053de26224ea3ed11e4c813130e3be6b4b1d5d5c2d6f446941d161d9608d"

      resource "qreadiness" do
        url "https://github.com/QuantatestGlobal/qverify/releases/download/v1.0.1/qreadiness-linux-amd64"
        sha256 "4b26fa3f49d5ad60f94cf7532d8d63dc7fd99c97a2c6fde94d397399fa230317"
      end
    end
  end

  def install
    qverify_asset = Dir["qverify-*"].reject { |f| f.end_with?("SHA256SUMS") }.first
    odie "qverify release binary was not downloaded" if qverify_asset.nil?
    bin.install qverify_asset => "qverify"

    resource("qreadiness").stage do
      qreadiness_asset = Dir["qreadiness-*"].first
      odie "qreadiness release binary was not downloaded" if qreadiness_asset.nil?
      bin.install qreadiness_asset => "qreadiness"
    end
  end

  test do
    assert_match "qverify 1.0.1", shell_output("#{bin}/qverify --version")
    assert_match "version 1.0.1", shell_output("#{bin}/qreadiness version")
  end
end
