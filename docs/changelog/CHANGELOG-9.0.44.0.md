# 9.0.44.0 - 2026-11-29

One release of libphonenumber-pascal; the versioning scheme and the list of
all releases are in the [changelog](../../CHANGELOG.md).

Metadata refresh to upstream 9.0.44 (Java `2a2aee91ebd03897a1d3894692b3e553bff35944`,
the `v9.0.44` tag; C# `c04bd49d66d67f2bf1bcd9edc7ac0df0353c63b1`, the
`v9.0.44` tag; reference oracle NuGet `libphonenumber-csharp` 9.0.44). The
nine generated units are regenerated. The alternate format and the testing
metadata are unchanged (only the recorded source commit moves). Upstream
changed Java code in two ported classes; both changes are ported (see
"Library").

## Metadata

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

## Library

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

## Tests and tooling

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
- The oracle 9.0.44 answers two inputs differently from 9.0.43, now as Java
  (the port already did both): `IsViablePhoneNumber` rejects a number
  followed by a line feed, and `++00 49 30 1234567` (DE) parses to
  +49301234567, where 9.0.43 reported INVALID_COUNTRY_CODE.
  (`tools/check_oracle_claims.ps1 -PackageVersion 9.0.43`, added after this
  release, reproduces both; this note was reworded then to state only
  reproduced behaviour.) The pinned matcher divergences give the same oracle
  answers as with 9.0.43.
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
- The matcher documentation follows the oracle 9.0.43, which answers the
  formerly divergent inner match cases like Java (up to 9.0.42 it found no
  match or another one for them). A divergence never documented before is added: with two spaces
  before the hour the oracle finds a number in a time stamp that Java
  rejects (Java accepts one or more spaces there). (Reworded after this
  release to state only behaviour that `tools/check_oracle_claims.ps1`
  reproduces; the original note described the C# source.)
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
