cask "eov@1.1.1" do
    version "1.1.1"

    on_arm do
        sha256 "03188b3ddb6d6c0ed1b708a958842627c00489c97b6cc8a00ccfc70646d50837"

        url "https://github.com/eosin-platform/eov/releases/download/v1.1.1/eov-v1.1.1-macos-arm64.zip"
    end
    on_intel do
        sha256 "542399ab2e879ac06b9d599816228e037b42367cf618a74eaad015ca91938512"

        url "https://github.com/eosin-platform/eov/releases/download/v1.1.1/eov-v1.1.1-macos-x86_64.zip"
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
