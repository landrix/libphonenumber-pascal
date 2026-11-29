# Changelog

All notable changes to this repository are documented in this file.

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

## 9.0.44.0 - 2026-11-29

Metadata refresh to upstream 9.0.44 (Java `2a2aee91ebd03897a1d3894692b3e553bff35944`,
the `v9.0.44` tag; C# `c04bd49d66d67f2bf1bcd9edc7ac0df0353c63b1`, the
`v9.0.44` tag; reference oracle NuGet `libphonenumber-csharp` 9.0.44). The
nine generated units are regenerated. The alternate format and the testing
metadata are unchanged (only the recorded source commit moves). Upstream
changed Java code in two ported classes; both changes are ported (see
"Library").

### Metadata

- BF: fixed line becomes every 8 digit number starting with 20, 24 or 25
  (`2[045]\d{6}`) instead of a list of 4 digit prefixes.
- CN: the 8 digit 1010 format gets a space in its carrier code formatting
  rule (`$CC $FG`, was `$CC$FG`); a format comment is corrected.
- DZ: mobile 565 added.
- EE: 7 digit mobile 5460 and 5470 added; the leadingDigits of the
  `(\d{3})(\d{4})` format follow.
- GY: fixed line 510, 511, 512 and 515 added (only 516 before); 510 and 511
  leave mobile, mobile 788 and 789 are added; the voip description (515) is
  removed together with its example number 5151234.
- HK: mobile 8450 and 8451 added.
- KR: uan 1551, 1555, 1844 and 1866 added.
- NO: 8 digit numbers starting with 4 or 9 are formatted `XXX XX XXX` (the
  format that had leading digit 8 only); the `XX XX XX XX` format keeps
  `[235-7]`.
- NZ: premium rate numbers starting with 1 are now only the 11 range, with
  10 to 14 digits (`11\d{8,12}`; possible lengths 7 to 14, was 7 to 10).
  Before, premium rate had the 10 digit numbers 11, 13, 14, 15, 17, 18 and 19
  (`1[13-57-9]\d{5}` followed by the shared `\d{3}`); the 10 digit 13-19
  numbers are gone, the 10 digit 11 numbers stay, and 11 numbers of 11 to 14
  digits are new. The general description follows: the 10 digit numbers
  starting with 10 or 12-19 leave it, 11 with 11 to 14 digits enters, the
  other leading digits keep their lengths. A new national format
  `(\d{2})(\d{3})(\d{3})(\d{2,6})` (leading digit 1) replaces the leading
  digit 1 of the `(\d{2})(\d{3,4})(\d{4})` format, which keeps `2[028]`.
- PA: fixed line 436 added.
- PK: mobile 39 added.
- RU: mobile becomes `9\d{9}`, which fills the only gaps of the old pattern:
  9300 followed by 00-04, 06-09, 38, 39, 65-68 or 81-83.
- SN: mobile 79 added completely (only 790 before).
- YE: mobile 72 added.

Short number metadata (CR, KR, NZ, TW):

- CR: the 3 digit short codes are unchanged. The 4 digit shortCode list
  gains 1001, 1002, 1010, 1011, 1020, 1021, 1028, 1040, 1048, 1100, 1101,
  1105, 1121, 1122, 1125, 1132-1134, 1147-1149, 1155, 1161, 1165, 1169, 1176,
  1180, 1194, 1213, 1215, 1221, 1311, 1322, 1411, 1421, 1520, 1550, 1734 and
  1818, and loses 1029, 1110, 1112, 1137, 1175, 1189, 1197, 1255, 1400, 1406,
  1551, 1718, 1777, 3855, 5030, 5049 and 5510. The already valid short code
  1022 becomes toll free and emergency (possible lengths 3,4). The general
  description drops the leading digits 3 and 5, and the smsServices
  description (385x, 503x, 504x, 551x) is removed together with its example
  number 3850.
- KR: the 8 digit shortCode numbers 1551xxxx, 1555xxxx, 1844xxxx and
  1866xxxx are removed (1811xxxx stays) - they move to the phone metadata as
  uan, see above; smsServices narrows from 155xxxxx, 181xxxxx, 184xxxxx and
  186xxxxx to 181xxxxx, example number 18100000 (was 15500000).
- NZ: shortCode and smsServices accept every 4 digit 13xx number (1371 /
  137x before).
- TW: shortCode 1910, 1911, 1925 added; toll free 1910 and 1911 added;
  standard rate narrows from 191x to 1919. The new expandedEmergency element
  (1925) is not read by upstream `BuildMetadataFromXml` and not generated.

### Library

- `LibPhoneNumber.ShortNumberInfo` caps the leading zeros of the national
  number at ten, as upstream `ShortNumberInfo.getNationalSignificantNumber`
  does since 9.0.44 ("Defensively cap the number of leading zeros"). The new
  private `NationalSignificantNumber` applies it at every entry point where
  upstream calls that method (`IsPossibleShortNumber*`,
  `IsValidShortNumberForRegion`, `GetExpectedCostForRegion`,
  `IsCarrierSpecific*`, `IsSmsServiceForRegion` and the region list lookup).
  It changes answers for parsed numbers: `+86 00000000000012` (eleven leading
  zeros after the national prefix) is now a possible short number, as in Java
  and the oracle 9.0.44. Upstream's second guard, a count <= 0, has no
  counterpart: the record carries the zeros as digits.
- Upstream rewrote `RFC3966_DOMAINLABEL` and `RFC3966_TOPLABEL` to remove
  catastrophic backtracking. The accepted language is unchanged, and the
  port checks the domain name with a linear scanner, not with a regex, so
  only the comment that quotes the upstream patterns changes
  (`LibPhoneNumber.MetadataCore`).

### Tests and tooling

- New upstream tests ported: `testParseRFC3966PhoneContextDomainname`
  (`Test_ParseRFC3966PhoneContextDomainname`; the asserts on
  `RFC3966_DOMAINNAME_PATTERN` go through `IsPhoneContextValid`, which is that
  check for a value without a leading plus sign) and
  `testOutOfRangeNumberOfLeadingZeros` (`Test_OutOfRangeNumberOfLeadingZeros`,
  in the record form). `PhoneNumberUtilTest` is ported 118/122,
  `ShortNumberInfoTest` 29/29.
- New `LeadingZeros_AreCappedAtTen` in `tests/LibPhoneNumber.ShortNumberInfo.Tests.pas`,
  values from the oracle 9.0.44. 571 tests.
- The example number corpus shrinks from 1141 to 1140 (the GY voip example is
  gone), the production national number patterns from 1428 to 1427, and the
  format inventory grows from 964 (758 national + 206 international) to 965
  (759 + 206), 962 of them usable by the AsYouTypeFormatter (was 961). The
  short number example numbers go from 961 to 960 and the present short number
  descriptions and patterns from 1202 to 1201 (CR smsServices). The inventory
  counts in the tests, the `-ExpectedCaseCount` default of
  `tools/run_mass_differential.ps1` and the counts in the tool comments follow.
- The reference cases refreshed from the oracle 9.0.44 differ in two auto
  example cases, the NO and SJ mobile examples 40612345 and 41234567, now
  formatted `406 12 345` / `412 34 567` (NO format change above);
  `tests/data/aytf_reference_cases.json`, regenerated with
  `tools/generate_aytf_cases.ps1`, differs only in the recorded oracle
  version. Samples and their golden outputs are unchanged.
- The oracle 9.0.44 changes C# code outside the matcher: the RFC3966 domain
  name check as upstream, `IsViablePhoneNumber` requires the whole input
  (`\z`, a trailing line feed no longer passes), and the country code retry
  strips every leading plus sign, as Java (the port already did both). The C#
  `PhoneNumberMatcher` is unchanged, so the documented matcher differences
  stand.
- New `tools/check_readme_quickstart.ps1`: the ```` ```pascal ```` block of
  the `## Quick start` section of `README.md` must be `samples/QuickStart.dpr`
  verbatim (line ends normalised, a final line end ignored, everything else
  exact). A difference fails with the first differing line and both
  versions; a missing heading or block fails too. Text only, no compiler;
  Windows PowerShell 5.1 and `pwsh`. `tools/run_samples.ps1` runs it first,
  whatever the compiler (`-SkipReadmeCheck` opts out); the update workflow
  and the quick check run it once, with the Delphi samples run, and so do
  both CI jobs (the Windows `quick-check` job, where the Delphi samples are
  then skipped, and the `freepascal` job).
- The matcher documentation follows the oracle 9.0.43: the C#
  `PhoneNumberMatcher` no longer has its older `extractInnerMatch` and no
  longer tests `PUB_PAGES` in `extractMatch`, so three of the five documented
  differences remain. A fourth, never documented before, is added: the C#
  `TIME_STAMPS` allows exactly one space before the hour, Java one or more.
  The header of `tests/LibPhoneNumber.PhoneNumberMatcher.Tests.pas`, the
  matcher unit header, `AGENTS.md`, `docs/ARCHITECTURE.md`, `tests/README.md` and
  `tools/run_mass_differential.ps1` say so. The five former divergence tests
  are renamed, with unchanged expected values:
  `Divergence_SlashInnerMatchIsFoundLikeJava` ->
  `InnerMatch_SlashReleasesTheNumbersOnBothSides`,
  `Divergence_BracketInnerMatchIsFoundLikeJava` ->
  `InnerMatch_BracketGroupsAreFoundOneByOne`,
  `Divergence_DoubledOpeningBracketFallsBackToTheInnerMatch` ->
  `InnerMatch_DoubledOpeningBracketFallsBackToTheBracketGroup`,
  `Divergence_WideHyphensSplitTheCandidateLikeJava` ->
  `InnerMatch_WideHyphensSplitTheCandidate`,
  `Divergence_SlashRunIsConsumedAsAWholeLikeJava` ->
  `InnerMatch_SlashRunIsConsumedAsAWhole`. Their oracle notes, and those of
  `InnerMatch_FindIsRepeatedOnTheSameCandidate` and
  `InnerMatch_MaxTriesIsSpentInsideTheInnerExtraction`, record that the
  oracle 9.0.43 gives the Java answer.
- New pinned Java-versus-oracle divergence test
  `TimeStamps_SeveralSpacesBeforeTheHour` (568 tests, 53 in
  `TPhoneNumberMatcherTests`): `2012-01-02  08:00` (two spaces) is a time stamp
  in Java and the port, so nothing is found under VALID and POSSIBLE; the
  oracle 9.0.43 finds `2012-01-02  08` as +12012010208.
  The FreePascal runtime gate runs the text as well (matcher text list of
  `tools/fpcruntime/PhoneNumbersFpcRuntime.dpr`; counts in the manifest).

## 9.0.43.0 - 2026-11-09

Metadata refresh to upstream 9.0.43 (Java `86ea33cee5c22ab7e23b3de368e7cc7fa439a2b7`,
the `v9.0.43` tag; C# `b1d2be7422defe0ccf125eecac389f42e12f6d1b`, the
`v9.0.43` tag; reference oracle NuGet `libphonenumber-csharp` 9.0.43). The
nine generated units are regenerated; upstream changed no Java code between
9.0.42 and 9.0.43, so the port itself is unchanged. The short number, the
alternate format and the testing metadata are unchanged (only the recorded
source commit moves).

### Metadata

- BJ: the uan (81, 8 digits) and voip (857[58], 8 digits) descriptions are
  removed together with their example numbers 81123456 and 85751234; the
  general description keeps only the 10 digit 01 numbers, and the 8 digit
  format `(\d{2})(\d{2})(\d{2})(\d{2})` (leading digit 8) is dropped.
- CN: no number range changes. The national formats are reordered and their
  leadingDigits simplified (for example `[48]00` becomes `[48]0`, `950`
  becomes `9`), and the 7 digit 10100 numbers get a format of their own,
  `(\d{2})(\d{5})` (before they fell under `(\d{2})(\d{5,6})`); 17 formats
  become 18.
- DE: mobile 15410 (11 digits) added; the leadingDigits of the
  `(\d{5})(\d{6})` format follow (1541).
- EC: mobile 930, 931 and 932 added (939 was already there).
- ET: mobile 7000 added (the 70 range excluded 7000 before).
- GE: mobile 50888 added.
- LA: the 10 digit mobile ranges 302 and 304 removed (the 9 digit 30 mobile
  numbers are unchanged); the general description no longer has 10 digit
  numbers starting with 3, and the 10 digit format applies to leading digit 2
  only.
- RO: mobile 600, 62 and 6300 removed, so no 9 digit number starting with 6
  remains; the general description and the `(\d{3})(\d{3})(\d{3})` format
  drop the leading 6.
- ZW: every 7 digit fixed line number is removed (prefixes 13, 20, 222, 227,
  228, 2292, 248, 2583, 271-277, 375, 376, 5483, 55, 67, 68); fixed line now
  has only the 9 digit ranges, which are unchanged, and the local only lengths
  become 6 and 7 instead of 3 to 6. The fixed line example number changes from
  1312345 to 202012345. Mobile 751 added. The three short national formats
  `(\d{2})(\d{3,5})`, `(\d{3})(\d{3,5})` and `(\d{4})(\d{3,5})` are dropped.

### Tests and tooling

- The example number corpus shrinks from 1143 to 1141 (the two BJ examples are
  gone), the production national number patterns from 1430 to 1428, and the
  format inventory from 966 (761 national + 205 international) to 964 (758 +
  206), 961 of them usable by the AsYouTypeFormatter (was 963): the inventory
  counts in `tests/LibPhoneNumber.Metadata.Tests.pas`,
  `tests/LibPhoneNumber.MetadataCore.Tests.pas` and
  `tests/LibPhoneNumber.AsYouTypeFormatter.Tests.pas`, the `-ExpectedCaseCount`
  default of `tools/run_mass_differential.ps1` and the counts in the tool
  comments follow.
- The oracle 9.0.43 changes C# code in `PhoneNumberMatcher` (inner match
  recovery with the six Java INNER_MATCHES patterns, PUB_PAGES tested in
  `parseAndVerify` and spelled ASCII only, as Java), `PhoneNumberMatch.ToString`,
  the ordinal ordering of the prefix map storage of the geocoder and carrier
  mapper, and E164 formatting of a negative country code. No expected value
  changes: the reference cases, the mass differential and the AYTF cases are
  unaffected; `tests/data/aytf_reference_cases.json`, regenerated with
  `tools/generate_aytf_cases.ps1`, differs only in the recorded oracle version.
  The pinned Java-versus-oracle matcher divergences of
  `tests/LibPhoneNumber.PhoneNumberMatcher.Tests.pas` keep their Java values;
  the 9.0.43 oracle now gives the same answers for them.
- Samples and their golden outputs are unchanged.
- `tools/refresh_vendor_versions.ps1` pins upstream RELEASES: it fetches the
  tags of both vendor clones and checks out the release tag `vX.Y.Z` as a
  detached HEAD - by default the highest `vX.Y.Z` tag of google/libphonenumber,
  `-Version X.Y.Z` for another one - in both clones, instead of fast-forwarding
  them to master (the Java release commit is not on master, upstream squashes
  its maven release commits). A missing libphonenumber-csharp tag (C# release
  and NuGet package not published yet) or an unknown version stops the script
  before either clone is touched; a clone with local modifications is refused,
  and when the second checkout fails the first clone is put back where it was;
  a `Get-OraclePin` that differs from the release checked out is a warning.
  `-SkipPull` is unchanged.
- The same script now runs under Windows PowerShell 5.1, as `AGENTS.md`
  prescribes: git's progress output on stderr no longer aborts it; the exit
  code decides. The issue text of `tools/check_upstream_release.ps1`
  describes the new behaviour.

## 9.0.42.0 - 2026-10-28

Metadata refresh to upstream 9.0.42 (Java `8d8d75272c351b60b87163db5328e439c53a6b56`,
the `v9.0.42` tag; C# `dcaee5a42ab993d26a4bac47ef1cac4f1150ade2`; reference
oracle NuGet `libphonenumber-csharp` 9.0.42). The nine generated units are
regenerated; upstream changed no Java code between 9.0.41 and 9.0.42, so the
port itself is unchanged.

### Metadata

- AU, CC, CX: mobile ranges 496[0-4] added.
- AX, FI: the mobile range 4946 is removed.
- BW: the fixed line and mobile ranges are rewritten (mobile still excludes
  70 and parts of 79), the separate voip description (79...) is gone, and the national
  formats change accordingly. Short numbers: the shortCode, tollFree,
  carrierSpecific and emergency descriptions are rewritten (new example
  numbers 100, 110, 100, 111; possible lengths 3 to 5).
- CN: fixed line and shared cost ranges and the national formats are reworked
  (the 1010 carrier and 16[08] premium formats get formats of their own, the
  `(\d{4})(\d{3})(\d{4})` format is dropped).
- CO: mobile ranges 3[0-35]x and 9101 are regrouped (9101 removed), the
  national formats follow; short numbers: carrierSpecific and smsServices take
  six digit codes.
- CR: fixed line 20 narrowed to 2010; voip 200[0-3] added.
- CV: mobile 57 added. DK: mobile and fixed line 37 removed.
- ES: mobile 59010[0-2] and 590600 removed, general description narrowed.
- GH: fixed line ranges reworked (new 3181, 3285, 3381, 3284, 308x, 309x, 3060).
- GY: fixed line 516 and mobile 768, 781 added.
- IN: fixed line 796 removed, a few mobile ranges changed, national formats
  and the alternate formats of +91 (796) adjusted.
- KE: mobile 13[5-9], 146 added. KW: mobile 5999 added.
- PG: voip 206 added. PY: mobile 9881 added.
- RU: mobile 9xx narrowed (part of 93 removed). SH: mobile 9 added.

### Tests and tooling

- The example number corpus shrinks from 1144 to 1143 (the BW voip example is
  gone) and the production national number patterns from 1431 to 1430: the
  inventory counts in `tests/LibPhoneNumber.Metadata.Tests.pas` and
  `tests/LibPhoneNumber.MetadataCore.Tests.pas`, and the `-ExpectedCaseCount`
  default of `tools/run_mass_differential.ps1`, follow.
- The oracle 9.0.42 carries three C# code fixes (decimal digit normalisation
  as Java's `Character.digit`, formatting buffer sizes); the reference cases,
  the AYTF cases and the mass differential are unchanged by them.
  `tests/data/aytf_reference_cases.json`, regenerated with
  `tools/generate_aytf_cases.ps1`, differs only in the recorded oracle version.
- Samples and their golden outputs are unchanged.

## 9.0.41.0 - 2026-10-23

Built from upstream metadata release 9.0.41, like 0.1.0; the changes are in
the port.

### Features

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

### Fixes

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

### Tooling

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

### Documentation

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

## 0.1.0 - 2026-10-19

First release of the Pascal port of libphonenumber, built from upstream
metadata release 9.0.41.

The port grew out of a development line of
[LibPhonenumber-for-Delphi](https://github.com/landrix/LibPhonenumber-for-Delphi),
the .NET based wrapper. This repository starts as one fresh tree without that
history; the .NET bridge is not part of it.

### Features

- The port of `PhoneNumberUtil`, in three layers (see
  `docs/ARCHITECTURE.md`). The facade `TPhoneNumberUtil`
  (`LibPhoneNumber.PhoneNumberUtil`): parsing (`Parse`,
  `ParseAndKeepRawInput`, including the RFC3966 `tel:` / `phone-context` /
  `isub` forms, the complete extension pattern, Unicode decimal digits and
  vanity numbers), `IsPossibleNumber` / `IsValidNumber` on a string, every
  format (`E164`, `INTERNATIONAL`, `NATIONAL`, `RFC3966`, out of country,
  carrier code, by pattern, in original format, for mobile dialing, keeping
  alpha characters), the three `IsNumberMatch` overloads, and the accessory
  API (supported types, `IsNumberGeographical`, area code and national
  destination code lengths, mobile token, national significant number, the
  example number family, `TruncateTooLongNumber`, `IsAlphaNumber`). The
  unit functions of `LibPhoneNumber.MetadataCore` take calling code and
  national number: the `IsPossibleNumber*` / `IsValidNumber*` families (with
  reason, for type, for region), `GetNumberType` and the region resolution.
- `TAsYouTypeFormatter` (`LibPhoneNumber.AsYouTypeFormatter`): the port of
  `AsYouTypeFormatter`, including remembered positions.
- `LibPhoneNumber.ShortNumberInfo`: the port of `ShortNumberInfo` (possible and
  valid short numbers, expected cost, emergency numbers, carrier specific
  numbers, SMS services, example short numbers).
- `FindNumbers` / `TPhoneNumberMatcher` (`LibPhoneNumber.PhoneNumberMatcher`):
  the port of `PhoneNumberMatcher` with all four leniency levels; the grouping
  levels consult the alternate format metadata.
- Metadata generator `tools/generate_metadata.ps1`, a port of upstream
  `BuildMetadataFromXml.java`, producing nine units from four upstream XMLs
  (production, short number, test and alternate format metadata).
- Delphi and FreePascal (3.2.2, 3.2.4, 3.3.1) from the same source.

### Verification

- The four central upstream test classes ported against the upstream TEST
  metadata, and production tests whose expected values come from the C#
  oracle `libphonenumber-csharp` 9.0.41.
- Mass differential against the oracle over every example number, metadata
  length compare gate against the upstream XML, FreePascal compile gate and a
  FreePascal runtime gate that compares a Delphi and a FreePascal build of one
  driver byte for byte.
- A console sample in `samples/` for both compilers.

### Tests on Delphi and FreePascal

- The suite runs without DUnitX (which the initial import still used), on a small test layer of its own in
  `tests/framework/`: `TTestCase` with virtual `Setup` / `TearDown`, tests as
  PUBLISHED methods found through the published method table (the Delphi
  layout and the packed / aligned layouts of FreePascal 3.2 / 3.3 are handled
  and cross-checked against `MethodAddress`), explicit `RegisterTest`, an
  `Assert` class source compatible with the DUnitX subset the suite uses, a
  console runner (`--filter`, `--junit`, `--verbose`, `--list`; exit code 0
  only when everything passed) and a minimal JSON reader that replaces
  `System.JSON`.
- One test program, `tests/LibPhoneNumberTests.dpr` (+ `.dproj`), for both
  compilers; it replaces `DUnitXCmdTest` and `DUnitXGuiRunner`. The test units
  were converted mechanically (attributes dropped, tests moved to `published`,
  `Setup` / `TearDown` as overrides). Beyond that: `{$MODE DELPHI}`,
  `{$CODEPAGE UTF8}` and `{$WARN 4105 OFF}` for FreePascal in every test unit;
  `System.IOUtils` / `System.JSON` replaced by the test layer; the data file
  lookup shared (`FindTestDataFile`, which also searches from the current
  directory); `TRegEx` in `LibPhoneNumber.Metadata.Tests` replaced by the
  port's regex layer on FreePascal only; and a handful of test-local lengths
  and offsets (the `CodePoints` helper, two string length preconditions, the
  match region of the upstream matcher helper) measured on the UTF-16 form,
  because on FreePascal `string` is UTF-8.
- `tools/run_fpc_tests.ps1` builds and runs the suite with FreePascal
  (`-Toolchain Wsl | Native | Mac`, `-FpcPath`, `-JUnit`, `-Filter`,
  `-BuildOnly`, `-RequireFpc`); `Native` also works under `pwsh` on Linux and
  macOS. The toolchain helpers it shares with `run_fpc_runtime_check.ps1`
  moved into `tools/fpc_toolchains.ps1`. `tools/run_delphi_tests.ps1` builds
  the new program and takes `-JUnit` and `-Filter`.
- `run_update_workflow.ps1` runs the FreePascal suite as a step of its own
  (`-SkipFpcTests`; `-RequireFpc` applies), and so does
  `run_pr_quick_check.ps1`.
- CI: a second job on Ubuntu 24.04 installs the distribution's FreePascal
  (3.2.2, x86_64) and runs the compile check, the whole suite with its JUnit
  report as an artifact, and the sample.

### Contributing

- `CONTRIBUTING.md` (where data issues go, the rules for changes, the checks
  before a pull request, Apache-2.0 inbound = outbound), issue templates for
  port bugs and feature requests with a contact link that routes metadata
  problems upstream (`.github/ISSUE_TEMPLATE/`), and a pull request template.

### Fixed before the release

- Regex layer on FreePascal 3.2.2: regexpr 0.987 answers "no match" for an
  EMPTY input whatever the pattern, while java.util.regex matches a pattern
  that can match the empty string against `""`. For an engine older than 1.0
  the layer now decides the empty input with a probe at the end of a one
  character input in multi line mode (`EmptyInputMatches`; `\A` rewritten to
  `^`), which keeps anchors inside the pattern exact, in all four operations;
  the two shapes it still answers wrongly on an empty input (a `(?-m)` group,
  a `(?#...)` comment with `[` before `\A`) occur in no metadata pattern
  (KNOWN_ISSUES.md, permanent item 8).
  Found by the FreePascal run of `EmptyInput_MatchesAPatternThatAllowsIt`,
  which now also covers the prefix match with groups, `find()`, both replace
  operations and anchored shapes (`a*$`, `(?:x|$)`, `^$`, `\Aa*`, `\b`,
  `\B`); the runtime gate driver probes the same shapes on Delphi and
  FreePascal. Delphi and regexpr 1.x are unchanged.
- Test runner: `--filter` without a non-empty entry is a usage error; an
  inherited published test runs once, as the concrete fixture's method.
  Relative `-WorkDir` / `-JUnit` paths of the FreePascal scripts (and of
  `run_delphi_tests.ps1`, `run_mass_differential.ps1`, `run_benchmark.ps1`)
  are made absolute first.
