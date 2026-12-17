---
name: commit-style
description: Orbeet commit message style — the emoji table, the subject rules (imperative, no trailing period, 50 characters at most), the 72-character body and the issue footer. Use whenever writing, reviewing or amending a commit message, and when choosing which emoji fits a change.
---

# Orbeet commit message style

The reference is the commit message style guide of this repository
(`README.md`), a fork of `slashsbin/styleguide-git-commit-message`. This
skill is the machine-readable summary: it exists so that an agent does not
have to fetch and parse the rendered HTML to know which emoji to use.

The guide is the source of truth. When this skill and the guide disagree,
the guide wins — and this skill is wrong and should be fixed.

## The shape of a message

```
<emoji> <subject>

<body>

<footer>
```

- `<emoji>`: exactly one, from the table below. If a change needs two
  emojis, it is probably two commits.
- `<subject>`: capitalized, imperative present tense ("Add feature", not
  "Added feature" and not "Adds feature"), **no trailing period**, and the
  whole first line **50 characters at most**.
- `<body>`: the *why* of the change and what it changes compared to before,
  rather than the *how*. Wrapped at 72 characters. Markdown is welcome.
- `<footer>`: the issue reference, see below. No blank line after it.
- A scope (`<type>(<scope>): <subject>`) is allowed by the guide; it is not
  used at Orbeet, so keep the subject plain unless a project asks for it.

## Choosing the emoji

Read the description, not the name: several emojis look interchangeable and
are not.

| Emoji | Code | When |
|:---:|:---:|---|
| 🎨 | `:art:` | improving the format or structure of the code |
| 📰 | `:newspaper:` | creating a new file |
| 📝 | `:pencil:` | minor changes, fixing the code or the language |
| 🐎 | `:racehorse:` | improving performance |
| 📚 | `:books:` | writing documentation |
| 🐛 | `:bug:` | **reporting** a bug, with an `@FIXME` tag — not fixing it |
| 🚑 | `:ambulance:` | **fixing** a bug |
| 🩹 | `:adhesive_bandage:` | a simple fix for a non-critical issue |
| 🚨 | `:rotating_light:` | fixing compiler or linter warnings |
| 👕 | `:shirt:` | removing linter, strict or deprecation warnings |
| 🐧 🍎 🏁 | `:penguin:` `:apple:` `:checkered_flag:` | a fix specific to Linux, macOS, Windows |
| 🔥 | `:fire:` | removing code or files |
| ⚰️ | `:coffin:` | removing dead code |
| 🗑️ | `:wastebasket:` | deprecating code that must be cleaned up later |
| 🚜 | `:tractor:` | changing the file structure |
| 🚚 | `:truck:` | moving or renaming resources (files, paths, routes) |
| 🏗️ | `:building_construction:` | architectural changes |
| 🔨 | `:hammer:` | refactoring code |
| ☔ | `:umbrella:` | adding tests |
| 🔬 | `:microscope:` | adding code coverage |
| ✅ | `:white_check_mark:` | adding, updating or passing tests |
| 🧪 | `:test_tube:` | adding a failing test |
| 🤡 | `:clown_face:` | mocking things |
| 📸 | `:camera_flash:` | adding or updating snapshots |
| 🥅 | `:goal_net:` | catching errors |
| 💚 | `:green_heart:` | fixing the CI build |
| 👷 | `:construction_worker:` | adding or updating the CI build system |
| 🔒 | `:lock:` | security |
| 🔐 | `:closed_lock_with_key:` | adding or updating secrets |
| 🛂 | `:passport_control:` | authorization, roles, permissions |
| ⬆️ ⬇️ | `:arrow_up:` `:arrow_down:` | upgrading, downgrading dependencies |
| ➕ ➖ | `:heavy_plus_sign:` `:heavy_minus_sign:` | adding, removing a dependency |
| 📌 | `:pushpin:` | pinning dependencies to specific versions |
| ⏩ ⏪ | `:fast_forward:` `:rewind:` | forward-porting, backporting between branches |
| 💄 | `:lipstick:` | improving the UI or cosmetic code |
| 💫 | `:dizzy:` | adding or updating animations and transitions |
| ♿ | `:wheelchair:` | improving accessibility |
| 🚸 | `:children_crossing:` | improving user experience or usability |
| 📱 | `:iphone:` | responsive design |
| 🌐 | `:globe_with_meridians:` | globalization, internationalization, i18n, g11n |
| 🚧 | `:construction:` | work in progress, with a `@REVIEW` tag |
| 💎 🥚 🎡 | `:gem:` `:egg:` `:ferris_wheel:` | a new release, with an egg, with a wheel |
| 🔖 | `:bookmark:` | version tags |
| 🎉 | `:tada:` | the initial commit |
| 🔈 🔊 🔇 | `:speaker:` `:loud_sound:` `:mute:` | adding, updating, reducing logging |
| ✨ | `:sparkles:` | introducing a **new** feature |
| 👔 | `:necktie:` | adding or updating business logic |
| 🦺 | `:safety_vest:` | validation logic |
| 🚩 | `:triangular_flag_on_post:` | adding, updating or removing feature flags |
| ⚡ | `:zap:` | a backward-incompatible feature |
| 🦖 | `:t-rex:` | adding backward compatibility |
| 👽 | `:alien:` | updating code for an external API change |
| 💡 | `:bulb:` | a new idea, with an `@IDEA` tag |
| ❄️ 🔧 | `:snowflake:` `:wrench:` | changing or adding configuration |
| 🎀 | `:ribbon:` | a customer-requested customization, with a `@HACK` tag |
| 🚀 | `:rocket:` | deployments, DevOps |
| ✈️ | `:airplane:` | improving offline support |
| 📈 | `:chart_with_upwards_trend:` | analytics or tracking code |
| 🧱 | `:bricks:` | infrastructure |
| 💸 | `:money_with_wings:` | sponsorships or money-related infrastructure |
| 🧑‍💻 | `:technologist:` | developer experience |
| 🧵 | `:thread:` | concurrency |
| 🩺 | `:stethoscope:` | health checks |
| 🐘 🐬 🍃 🏦 | `:elephant:` `:dolphin:` `:leaves:` `:bank:` | PostgreSQL, MySQL, MongoDB, generic database specifics |
| 🗃️ | `:card_file_box:` | database-related changes |
| 🌱 | `:seedling:` | seed files |
| 🐳 | `:whale:` | Docker configuration |
| 📦 | `:package:` | compiled files or packages |
| 🏷️ | `:label:` | types |
| 🔍 | `:mag:` | SEO |
| 💬 | `:speech_balloon:` | text and literals |
| 🧐 | `:monocle_face:` | data exploration, inspection |
| ⚗️ | `:alembic:` | experiments |
| 🙈 | `:see_no_evil:` | a `.gitignore` file |
| 👥 | `:busts_in_silhouette:` | contributors |
| 🤝 | `:handshake:` | merge files |
| 🍒 | `:cherries:` | a commit arising from a cherry-pick |

When no entry matches, pick the closest one and say so, rather than
inventing a meaning for an emoji.

### The pairs that get confused

- 🐛 reports a bug, 🚑 fixes it. A commit that corrects something is 🚑.
- 🚸, not 🚑, when the change improves what the user sees or how they work
  with a screen: wording, layout, wording of a message.
- 👕, not 🚨, when the change removes warnings from a linter.
- ✨ means a *new* feature. Improving an existing one is 👔, or 🩹 when it
  addresses a flaw.
- 🎨, not ✨, when only the format or the structure of the code changes.

## The issue footer

Reference the ticket in the footer, never in the subject:

- `Closes #531`, `Fixes #531` or `Resolves #531` to close it;
- `Issue #531` or `Ref #531` to reference it without closing it;
- several issues are separated by commas: `Closes #531, #532`.

The guide recommends the full issue URL over the bare number. Use the
tracker's reference notation instead when the tracker is GitLab and the
issue is not on the current project: `vco_dir#531` for another project of
the same group, `openerp/vco_dir#531` for another project of the instance.

## Emoji or short code

Write the Unicode emoji itself (`📚`), not its short code (`:books:)`: the
short code shows up literally in a terminal. The guide counts an emoji as
one character for the 50-character limit.

## This is a default, not an obligation

A project (its `AGENTS.md` or style guide) or the developer may ask for
another style: the language of the message, a different format, no emoji.
That instruction wins over this skill.
