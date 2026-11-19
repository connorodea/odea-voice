# Personal macOS dictation brief

Date: November 18, 2026 (America/Denver)

## User request

> https://wisprflow.ai/
>
> I want to build our own version that I can use on my macbook pro to use voice to text across my computer for various tasks pretty much everywhere.

## Bounded first outcome

An owned, installable macOS app with a configurable global shortcut, local transcription, a recording overlay, automatic text insertion, editable vocabulary, and recovery through transcript history. Use the owner's connected MacBook Pro for native compilation. Repository: `connorodea/odea-voice`, private. Working name and styling are reversible implementation choices.

This delivery is unregistered in the separate voice-business playbook application. That business workflow service is not required to run personal dictation, and no live workflow run is claimed.

## Actual target at preflight

MacBookPro18,2; arm64; macOS 26.0; Apple Swift 6.2.4; Cargo 1.96.0; Node 24.11.1; Bun and CMake available. Source/build checkout uses the selected mounted development drive, `/Volumes/GDriveODEA/tools/odea-voice`. Live runtime availability does not establish microphone or Accessibility authorization.

## Why Handy

- Handy is MIT-licensed, implements the complete shortcut-to-text path, and supports local Whisper/Parakeet-family models. Its current architecture is Rust/Tauri with React settings.
- OpenWhispr is another MIT candidate with a broader Electron product surface; that creates more scope than this first personal version needs.
- VoiceInk offers a native Swift interface but uses GPLv3 and has a newer macOS/source-toolchain floor. It is a useful interface reference.
- Reuse the existing speech engines. The hard first-delivery work is desktop integration, reliability, permissions, and packaging; training an ASR model adds no demonstrated value here.

Primary sources checked on November 18, 2026:

- https://wisprflow.ai/
- https://wisprflow.ai/features
- https://docs.wisprflow.ai/articles/2772472373-what-is-flow
- https://github.com/cjpais/Handy/tree/v0.10.1
- https://github.com/cjpais/Handy/blob/v0.10.1/LICENSE
- https://github.com/cjpais/Handy/blob/v0.10.1/BUILD.md
- https://github.com/OpenWhispr/openwhispr
- https://github.com/Beingpax/VoiceInk

Wispr Flow's current documentation describes speech cleanup, personal dictionaries, snippets, application-aware styles, and an internet requirement. This version delivers the core daily dictation path; it does not claim full feature or quality parity.

## Deliberate defaults

| Decision                   | Value                                                        | Reason                                                         |
| -------------------------- | ------------------------------------------------------------ | -------------------------------------------------------------- |
| Default dictation shortcut | Control + Option + Space                                     | Standard keys, including external keyboards; configurable      |
| AI cleanup                 | Off                                                          | No provider or extra model needed for normal dictation         |
| Initial cleanup provider   | Custom / local Ollama endpoint                               | Makes optional local enhancement the first configuration path  |
| Submission                 | Off                                                          | User reviews inserted text                                     |
| Listening                  | Explicit shortcut only                                       | Always-on capture is unnecessary                               |
| Vocabulary                 | Editable project and technical names                         | Useful personal default without training                       |
| Self-updates               | Disabled at endpoint, plugin, ACL, and state gates           | Upstream releases must not replace the derivative              |
| History retention          | Never automatically delete                                   | Preserves new recordings until the user chooses another policy |
| Logging                    | Info                                                         | Detailed debugging is opt-in                                   |
| Model cache                | Private per bundle                                           | Model deletion must not remove files used by other apps        |
| UI                         | Native-sized Tauri window, turquoise accent, simple wordmark | Small adaptation of an existing working surface                |

## Acceptance criteria

1. Production Mac app compiles, has the intended identity, and passes local signature verification.
2. Frontend build/lint and relevant upstream tests pass or failures are explicitly distinguished from changed behavior.
3. Forced-off updater tests demonstrate that a stored true preference cannot restore update checks.
4. The model cache path and updater capabilities/configuration are covered by executable tests.
5. App launches from its stable installed location without crashing.
6. User grants Microphone and Accessibility; app downloads a model and performs speech-to-text-to-insertion in multiple target apps.
7. Feature source passes independent review, is uploaded via a PR, and is verified in remote main under the owner's integration protocol.

Criteria 5 and 6 require runtime observation. Source checks alone do not satisfy them.

## Scope boundaries and subsequent work

The first version inherits Handy's speech pipeline, settings, history, overlay, and optional cleanup features. New code addresses fork identity, personal defaults, private model storage, updater isolation, packaging, and verification. No cloud audio service, paid key, hosted agent, recurring automation, or new third-party account is provisioned.

Potential next increments, after real dictation feedback:

1. Three writing profiles: plain dictation, concise messages, structured coding prompts.
2. Deterministic snippets for repeated phrases and project names.
3. Selection-aware voice rewriting with explicit confirmation before replacement.
4. Application-specific formatting with strict focus checks.
5. Signed and notarized distribution with an owned update feed.

No whole-desktop control or command execution is implied by voice-to-text. A speech transcription should enter the focused field; user-controlled submission remains separate.

## Maintenance

Preserve original copyright and license. Pull selected upstream changes through reviewed feature branches. Read the owner's global AGENTS instructions and account integration protocol before writes. GitHub Actions stay disabled. Upstream community-contribution requirements apply when proposing changes upstream; this private derivative sends no PR or message to upstream maintainers.

Keep verification logs, release receipts, and source/merge SHA evidence outside the candidate tree to avoid reporting-commit loops. One root integrator owns implementation; delegated lanes perform read-only research and review.
