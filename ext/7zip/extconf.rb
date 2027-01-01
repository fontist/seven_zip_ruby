# frozen_string_literal: true

require "mkmf"
require "rbconfig"
require "fileutils"
require "etc"

SO_TARGET_DIR = File.expand_path("../../lib/seven_zip_ruby", __dir__)
BUILD_DIR = File.expand_path("CPP/7zip/Bundles/Format7zF", __dir__)

def noop_makefile
  <<~MAKEFILE
    all:
    install:
    clean:
    .PHONY: all install clean
  MAKEFILE
end

def main
  if RUBY_PLATFORM.include?("mswin") || RUBY_PLATFORM.include?("mingw")
    File.write("Makefile", noop_makefile)
    return
  end

  config = RbConfig::CONFIG
  env = { "CC" => config["CC"], "CXX" => config["CXX"] }
  jobs = Etc.respond_to?(:nprocessors) ? Etc.nprocessors : 2

  Dir.chdir(BUILD_DIR) do
    success = system(env, "make", "-f", "makefile.gcc", "-j#{jobs}")
    raise "Failed to build 7-Zip 7z.so" unless success

    FileUtils.mkdir_p(SO_TARGET_DIR)
    FileUtils.cp("_o/7z.so", File.join(SO_TARGET_DIR, "7z.so"))
  end
  FileUtils.rm_rf("_o")

  File.write("Makefile", noop_makefile)
end

main
