# Device Test Matrix — `tudio-app`

Android and iOS verification are tracked separately. An Android test or Windows unit test never substitutes for iOS verification.

| Check | Android Status | iOS Status | Blocking Prerequisite |
|---|---|---|---|
| Unit & widget suite (`flutter test`) | **55+ tests passing** (host VM) | **55+ tests passing** (host VM) | Local fixture evidence only |
| Debug APK build | **Failed** (Windows Kotlin incremental cache lock) | N/A | Resolve local Windows Gradle/Kotlin cache lock |
| Signed Release AAB / IPA | **Not Executed** | **Not Executed** | Release keystore; macOS + Xcode + Apple signing |
| Background audio & lock-screen controls | **Not Executed** | **Not Executed** | `just_audio`/`audio_service` + physical devices |
| Personalized PDF rendering & memory | **Not Executed** | **Not Executed** | PDF renderer package + physical devices |
| Encrypted offline playback & airplane mode | **Not Executed** | **Not Executed** | Encrypted format spec + physical devices |
| TalkBack / VoiceOver accessibility pass | **Not Executed** | **Not Executed** | Physical Android & iOS devices |
