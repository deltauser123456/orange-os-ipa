# Orange OS for iPhone 6

An iOS app concept with an Orange OS-style home screen, targeting iOS 12.0 and later (including iOS 12.5.8 on iPhone 6).

> This is an app, not a replacement for iOS firmware. The first build is unsigned; it cannot be installed until it is signed with a compatible Apple development signing method.

## Build

GitHub Actions builds an unsigned IPA:
1. Open the **Actions** tab.
2. Select **Build Orange OS IPA**.
3. Choose **Run workflow**.
4. Download the `OrangeOS-unsigned-IPA` artifact when the run completes.

The project uses UIKit and has no external runtime dependencies.
