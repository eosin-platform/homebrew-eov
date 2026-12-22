cask "eov@1.1.2" do
    version "1.1.2"
    sha256 "fcd8516ec58f65e9a6b6c03749899cb3b18f63ada304f65e24b691b8e4a20344"

    url "https://github.com/eosin-platform/eov/releases/download/v1.1.2/eov-v1.1.2-macos-arm64.zip"

    name "eov"
    desc "Lightweight, cross-platform Whole Slide Image (WSI) viewer for digital pathology"
    homepage "https://eov.sh/"

    depends_on arch: :arm64
    depends_on macos: :tahoe

    app "eov.app"
    binary "#{appdir}/eov.app/Contents/MacOS/eov"

    zap trash: [
        "~/.eov",
        "~/Library/Application Support/eov",
        "~/Library/Caches/eov",
        "~/Library/Application Support/io.eosin.eov",
        "~/Library/Caches/io.eosin.eov",
        "~/Library/HTTPStorages/io.eosin.eov",
        "~/Library/Preferences/io.eosin.eov.plist",
        "~/Library/Saved Application State/io.eosin.eov.savedState",
    ]

    caveats <<~EOS
        eov is not notarized by Apple. If macOS prevents it from opening, go to:
            System Settings → Privacy & Security → Open Anyway
    EOS
end
