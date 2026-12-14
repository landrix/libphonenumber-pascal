# Oracle claim cases

The data of `tools/check_oracle_claims.ps1`: every statement in the
repository about how the C# oracle (NuGet `libphonenumber-csharp`, pinned by
`Get-OraclePin`) or .NET behaves, as an input the script runs on the oracle
plus the answer recorded for it. The script loads every `*.psd1` file of this
folder; `-Source <wildcard>` restricts it to the files whose base name
matches (`-Source ShortNumberInfo*`), `-Detailed` prints every case in full.

## One source per file

Each file holds the cases of ONE place that states them - a test unit
(`PhoneNumberMatcher.Tests.psd1` for
`tests/LibPhoneNumber.PhoneNumberMatcher.Tests.pas`), the comments of `src/`
(`src.psd1`), the release notes (`changelog.psd1`), ... - so that work on
different test units never touches the same file. A source may be split over
several files with the same `Source` when one file would hold more than
`Import-PowerShellDataFile` reads (`PhoneNumberUtil.Tests.psd1` and
`PhoneNumberUtil.Tests.Accessory.psd1`); the header of each part names the
other. A file holds exactly the keys `Source` (a non empty string) and
`Cases` (at least one case); a file without cases is an error, not a pass. A
new source gets a new file:

```powershell
# Oracle claims of tests/LibPhoneNumber.Foo.Tests.pas.
@{
  Source = 'tests/LibPhoneNumber.Foo.Tests.pas'
  Cases = @(
    @{ Where = 'SomeTest_Name'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+49 30 1234567', 'DE'); Expected = 'cc=49 nsn=301234567 ext=' }
  )
}
```

The files are PowerShell data files (`Import-PowerShellDataFile`): comments
with `#`, strings in single quotes (a quote inside is doubled), `$true` /
`$false`, integers. Printable ASCII only - every other character, and `<`
itself, is written `<U+XXXX>` (4 to 6 hex digits, upper case; a
supplementary code point such as `<U+1D7CF>` becomes its surrogate pair, a
lone surrogate such as `<U+D800>` stays a lone code unit). Answers are
rendered in the same notation, code unit by code unit, so an answer holding
a supplementary character reads `<U+D835><U+DFCF>`.

## The keys of a case

| key | meaning |
| --- | --- |
| `Where` | required: the test (or the place in the source) that states it |
| `Kind` | required: what to run, see below |
| `Expected` | the value the port expects - the Java value. Exactly one of `Expected` and `JavaNote` |
| `Oracle` | the recorded oracle answer. Omitted: the oracle answers `Expected` (they agree). Given and different from `Expected`: a pinned Java-versus-oracle divergence, which the test comment has to describe |
| `JavaNote` | instead of `Expected` when there is no comparable Java/port value (a .NET regex probe, an exception type, an oracle-only method); then `Oracle` is required |
| `Since` | optional, e.g. `'9.0.43'`: older oracle releases answer differently (history notes; `-PackageVersion 9.0.42` then reports a mismatch) |
| `Name` | optional text shown as the input instead of the generated one |
| `Fields` | optional: how a `PhoneNumber` result is shown, see below |

The answer of a case is compared ordinally with `Oracle` (or `Expected`).
Each case has to produce exactly one answer; split a test into several
cases.

The keys are checked per kind before anything runs: a key the kind does not
know, a missing required key or a value of the wrong shape stops the script
with the list of malformed cases. Required, and further allowed, keys next
to `Where`, `Kind`, `Expected` / `JavaNote`, `Oracle`, `Since` and `Name`:

| kind | required | optional |
| --- | --- | --- |
| `PhoneNumberUtil`, `ShortNumberInfo`, `PhoneNumberMatcher` | `Method` | `Args`, `Fields` |
| `Find` | `Text`, `Region` | `Leniency`, `MaxTries` (integer), `Extension` (`$true` / `$false`) |
| `AsYouType` | `Region`, `Input` | `RememberAt` (distinct integers, each a zero based index into the decoded `Input`; not empty) |
| `TruncateTooLongNumber` | `Args` (one number, a `Parse` / `Keep` or hand built one - not a `NumberFormat`) | `Fields` |
| `Regex` | `Text`, `Pattern` | `Options` |
| `Methods` | `Text` | |
| `EnumNames`, `BmpDigits`, `ShortExampleSweep`, `ExampleE164RoundTripSweep` | | |

`Fields`, when given, is a non empty list of the names listed under
"Answers".

The keys of a case and of every hashtable argument are read as keys, never
as properties, so a key named `Keys` (or any other name) cannot hide the
real keys from these checks; it is simply an unknown key.

## Kinds

`PhoneNumberUtil`, `ShortNumberInfo`, `PhoneNumberMatcher`: call the method
`Method` with the arguments `Args` on `PhoneNumberUtil.GetInstance()`,
`ShortNumberInfo.GetInstance()` or the static members of `PhoneNumberMatcher`.
Public or internal, instance or static: the script finds the overload by
name and argument count, and exactly one overload must accept the
arguments. Arguments:

- a string is a string (after the `<U+XXXX>` decoding), or an enum member by
  name (`'FIXED_LINE'`, `'E164'`, `'PREMIUM_RATE'`, `'VALID'`; exactly one
  defined member name, case sensitive - no number, no comma separated list;
  the same holds for `Leniency`, `Options` and `CountryCodeSource`), or a
  `char` when it is one character long;
- an integer is any integer parameter (`int`, `long`, `ulong`);
- `@{ Parse = '<text>'; Region = 'US' }` is the `PhoneNumber` that
  `Parse` returns, `@{ Keep = '<text>'; Region = 'US' }` the one of
  `ParseAndKeepRawInput` - exactly these two keys, nothing else (an
  `Extension` next to them is an error, not dropped). The text must parse:
  such an argument is input, so a parse that throws is an error of the case,
  never its answer (a case about a parse error calls `Parse` itself);
- `@{ CountryCode = 49; Nsn = '0301234567' }` is a hand built
  `PhoneNumber`: `Nsn` sets `NationalNumber` and, for leading zeros,
  `ItalianLeadingZero` and `NumberOfLeadingZeros` - what the port's
  (country code, NSN) pair means. Explicit keys next to `Nsn`:
  `CountryCode`, `Extension`, `RawInput`, `CountryCodeSource` (enum name),
  `PreferredDomesticCarrierCode`; instead of `Nsn` also `NationalNumber`,
  `ItalianLeadingZero` and `NumberOfLeadingZeros` (`Nsn` together with one
  of these three is an error). Every value has its type, nothing is
  converted: `Nsn` is a string of ASCII digits (`'1e3'`, `''` or an integer
  are errors), `CountryCode` and `NumberOfLeadingZeros` are integers,
  `NationalNumber` a non negative integer, `ItalianLeadingZero` is `$true` /
  `$false` (not `'False'`), the other keys are strings;
- `@{ Pattern = '(\d{3})(\d{4})'; Format = '$1 $2'; ... }` is a
  `NumberFormat` (keys `Pattern`, `Format`, `LeadingDigitsPattern` - one or a
  list -, `NationalPrefixFormattingRule`,
  `NationalPrefixOptionalWhenFormatting`, `DomesticCarrierCodeFormattingRule`);
  `NationalPrefixOptionalWhenFormatting` is `$true` / `$false`, the others
  are strings; a list of them, `@(@{...}, @{...})`, is the
  `List<NumberFormat>` of `FormatByPattern`;
- `$true` / `$false` is a Boolean; any other value is an error of the case.

Examples: `Method = 'Format'; Args = @(@{ Parse = '030 1234567'; Region = 'DE' }, 'NATIONAL')`;
`Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005'; Region = 'NZ' }, '+6433316005')`;
`Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+44 20 7031 3000'; Region = 'ZZ' })`;
`Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 33; Nsn = '1000' }, 'FR')`.

`Find`: `FindNumbers(Text, Region, Leniency, MaxTries)`; `Leniency` defaults
to `VALID`, `MaxTries` to unlimited. `Extension = $true` adds the
extension of each match. A method case that calls `FindNumbers` itself
renders its matches the same way: three columns, the extension only with
`ext` in an explicitly given `Fields`.

`AsYouType`: a formatter for `Region` gets the characters of `Input` one by
one through `InputDigit`, or through `InputDigitAndRememberPosition` at the
zero based indices listed in `RememberAt`.

`TruncateTooLongNumber`: `Args = @(<number>)`, one `PhoneNumber` as above;
the oracle changes a builder of it in place, so the answer is the returned
Boolean, a space and the number afterwards (shown as `Fields` says).

Special kinds of single cases: `Regex` (`Text`, `Pattern`, `Options`; .NET
only; `Text` and `Pattern` both in the `<U+XXXX>` notation, so a `<` in a
pattern is written `<U+003C>`), `Methods` (public `PhoneNumberUtil` method names containing `Text`),
`EnumNames`, `BmpDigits`, `ShortExampleSweep` (every region's example short
number, parsed in the region; answer `examples=<n> possible=<n> valid=<n>
nsnEqualsExample=<n>`: possible and valid in that region, national
significant number equal to the example), `ExampleE164RoundTripSweep`
(every example number of the phone metadata, written in E164, parsed in its
own region - `001` for a non geo entity - and formatted back as E164; answer
`examples=<n> roundTrip=<n> valid=<n>`).

## Answers

Only an exception thrown by the oracle (or .NET) code the case runs - the
method called, the enumeration of its result, the formatter, the matcher -
is an answer. Everything the script does around it is not: building and
converting the arguments, binding the overload, rendering the result and any
error of the script itself. The script sets `Set-StrictMode -Version Latest`
for itself, so it behaves the same whatever strict mode the caller set, and
a missing property is a case error, never an answer.

| result | answer |
| --- | --- |
| string | itself |
| Boolean, enum, number | `True` / `False`, the member name, the decimal value |
| `PhoneNumber` | `cc=<CountryCode> nsn=<GetNationalSignificantNumber> ext=<Extension>`; `Fields` picks others, in its order, from `cc`, `nn` (NationalNumber), `nsn`, `ext`, `ilz` (ItalianLeadingZero), `lz` (NumberOfLeadingZeros), `raw` (RawInput), `ccs` (CountryCodeSource), `pdcc` (PreferredDomesticCarrierCode) and the formatted number `E164`, `INTERNATIONAL`, `NATIONAL`, `RFC3966` |
| `NumberParseException` | `error=<ErrorType>`; with `message` in `Fields` also ` message=<Message>` |
| other exception | `exception=<type name of the innermost exception>` |
| error of the case | a mismatch `<case error: ...>`: an argument that cannot be built (a number argument that does not parse, an unknown key), no or several fitting overloads, a value that does not convert, a result that cannot be rendered |
| match (`Find`, `FindNumbers`) | `start\|rawString\|E164` (`\|extension` added with `Extension = $true`, or with `ext` in an explicit `Fields` of a method case), matches joined with ` ; `, the empty string for none |
| `AsYouType` | the output after each character, joined with ` \| `; with `RememberAt` followed by ` ; remembered=<GetRememberedPosition()>` |
| other sequence | the elements joined with ` ; `; a set is sorted ordinally first |
| null | `null` |

## Adding cases

Write the case with the test's expected value as `Expected`, run
`pwsh -NoProfile -File tools/check_oracle_claims.ps1 -Source <file>`, and
look at every mismatch: if the oracle agrees with the test, the case is done.
If it differs, do NOT change the test: decide from the Java source what Java
answers. Test Java-correct, oracle different: a pinned divergence - add
`Oracle` with the oracle's answer and describe it in the test comment (Java
trace, oracle answer, this script) and in the docs listing the divergences
(`AGENTS.md` "Test Expectations"). Port different from Java: a port bug, to
be decided before anything else changes.
