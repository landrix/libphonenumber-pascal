# 9.0.41.0 - 2026-10-23

One release of libphonenumber-pascal; the versioning scheme and the list of
all releases are in the [changelog](../../CHANGELOG.md).

Built from upstream metadata release 9.0.41, like 0.1.0; the changes are in
the port.

## Features

- The two parse driver steps upstream marks `@VisibleForTesting` are public on
  `TPhoneNumberUtil`:
  `MaybeStripInternationalPrefixAndNormalize(var ANumber, APossibleIddPrefix)`
  (upstream `maybeStripInternationalPrefixAndNormalize`) returns the
  `TCountryCodeSource` and leaves the number normalised, and
  `TryMaybeExtractCountryCode(ANumber, ADefaultRegionMetadata,
  var ANationalNumber, AKeepRawInput, var APhoneNumber, out ACountryCode,
  out AError)` (upstream `maybeExtractCountryCode`) reports upstream's
  `NumberParseException` as a False result plus `TPhoneNumberParseError`. The
  default region metadata is a source bound `PPhoneMetadataRec`, `nil` for
  upstream's `null`. `Parse` and `ParseAndKeepRawInput` run through both;
  with the production metadata their results are unchanged, with the testing
  metadata CO changes as described under Fixes.
- `testMaybeStripInternationalPrefix` and `testMaybeExtractCountryCode` of
  `PhoneNumberUtilTest` are ported, with the Java expected values, into the
  testing metadata fixture `tests/LibPhoneNumber.UpstreamSuite.Tests.pas`.
- `TPhoneNumberUtil` takes an already parsed `TPhoneNumber` wherever upstream
  `PhoneNumberUtil` takes a `PhoneNumber`: new overloads `IsValidNumber(AParsed)`
  and `IsPossibleNumber(AParsed)` next to the existing string overloads, and
  the new members `IsValidNumberForRegion(AParsed, ARegion)`,
  `GetNumberType(AParsed)`, `GetRegionCodeForNumber(AParsed)`,
  `IsPossibleNumberWithReason(AParsed)`,
  `IsPossibleNumberForType(AParsed, AType)`,
  `IsPossibleNumberForTypeWithReason(AParsed, AType)` and
  `CanBeInternationallyDialled(AParsed)`. Each is a thin wrapper over the unit
  level function of `LibPhoneNumber.MetadataCore` (`CanBeInternationallyDialled`:
  `LibPhoneNumber.MetadataFormat`) with the record's calling code and national
  significant number; the region argument is canonicalised with
  `UpperCase(Trim(...))`. A caller no longer has to pass
  `(CountryCode, NationalNumberDigits)` to the low level functions. Existing
  calls are unchanged. Four production metadata tests with oracle values.

## Fixes

- `ParsePrefixAsIdd` treats an EMPTY international prefix like upstream: the
  compiled `""` is a zero length match, so the zero digit check alone decides
  (it answered False before). Only territories without an
  `internationalPrefix` attribute are affected - the nine production non
  geographical entities, which `Parse` never uses as the default region, and
  CO of the testing metadata, where a national number that does not start
  with 0 is now read as carrying a calling code (`123456` -> `+1 23456`,
  `6012345678` -> `INVALID_COUNTRY_CODE`), exactly as in Java. Production
  parse results are unchanged.
- `MaybeStripInternationalPrefixAndNormalize` compiles the prefix pattern
  before it normalises the number, as upstream: a malformed pattern raises
  `EArgumentException` and leaves the number unchanged.
- The regex layer validates every caller pattern on its own, unwrapped, before
  it compiles and caches the wrapped spelling. A malformed pattern that closes
  the wrapping group early (`)|(`, `a)|(b`) used to compile as a valid
  alternation; it is now a compile error like any other - the match and
  replace operations raise, `TryCompilePattern` answers False, and
  `FormatByPattern` skips such a user format. Metadata patterns are not
  affected. On FreePascal 3.2.2 (regexpr 0.987) the check uses the same
  counted quantifier rewrite decision as the wrapped compile, so valid
  patterns such as `a{0}`, `(?:a){6553}` and `(?:a{2}){2}` pass it there too,
  and the empty input probe validates the text it actually wraps (with `\A`
  turned into `^`). Known limitation there: `(?x)` comments are not modelled
  (KNOWN_ISSUES.md, permanent item 9).

## Tooling

- `tools/run_update_workflow.ps1` and `tools/run_pr_quick_check.ps1` run the
  FreePascal runtime gate and the FreePascal test suite once per entry of the
  new `-FpcToolchains` list, by default on the WSL FreePascal 3.2.4 AND the
  3.2.2 of the WSL distribution package (`Wsl`, `Wsl=/usr/bin/fpc`). 3.2.2
  ships regexpr 0.987, for which the regex layer has code paths of its own; a
  regexpr 0.987 crash had passed the 3.2.4-only workflow unnoticed. Every
  runtime run is compared byte for byte against one Delphi reference build.
  `-FpcToolchains Wsl` restricts both steps to 3.2.4, `-SkipFpcRuntime` and
  `-SkipFpcTests` still skip them entirely. `-RequireFpc` makes every
  unreachable configured toolchain a failure; without it each one is skipped
  with a warning (as on the GitHub runners, which have no WSL).
- `tools/run_fpc_runtime_check.ps1 -ReferenceDir <dir>` stores the Delphi
  reference there and reuses it on the next run while its fingerprint (driver
  input, driver, every unit of `src/`, compiler identity, build options) still
  matches. The FreePascal toolchain is now checked before the Delphi compiler,
  so `-RequireFpc` fails on an unreachable toolchain even without Delphi.
- New weekly GitHub workflow `.github/workflows/upstream-release-check.yml`
  with `tools/check_upstream_release.ps1`: when google/libphonenumber has a
  release newer than `Get-OraclePin`, it opens the issue "Upstream
  libphonenumber vX.Y.Z released" with the release links, whether the
  matching NuGet `libphonenumber-csharp` exists yet, and the refresh steps.
  No duplicates (matched by title); an open issue for an older release is
  closed as superseded only when it carries the script's hidden body marker.
  `-DryRun` shows what it would do.
- New `tools/run_samples.ps1`: builds every program of `samples/` with Delphi
  (`-Compiler Delphi`) or with a FreePascal toolchain (`-Compiler Fpc
  -Toolchain Wsl|Native|Mac`), runs it and compares its output with
  `samples/expected/<name>.txt`. A build warning, a non zero exit code, non
  ASCII output or a differing line fails it; `-UpdateExpected` rewrites the
  golden files. The golden files are ASCII with LF line ends
  (`.gitattributes`); the comparison turns CRLF into LF first.
- `tools/run_update_workflow.ps1` and `tools/run_pr_quick_check.ps1` run the
  samples as a step of their own (`-SkipSamples`): once on Delphi (a missing
  Delphi is a warning) and once per `-FpcToolchains` entry (`-RequireFpc`
  applies).
- The FreePascal job of `.github/workflows/quick-check.yml` builds, runs and
  compares every sample (`run_samples.ps1 -Compiler Fpc -Toolchain Native
  -RequireFpc`) instead of only running the one sample.

## Documentation

- The region canonicalisation rule is stated precisely (README,
  `KNOWN_ISSUES.md` item 3, `docs/ARCHITECTURE.md`): the facade, the
  `TAsYouTypeFormatter` constructor and `ShortNumberInfo` canonicalise; the
  low level unit functions of `LibPhoneNumber.Metadata`, `MetadataCore`,
  `MetadataFormat` and `ShortMetadata` take region codes exactly, like
  upstream.
- New user guide `docs/GUIDE.md`: installation for Delphi and Lazarus /
  FreePascal (including what an LCL application already does for UTF-8), the
  units and what they hold, core concepts (the `TPhoneNumber` fields, region
  codes, possible versus valid, no exceptions), parsing and the parse errors,
  validation, number types, every formatter, regions and example numbers,
  as-you-type formatting, short numbers, finding numbers in text, comparing,
  strings on both compilers, thread safety, a Java/C# to Pascal mapping,
  differences from upstream and a FAQ. Every output it shows is the checked
  output of a sample.
- New samples next to `PhoneNumberDemo.dpr`, one task each, all with a golden
  output: `QuickStart`, `ParseAndValidate`, `FormatNumbers`, `AsYouType`,
  `FindNumbersInText`, `ShortNumbers`, `RegionsAndExamples`.
  `PhoneNumberDemo` prints the parse error by name, validates the parsed
  record instead of parsing again and uses `NumberTypeToString`.
  `samples/README.md` lists them and states the rules for the samples.
- README restructured for users: installation, a quick start that is
  `samples/QuickStart.dpr` and compiles with both compilers (the old Delphi
  snippet used `System.SysUtils`, which FreePascal does not have), the
  FreePascal rule, links. The tests and gates, the toolchain matrix and the
  tooling requirements moved to `CONTRIBUTING.md` ("Running the tests and
  gates"); the metadata update procedure is replaced by a link to the
  maintained copy in `AGENTS.md`.
- Short user doc comments on the public declarations that had none:
  `TPhoneNumberUtil.Parse` and `Format`, every value of `TPhoneNumberFormat`
  and `TPhoneNumberParseError`, the validation, typing and lookup functions
  of `LibPhoneNumber.MetadataCore` and `LibPhoneNumber.Metadata`. The comment
  of the string `IsValidNumber` says that its region is only the default
  region of the parse. The `TAsYouTypeFormatter` constructor no longer claims
  that every public entry point canonicalises regions.
