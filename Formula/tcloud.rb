# typed: false
# frozen_string_literal: true

class Tcloud < Formula
    desc "Thalassa Cloud CLI"
    homepage "https://github.com/thalassa-cloud/tcloud"
    version "0.23.0"
  
    on_macos do
      if Hardware::CPU.arm?
        url "https://github.com/thalassa-cloud/cli/releases/download/v0.23.0/tcloud_0.23.0_darwin_arm64.tar.gz", :using => CurlDownloadStrategy
        sha256 "6e8ab8af5312a351289552a655680de1a7705b24fe9aa1aee60b1da683d957ed"
  
        def install
          bin.install "tcloud"
          zsh_completion.install "completions/tcloud.zsh" => "_tcloud"
          bash_completion.install "completions/tcloud.bash" => "tcloud"
          fish_completion.install "completions/tcloud.fish"
        end
      end
      if Hardware::CPU.intel?
        url "https://github.com/thalassa-cloud/cli/releases/download/v0.23.0/tcloud_0.23.0_darwin_amd64.tar.gz", :using => CurlDownloadStrategy
        sha256 "9859e1ae71b31a938e0648472c2dc4356a13846b7d9aee7046968796e9b197d6"
  
        def install
          bin.install "tcloud"
          zsh_completion.install "completions/tcloud.zsh" => "_tcloud"
          bash_completion.install "completions/tcloud.bash" => "tcloud"
          fish_completion.install "completions/tcloud.fish"
        end
      end
    end
  
    on_linux do
      if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
        url "https://github.com/thalassa-cloud/cli/releases/download/v0.23.0/tcloud_0.23.0_linux_arm64.tar.gz", :using => CurlDownloadStrategy
        sha256 "24c36b8604c433883893603783a7a14d99317021f85cea19f3f649fc8a293338"
  
        def install
            bin.install "tcloud"
            zsh_completion.install "completions/tcloud.zsh" => "_tcloud"
            bash_completion.install "completions/tcloud.bash" => "tcloud"
            fish_completion.install "completions/tcloud.fish"
        end
      end
      if Hardware::CPU.intel?
        url "https://github.com/thalassa-cloud/cli/releases/download/v0.23.0/tcloud_0.23.0_linux_amd64.tar.gz", :using => CurlDownloadStrategy
        sha256 "ba76d7133307c4277a00682b08a485e1f53d69e9218f7c31564e17afaca5c4dd"
  
        def install
          bin.install "tcloud"
          zsh_completion.install "completions/tcloud.zsh" => "_tcloud"
          bash_completion.install "completions/tcloud.bash" => "tcloud"
          fish_completion.install "completions/tcloud.fish"
        end
      end
    end
  
    depends_on "zsh" => :optional
    depends_on "fzf" => :optional
  
    test do
      system "#{bin}/tcloud version"
    end
  end
  
