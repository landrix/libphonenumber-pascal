# 9.0.45.0 - 2026-12-14

One release of libphonenumber-pascal; the versioning scheme and the list of
all releases are in the [changelog](../../CHANGELOG.md).

Metadata refresh to upstream 9.0.45 (Java `d83a966ea2ce860babec9da1693a0aa822f9f441`,
the `v9.0.45` tag; C# `50acea34117218550e28fdd3c288e97ec8c59070`, the
`v9.0.45` tag; reference oracle NuGet `libphonenumber-csharp` 9.0.45). The
nine generated units are regenerated. The alternate format and the testing
metadata are unchanged (only the recorded source commit moves). Upstream
changed Java code in two ported classes; the changes are ported (see
"Library").

## Metadata

- AR: fixed line 29722 (10 digits) and mobile 929722 (11 digits) added; the
  other rewrites of both patterns leave the accepted numbers unchanged.
- CR: `nationalPrefixForParsing` (the carrier selection codes) becomes
  `19(?:0[01589]|1[129]|20|5[45]|6[56]|75|88|99)`: 1905, 1909, 1911, 1912,
  1954, 1955, 1965, 1975 and 1988 are added, 1902, 1904, 1906, 1910 and 1977
  are removed (1900, 1901, 1908, 1919, 1920, 1966 and 1999 stay).
- DO: the 10 digit numbers 809200xxxx and 809202xxxx move from fixed line and mobile to toll free.
- DZ: fixed line 42 and 47 added (8 digits; 40, 41, 43-46, 48 and 49 were
  there before).
- GE: mobile 50015-50018 and 50080-50085 added.
- GY: mobile 778 and 779 added (of the 77 range only 770 before).
- HN: fixed line 2758 added.
- IE: the 81 numbers (uan) share the `(\d{3})(\d{3})(\d{3})` format of the 70
  numbers and its national prefix formatting rule `$NP$FG`, so their national
  format loses the brackets (`0818 123 456`, was `(0818) 123 456`); one
  national format less.
- MR: mobile 77 added (8 digits), with the general description and the
  leading digits of the only format (`[2-478]`).

Short number metadata (CR):

- CR: the general description admits leading digit 4; shortCode 1500, 1599,
  1600, 1789, 4004 and 4141 added, 1975 removed; a new smsServices
  description `4(?:00|14)\d` with the example number 4000.

## Library

- `LibPhoneNumber.PhoneNumberMatcher`: `AllNumberGroupsRemainGrouped` skips
  the country code only when the candidate contains it, as upstream
  `allNumberGroupsRemainGrouped` does since 9.0.45. Before, a country code
  that was not in the candidate moved the start of the group search to its
  own length minus one (`indexOf` = -1), and a grouping that should match
  could be rejected.
- `LibPhoneNumber.PhoneNumberMatcher`: the `TIME_STAMPS_SUFFIX` check no
  longer copies the whole rest of the text per time stamp like candidate.
  Upstream 9.0.45 matches the suffix in place (`Matcher.region`) instead of
  on a substring; the port copies the three code units the fixed width
  pattern can look at. Same answers; a text of many time stamps is no
  longer quadratic (the new upstream test below took 14 s on FreePascal
  before, 0.4 s after).
- Upstream `normalize` counts the letters with `hasAtLeastThreeAlphaChars`
  instead of matching `VALID_ALPHA_PHONE_PATTERN`. The port has always
  counted (`IsValidAlphaPhone`), so it now agrees with Java on every input;
  before, it differed from Java 9.0.44 on a value with a line terminator,
  which the old pattern (no DOTALL) rejected whatever its letters. Only
  comments change (`LibPhoneNumber.MetadataCore`).

## Tests and tooling

- New upstream tests ported, with the Java values:
  `testNormaliseLongNumericInputDoesNotThrow`
  (`Test_NormaliseLongNumericInputDoesNotThrow`),
  `testAllNumberGroupsRemainGroupedCountryCodeNotInCandidate` (failed before
  the fix above) and `testTimeStampsSuffixAndLargeInput`.
  `PhoneNumberUtilTest` is ported 119/123, `PhoneNumberMatcherTest` 47/48.
  574 tests.
- The format inventory shrinks from 965 (759 national + 206 international) to
  964 (758 + 206), 961 of them usable by the AsYouTypeFormatter (was 962), the
  IE format merge above. The short number example numbers go from 960 to 961
  and the present short number descriptions and patterns from 1201 to 1202
  (CR smsServices). The inventory counts in the tests follow; the example
  number corpus stays at 1140.
- The reference cases refreshed from the oracle 9.0.45 are unchanged;
  `tests/data/aytf_reference_cases.json` is not regenerated. Samples and
  their golden outputs are unchanged.
- The changelog is filed per release from this release on: each release
  has its own file `docs/changelog/CHANGELOG-X.Y.Z.N.md`, and `CHANGELOG.md`
  keeps the versioning scheme, an `Unreleased` section and the list of
  released versions. The history up to 9.0.44.0 is split into such files
  once, with unchanged content (only the heading levels move up one).
  `AGENTS.md` ("Releases", "Vendor Update Workflow") describes the
  procedure.
- The pinned Java-versus-oracle divergence
  `TimeStamps_SeveralSpacesBeforeTheHour` is re-checked: the oracle 9.0.45
  still finds `2012-01-02  08` (two spaces) and nothing in the one space
  form.
