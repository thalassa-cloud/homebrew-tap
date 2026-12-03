# typed: false
# frozen_string_literal: true

class Tcloud < Formula
    desc "Thalassa Cloud CLI"
    homepage "https://github.com/thalassa-cloud/tcloud"
    version "0.24.0"
  
    on_macos do
      if Hardware::CPU.arm?
        url "https://github.com/thalassa-cloud/cli/releases/download/v0.24.0/tcloud_0.24.0_darwin_arm64.tar.gz", :using => CurlDownloadStrategy
        sha256 "c1f08dcbcd6b08caeec44aab95a4aaa5f47d9ea5cface31ad0dddaf994c4670e"
  
        def install
          bin.install "tcloud"
          zsh_completion.install "completions/tcloud.zsh" => "_tcloud"
          bash_completion.install "completions/tcloud.bash" => "tcloud"
          fish_completion.install "completions/tcloud.fish"
        end
      end
      if Hardware::CPU.intel?
        url "https://github.com/thalassa-cloud/cli/releases/download/v0.24.0/tcloud_0.24.0_darwin_amd64.tar.gz", :using => CurlDownloadStrategy
        sha256 "b47d8cb38d6922f42e79cc791f135779ff4950fbdacc51e545185f48100b8408"
  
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
        url "https://github.com/thalassa-cloud/cli/releases/download/v0.24.0/tcloud_0.24.0_linux_arm64.tar.gz", :using => CurlDownloadStrategy
        sha256 "0a14ca550be2011739fa4d995ec348cbcd1c7b5aa9bb6d6e6ea29d38787b50ae"
  
        def install
            bin.install "tcloud"
            zsh_completion.install "completions/tcloud.zsh" => "_tcloud"
            bash_completion.install "completions/tcloud.bash" => "tcloud"
            fish_completion.install "completions/tcloud.fish"
        end
      end
      if Hardware::CPU.intel?
        url "https://github.com/thalassa-cloud/cli/releases/download/v0.24.0/tcloud_0.24.0_linux_amd64.tar.gz", :using => CurlDownloadStrategy
        sha256 "62cda01b9819fb12721f9ebb8abb1492c2fe952222af45ccb58e1d9b7d7e47d4"
  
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
  
