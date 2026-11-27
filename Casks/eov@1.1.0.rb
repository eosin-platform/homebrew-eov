cask "eov@1.1.0" do
    version "1.1.0"

    on_arm do
        sha256 "bd6df57bff23e947eda06cf76b217582d971b6c05c09872bf6300f9339564fdd"

        url "https://github.com/eosin-platform/eov/releases/download/v1.1.0/eov-v1.1.0-macos-arm64.zip"
    end
    on_intel do
        sha256 "eba8b0338ac5789224ad5f1476ca7a66cbb6f623affa6908c58c3a86c544d3e2"

        url "https://github.com/eosin-platform/eov/releases/download/v1.1.0/eov-v1.1.0-macos-x86_64.zip"
    end

    name "eov"
    desc "Lightweight, cross-platform Whole Slide Image (WSI) viewer for digital pathology"
    homepage "https://eov.sh/"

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
