# Changelog

All notable changes to this repository are documented here: the changes not
released yet in the `Unreleased` section below, every release in a file of
its own under [`docs/changelog/`](docs/changelog/).

## Versioning

From 9.0.41.0 on, the version follows the upstream metadata release it is
built from, with a fourth part for releases of the port alone:

| version | meaning |
| --- | --- |
| `X.Y.Z.0`, e.g. `9.0.42.0` | the first release on upstream metadata X.Y.Z |
| `X.Y.Z.1`, `X.Y.Z.2`, ... | fixes or features of the port, metadata unchanged |

Four numeric parts compare part by part, like Delphi and Lazarus file
versions and NuGet / .NET versions; a semver suffix would order wrongly
(`9.0.41-1` is a pre-release and sorts before `9.0.41`, build metadata `+1`
is ignored in comparisons). Strict SemVer 2.0 tools do not accept four parts
at all. The libphonenumber-csharp port follows the
upstream release in the same way. The first release, 0.1.0, predates the
scheme and already carried metadata 9.0.41; 9.0.41.0 is the first release
under the scheme and contains everything since.

## Unreleased

- Statements about the behaviour of the C# reference oracle in comments,
  docs and release notes now rest on an oracle run. New
  `tools/check_oracle_claims.ps1` (`pwsh`, the pinned NuGet package from the
  oracle cache) runs the oracle on those inputs - the pinned
  Java-versus-oracle divergences of the matcher and the parser, the formerly
  divergent inner match cases, the other oracle answers quoted in comments
  and release notes, and a few .NET regex class probes - and exits 1 when an
  answer differs from the recorded one (compared ordinally).
  `-PackageVersion` runs it against another cached release, which reproduces
  the history notes. `AGENTS.md` ("Test
  Expectations", "Vendor Update Workflow", "Reference Oracle") and
  `tools/README.md` describe it; run it on every refresh, and the refresh
  issue of `tools/check_upstream_release.ps1` lists the step.
- Every hand written test expectation attributed to the oracle is now
  re-run on it: `tools/check_oracle_claims.ps1` reads its cases from data
  files per source in `tools/oracle_claims/` (format:
  `tools/oracle_claims/README.md`; `-Source` runs matching files) and calls
  any `PhoneNumberUtil`, `ShortNumberInfo` or `PhoneNumberMatcher` method of
  the oracle with parsed or hand built numbers, `FindNumbers`, the
  AsYouTypeFormatter, `TruncateTooLongNumber` and an E164 round trip sweep
  over all example numbers. The PhoneNumberUtil, MetadataCore,
  AsYouTypeFormatter, ShortNumberInfo and PhoneNumberMatcher tests are
  covered - 1017 cases on 9.0.45, 14 of them pinned divergences. The oracle
  gives the expected value everywhere except the divergences already pinned;
  no expectation changed. A new hand written expectation quoting the oracle
  needs a case. The script is strict about its cases: only an exception the
  oracle code itself throws counts as an answer (a number argument that does
  not parse, a missing overload or a value that does not convert is a case
  error and a mismatch), the keys of each case are checked per kind before
  anything runs, an enum value must be exactly one member name, and a
  parsed number argument takes no keys besides its text and region. Every
  value of a hand built number or format is checked for its type (no
  coercion of `'1e3'`, `''` or `'False'`), `RememberAt` indices must lie
  inside the input and be distinct, a case file without cases is an error,
  pattern and text of a `Regex` case use the same `<U+XXXX>` notation, and
  the script runs under `Set-StrictMode -Version Latest` itself, so an
  error of the script is a case error whatever the caller set.
- Three new pinned Java-versus-oracle matcher divergences in
  `tests/LibPhoneNumber.PhoneNumberMatcher.Tests.pas` (577 tests, 56 in
  `TPhoneNumberMatcherTests`). Two are `MATCHING_BRACKETS` cases: Java needs a
  non bracket character after the optional initial closing bracket.
  `MatchingBrackets_ClosingBracketDirectlyBeforeAnOpeningOne`:
  `(650)(253)0000` (US) is no match under VALID and `(253)0000` at offset 5
  under POSSIBLE in Java and the port; the oracle finds the whole text as
  +16502530000 under both. `MatchingBrackets_ClosingBracketEndsTheCandidate`:
  in `(6502530000)/x3` Java and the port find `(6502530000` at offset 0, the
  oracle `(6502530000)` with its closing bracket (not the whole text). The third, `SupplementaryDigit_IsPartOfTheCandidate`: in
  `65025` + U+1D7CF MATHEMATICAL BOLD DIGIT ONE + `30000` (US) Java and the
  port find the whole text at offset 0 as +16502530000 under VALID and
  POSSIBLE (java.util.regex takes the surrogate pair as one `\p{Nd}`, and
  the parser drops it); the oracle finds nothing. The port already answered
  like Java; the test's end offset check now measures the raw string in
  UTF-16 code units on FreePascal too. The three texts join the matcher text
  list of the FreePascal runtime gate (counts in the manifest).
- The matcher differences that the docs described from reading the C#
  source are no longer described; the docs list the divergences an oracle
  run shows (the three cases above). This touches the test
  unit header, the matcher unit header, `AGENTS.md`, `docs/ARCHITECTURE.md`,
  `tests/README.md` and `tools/run_mass_differential.ps1`; the history notes
  say what the oracle answered, not how its source was built.
- Further comments and docs that described the oracle or .NET without a
  reproducing run are reworded to the reproduced behaviour or drop the
  statement: the code point and case folding divergences
  (`LibPhoneNumber.MetadataCore`, `tests/LibPhoneNumber.PhoneNumberUtil.Tests.pas`),
  the C# leading zero fields (`LibPhoneNumber.MetadataFormat`), the .NET
  replacement template dialect (`LibPhoneNumber.Regex`), the C# oracle
  "loaded with the testing XML" (`docs/ARCHITECTURE.md`), and the C# naming
  note of the user guide, whose section 16 is now "Coming from Java". The
  oracle notes of the 9.0.42, 9.0.43 and 9.0.44 release notes are reworded
  in the same way and say so; the 9.0.42 note now states the reproduced
  change of the oracle's digit normalisation (609 BMP characters in 9.0.41,
  370 in 9.0.42). The AsYouTypeFormatter test header no longer names an
  oracle version of its own; the generated file records it. The oracle
  answers the library sources quote (full width extension digits, the
  TOO_LONG bound, the ten zero cap of `GetNationalSignificantNumber`) and
  the .NET `\d` / `\s` classes of the matcher unit are now script cases.

## Released versions

Newest first; each file holds the complete notes of that release.

- [9.0.45.0](docs/changelog/CHANGELOG-9.0.45.0.md) - 2026-12-14
- [9.0.44.0](docs/changelog/CHANGELOG-9.0.44.0.md) - 2026-11-29
- [9.0.43.0](docs/changelog/CHANGELOG-9.0.43.0.md) - 2026-11-09
- [9.0.42.0](docs/changelog/CHANGELOG-9.0.42.0.md) - 2026-10-28
- [9.0.41.0](docs/changelog/CHANGELOG-9.0.41.0.md) - 2026-10-23
- [0.1.0](docs/changelog/CHANGELOG-0.1.0.md) - 2026-10-19
