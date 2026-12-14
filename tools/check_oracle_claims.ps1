param(
  # Empty means "the canonical pin"; see tools/oracle_helpers.ps1, Get-OraclePin.
  [string]$PackageId = "",
  [string]$PackageVersion = "",
  [string]$TargetFramework = "",
  [string]$OracleRoot = ""
)

<#
  Reproduces the statements this repository makes about the behaviour of the
  C# reference oracle (and of .NET) in comments, docs and release notes:
  above all the pinned Java-versus-oracle divergences, whose test expects the
  JAVA value and records the oracle answer next to it, plus the further
  oracle answers quoted outside the test expectations, and - with
  -PackageVersion - the history notes about older oracle releases.

  NOT covered (open): the hand written test expectations that their units
  record as computed with the oracle (matcher, ShortNumberInfo, MetadataCore,
  PhoneNumberUtil and AsYouTypeFormatter tests). No script re-runs those yet.
  Generated expectations (tests/data/reference_cases_java_csharp.json,
  tests/data/aytf_reference_cases.json) and the mass differential are oracle
  runs of their own.

  Each case names the place that quotes it, the Java/port value and the
  recorded oracle answer. The script runs the oracle on each input and
  compares the result with the recorded answer, ordinally. A mismatch means
  the oracle changed (a divergence was fixed, or the oracle answers
  differently), and the place named in the case has to be revisited together
  with this table. Exit code 1 on a mismatch, 0 otherwise.

  Run it on every metadata refresh, after the oracle pin moved (AGENTS.md,
  "Vendor Update Workflow"). -PackageVersion runs it against another cached
  package version; the history notes in the docs ("up to 9.0.42 the oracle
  found no match") are reproduced that way: the cases tagged "since 9.0.4x"
  then report the older answers as mismatches.

  Answer notation: a FindNumbers result is start|rawString|E164 per match,
  joined with " ; ", the empty string for no match; a parse result is
  "cc=<code> nsn=<GetNationalSignificantNumber> ext=<extension>" or
  "error=<ErrorType>"; a Boolean is True / False. Every answer is shown with
  each character outside printable ASCII, and "<" itself, written as
  <U+XXXX>, so the recorded answers below are plain ASCII.

  The oracle assembly is the cache tools/generate_reference_cases.ps1 restores
  (tools/.nuget-oracle/); run that script first if the cache is missing.
  Requires PowerShell 7 (pwsh) because the oracle targets net8.0.
#>

$ErrorActionPreference = "Stop"

. (Join-Path $PSScriptRoot "oracle_helpers.ps1")

$PackageId = Resolve-OraclePinValue -Value $PackageId -Name "PackageId"
$PackageVersion = Resolve-OraclePinValue -Value $PackageVersion -Name "PackageVersion"
$TargetFramework = Resolve-OraclePinValue -Value $TargetFramework -Name "TargetFramework"

if ($PSVersionTable.PSEdition -eq "Desktop") {
  throw "This script requires PowerShell 7+ (pwsh); the NuGet oracle targets '$TargetFramework'."
}

$OracleRoot = Get-OracleCacheRoot -Root $OracleRoot
$assemblyPath = Get-OracleAssemblyPath -Root $OracleRoot -Id $PackageId -Version $PackageVersion `
  -Framework $TargetFramework -NoRestore -Quiet
$loadedOracle = Import-OracleAssembly -AssemblyPath $assemblyPath -ExpectedPackageVersion $PackageVersion -Quiet

Write-Host ("Oracle claims - {0} {1} (assembly {2})" -f $PackageId, $PackageVersion, $loadedOracle.Version)

# Code points as a string; supplementary ones become their surrogate pair.
# Lone surrogate code units are passed through as such.
function Join-CodePoints {
  param([int[]]$Codes)
  $sb = [System.Text.StringBuilder]::new()
  foreach ($code in $Codes) {
    if ($code -ge 0xD800 -and $code -le 0xDFFF) {
      [void]$sb.Append([char]$code)
    }
    else {
      [void]$sb.Append([char]::ConvertFromUtf32($code))
    }
  }
  return $sb.ToString()
}

# Injective ASCII rendering: printable ASCII except "<" stays, everything else
# (UTF-16 code unit by code unit) becomes <U+XXXX>.
function Format-Visible {
  param([string]$Text)
  $sb = [System.Text.StringBuilder]::new()
  foreach ($ch in $Text.ToCharArray()) {
    $code = [int]$ch
    if ($code -ge 0x20 -and $code -le 0x7E -and $ch -ne '<') {
      [void]$sb.Append($ch)
    }
    else {
      [void]$sb.Append(("<U+{0:X4}>" -f $code))
    }
  }
  return $sb.ToString()
}

# --- Cases: data only, dispatched by Invoke-Case below -------------------------
# Kind and its arguments:
#   Find       Text, Region, Leniency, MaxTries
#   Parse      Text, Region
#   Viable     Text                 (PhoneNumberUtil.IsViablePhoneNumber)
#   Extract    Text                 (PhoneNumberUtil.ExtractPossibleNumber)
#   Normalize  Text                 (PhoneNumberUtil.NormalizeDigitsOnly)
#   Regex      Text, Pattern, Options   (System.Text.RegularExpressions, no oracle)
#   Methods    Text = name fragment (public PhoneNumberUtil methods containing it)
#   EnumNames                       (PhoneNumberType names in numeric value order)
#   BmpDigits                       (NormalizeDigitsOnly over every BMP code unit)
# -JavaNote marks a case without a comparable Java/port value (Java is then
# empty and not shown); the case still compares the oracle answer only.

$cases = New-Object System.Collections.Generic.List[object]
function Add-Case {
  param([string]$Where, [string]$Name, [string]$Java, [string]$Oracle,
    [string]$Kind, [string]$Text = "", [string]$Region = "", [string]$Leniency = "",
    [long]$MaxTries = [long]::MaxValue, [string]$Pattern = "", [string]$Options = "None",
    [string]$JavaNote = "")
  $cases.Add([pscustomobject]@{
      Where = $Where; Name = $Name; Java = $Java; Oracle = $Oracle; Kind = $Kind
      Text = $Text; Region = $Region; Leniency = $Leniency; MaxTries = $MaxTries
      Pattern = $Pattern; Options = $Options; JavaNote = $JavaNote
    })
}

# --- Matcher: pinned Java-versus-oracle divergences ---------------------------
# tests/LibPhoneNumber.PhoneNumberMatcher.Tests.pas, block "PINNED JAVA VERSUS
# ORACLE DIVERGENCES". Java = the expected value of the test.

$m = "PhoneNumberMatcher.Tests"
foreach ($len in "VALID", "POSSIBLE") {
  Add-Case "$m TimeStamps_SeveralSpacesBeforeTheHour" "'2012-01-02  08:00' US $len" `
    "" "0|2012-01-02  08|+12012010208" Find -Text "2012-01-02  08:00" -Region US -Leniency $len
  Add-Case "$m TimeStamps_SeveralSpacesBeforeTheHour" "'2012-01-02 08:00' (one space) US $len" `
    "" "" Find -Text "2012-01-02 08:00" -Region US -Leniency $len
  Add-Case "$m MatchingBrackets_ClosingBracketEndsTheCandidate" "'(6502530000)/x3' US $len" `
    "0|(6502530000|+16502530000" "0|(6502530000)|+16502530000" Find -Text "(6502530000)/x3" -Region US -Leniency $len
}
$suppDigitText = "65025" + (Join-CodePoints 0x1D7CF) + "30000"
foreach ($len in "VALID", "POSSIBLE") {
  Add-Case "$m SupplementaryDigit_IsPartOfTheCandidate" "'65025' + U+1D7CF MATHEMATICAL BOLD DIGIT ONE + '30000' US $len" `
    "0|65025<U+D835><U+DFCF>30000|+16502530000" "" Find -Text $suppDigitText -Region US -Leniency $len
}
Add-Case "$m MatchingBrackets_ClosingBracketDirectlyBeforeAnOpeningOne" "'(650)(253)0000' US VALID" `
  "" "0|(650)(253)0000|+16502530000" Find -Text "(650)(253)0000" -Region US -Leniency VALID
Add-Case "$m MatchingBrackets_ClosingBracketDirectlyBeforeAnOpeningOne" "'(650)(253)0000' US POSSIBLE" `
  "5|(253)0000|+12530000" "0|(650)(253)0000|+16502530000" Find -Text "(650)(253)0000" -Region US -Leniency POSSIBLE

# --- Matcher: inner match cases, agree since 9.0.43 ---------------------------
# The block "INNER MATCHES, FORMERLY PINNED JAVA VERSUS ORACLE DIVERGENCES" of
# the same unit; there the oracle gives the Java answer.

$inner = "12345 99999 650-253-0000"
Add-Case "$m InnerMatch_FindIsRepeatedOnTheSameCandidate (since 9.0.43)" "'$inner' US VALID" `
  "12|650-253-0000|+16502530000" "12|650-253-0000|+16502530000" Find -Text $inner -Region US -Leniency VALID
foreach ($tries in 1, 2, 3) {
  $expected = if ($tries -eq 3) { "12|650-253-0000|+16502530000" } else { "" }
  Add-Case "$m InnerMatch_MaxTriesIsSpentInsideTheInnerExtraction (since 9.0.43)" "'$inner' US VALID maxTries $tries" `
    $expected $expected Find -Text $inner -Region US -Leniency VALID -MaxTries $tries
}
Add-Case "$m InnerMatch_SlashReleasesTheNumbersOnBothSides (since 9.0.43)" "'651-234-2345/332-445-1234' US VALID" `
  "0|651-234-2345|+16512342345 ; 13|332-445-1234|+13324451234" "0|651-234-2345|+16512342345 ; 13|332-445-1234|+13324451234" `
  Find -Text "651-234-2345/332-445-1234" -Region US -Leniency VALID
Add-Case "$m InnerMatch_BracketGroupsAreFoundOneByOne (since 9.0.43)" "'(650) 223 3345 (754) 223 3321' US VALID" `
  "0|(650) 223 3345|+16502233345 ; 15|(754) 223 3321|+17542233321" "0|(650) 223 3345|+16502233345 ; 15|(754) 223 3321|+17542233321" `
  Find -Text "(650) 223 3345 (754) 223 3321" -Region US -Leniency VALID
foreach ($len in "VALID", "POSSIBLE") {
  Add-Case "$m InnerMatch_DoubledOpeningBracketFallsBackToTheBracketGroup (since 9.0.43)" "'((650) 253-0000' US $len" `
    "1|(650) 253-0000|+16502530000" "1|(650) 253-0000|+16502530000" Find -Text "((650) 253-0000" -Region US -Leniency $len
  foreach ($hyphen in 0x2012, 0x2013, 0x2015, 0xFF0D) {
    Add-Case "$m InnerMatch_WideHyphensSplitTheCandidate (since 9.0.43)" ("'650-253-0000 U+{0:X4} 415-666-7777' US {1}" -f $hyphen, $len) `
      "0|650-253-0000|+16502530000 ; 13|415-666-7777|+14156667777" "0|650-253-0000|+16502530000 ; 13|415-666-7777|+14156667777" `
      Find -Text ("650-253-0000" + (Join-CodePoints $hyphen) + "415-666-7777") -Region US -Leniency $len
  }
}
Add-Case "$m InnerMatch_SlashRunIsConsumedAsAWhole (since 9.0.43)" "'650-253-0000//415-666-7777' US VALID" `
  "0|650-253-0000|+16502530000 ; 14|415-666-7777|+14156667777" "0|650-253-0000|+16502530000 ; 14|415-666-7777|+14156667777" `
  Find -Text "650-253-0000//415-666-7777" -Region US -Leniency VALID

# --- Parsing: supplementary characters ----------------------------------------
# tests/LibPhoneNumber.PhoneNumberUtil.Tests.pas
# Parse_SupplementaryCharactersFollowJavaNotTheOracle and the "Code point
# scanning" block of src/LibPhoneNumber.MetadataCore.pas.

$p = "PhoneNumberUtil.Tests Parse_SupplementaryCharactersFollowJavaNotTheOracle"
$boldDigits = Join-CodePoints 0x1D7CF, 0x1D7D0, 0x1D7D1
Add-Case $p "three MATHEMATICAL BOLD DIGITs U+1D7CF..U+1D7D1, US" `
  "error=TOO_SHORT_NSN" "error=NOT_A_NUMBER" Parse -Text $boldDigits -Region US
Add-Case $p "IsViablePhoneNumber(three MATHEMATICAL BOLD DIGITs)" `
  "True" "False" Viable -Text $boldDigits
Add-Case $p "'+1 650 253 0000' + GOTHIC LETTER AHSA U+10330, ZZ" `
  "error=NOT_A_NUMBER" "cc=1 nsn=6502530000 ext=" Parse -Text ("+1 650 253 0000" + (Join-CodePoints 0x10330)) -Region ZZ
Add-Case $p "'+1 650 253 0000' + U+1D7CF, ZZ" `
  "cc=1 nsn=6502530000 ext=" "cc=1 nsn=6502530000 ext=" Parse -Text ("+1 650 253 0000" + (Join-CodePoints 0x1D7CF)) -Region ZZ
Add-Case $p "'+1 650 253 000' + U+1D7CF, ZZ" `
  "cc=1 nsn=650253000 ext=" "cc=1 nsn=650253000 ext=" Parse -Text ("+1 650 253 000" + (Join-CodePoints 0x1D7CF)) -Region ZZ
# --- Parsing: case folding of extension labels --------------------------------
# tests/LibPhoneNumber.PhoneNumberUtil.Tests.pas
# Parse_ExtensionLabelsUseTheJavaCaseFoldingClosure and FoldExtnLabelChar in
# src/LibPhoneNumber.MetadataCore.pas.

$f = "PhoneNumberUtil.Tests Parse_ExtensionLabelsUseTheJavaCaseFoldingClosure"
Add-Case $f "'+1 650 253 0000 exten<U+017F>ion 12', ZZ" `
  "cc=1 nsn=6502530000 ext=12" "error=NOT_A_NUMBER" Parse -Text ("+1 650 253 0000 exten" + (Join-CodePoints 0x017F) + "ion 12") -Region ZZ
Add-Case $f "'+1 650 253 0000 <U+0131>nt 12', ZZ" `
  "cc=1 nsn=6502530000 ext=12" "error=NOT_A_NUMBER" Parse -Text ("+1 650 253 0000 " + (Join-CodePoints 0x0131) + "nt 12") -Region ZZ
Add-Case $f "'+1 650 253 0000 <U+0130>NT 12', ZZ" `
  "cc=1 nsn=6502530000 ext=12" "error=NOT_A_NUMBER" Parse -Text ("+1 650 253 0000 " + (Join-CodePoints 0x0130) + "NT 12") -Region ZZ
Add-Case $f "'+1 650 253 0000 extension 12', ZZ" `
  "cc=1 nsn=6502530000 ext=12" "cc=1 nsn=6502530000 ext=12" Parse -Text "+1 650 253 0000 extension 12" -Region ZZ

# --- Parsing: further recorded oracle answers ---------------------------------

Add-Case "MetadataCore.Tests ExtractPossibleNumber_TreatsALoneSurrogateAsUnwanted" "ExtractPossibleNumber('650 253 0000' + U+D800)" `
  "650 253 0000" "650 253 0000" Extract -Text ("650 253 0000" + (Join-CodePoints 0xD800))
Add-Case "MetadataCore.pas MaybeStripExtension / extension scanner" "'+1 650 253 0000 ext. ' + U+FF11 U+FF12, ZZ (full width extension digits)" `
  "cc=1 nsn=6502530000 ext=<U+FF11><U+FF12>" "cc=1 nsn=6502530000 ext=<U+FF11><U+FF12>" `
  Parse -Text ("+1 650 253 0000 ext. " + (Join-CodePoints 0xFF11, 0xFF12)) -Region ZZ
$t = "PhoneNumberUtil.pas ParseHelper MaxNsnDigits, PhoneNumberUtil.Tests Parse_ReturnsTooLongNsn_WhenDigitsExceedCapacity"
Add-Case $t "'+49 12345678901234567' (17 national digits), DE" `
  "cc=49 nsn=12345678901234567 ext=" "cc=49 nsn=12345678901234567 ext=" Parse -Text "+49 12345678901234567" -Region DE
Add-Case $t "'+49 123456789012345678' (18 national digits), DE" `
  "error=TOO_LONG" "error=TOO_LONG" Parse -Text "+49 123456789012345678" -Region DE
Add-Case "PhoneNumberUtil.pas GetNationalSignificantNumber (ten zero cap)" "'+100000000000650', ZZ" `
  "cc=1 nsn=0000000000650 ext=" "cc=1 nsn=0000000000650 ext=" Parse -Text "+100000000000650" -Region ZZ
Add-Case "docs/changelog/CHANGELOG-9.0.44.0.md (since 9.0.44)" "IsViablePhoneNumber('650 253 0000' + line feed)" `
  "False" "False" Viable -Text ("650 253 0000" + (Join-CodePoints 0x0A))
Add-Case "docs/changelog/CHANGELOG-9.0.44.0.md (since 9.0.44)" "'++00 49 30 1234567', DE (country code retry after two plus signs)" `
  "cc=49 nsn=301234567 ext=" "cc=49 nsn=301234567 ext=" Parse -Text "++00 49 30 1234567" -Region DE

# --- .NET regex classes, no oracle --------------------------------------------
# src/LibPhoneNumber.PhoneNumberMatcher.pas, the pattern table: .NET's \d
# matches U+0661 and its \s U+00A0 unless RegexOptions.ECMAScript is set.

$r = "PhoneNumberMatcher.pas pattern table (.NET)"
Add-Case $r ".NET Regex '^\d$' on U+0661 ARABIC-INDIC DIGIT ONE" "" "True" Regex -Text (Join-CodePoints 0x0661) -Pattern '^\d$' `
  -JavaNote ".NET regex semantics only"
Add-Case $r ".NET Regex '^\d$' ECMAScript on U+0661" "" "False" Regex -Text (Join-CodePoints 0x0661) -Pattern '^\d$' -Options ECMAScript `
  -JavaNote ".NET regex semantics only"
Add-Case $r ".NET Regex '^\s$' on U+00A0 NO-BREAK SPACE" "" "True" Regex -Text (Join-CodePoints 0x00A0) -Pattern '^\s$' `
  -JavaNote ".NET regex semantics only"
Add-Case $r ".NET Regex '^\s$' ECMAScript on U+00A0" "" "False" Regex -Text (Join-CodePoints 0x00A0) -Pattern '^\s$' -Options ECMAScript `
  -JavaNote ".NET regex semantics only"

# --- Library surface ----------------------------------------------------------

Add-Case "PhoneNumberUtil.Tests Accessory_InvalidExampleNumberKeepsItsContract" "public PhoneNumberUtil methods whose name contains InvalidExampleNumber" `
  "" "" Methods -Text "InvalidExampleNumber" `
  -JavaNote "oracle surface only; Java has getInvalidExampleNumber, the port TryGetInvalidExampleNumber"
Add-Case "differential/PhoneNumbersDifferential.dpr NumberTypeNames" "PhoneNumberType names in numeric value order" `
  "FIXED_LINE,MOBILE,FIXED_LINE_OR_MOBILE,TOLL_FREE,PREMIUM_RATE,SHARED_COST,VOIP,PERSONAL_NUMBER,PAGER,UAN,VOICEMAIL,UNKNOWN" `
  "FIXED_LINE,MOBILE,FIXED_LINE_OR_MOBILE,TOLL_FREE,PREMIUM_RATE,SHARED_COST,VOIP,PERSONAL_NUMBER,PAGER,UAN,VOICEMAIL,UNKNOWN" EnumNames

# src/LibPhoneNumber.MetadataCore.pas UnicodeDigitZeros and
# tests/LibPhoneNumber.MetadataCore.Tests.pas UnicodeDecimalDigits_CoverTheBmpNdRuns:
# of all 65536 BMP code units (surrogates included, each as a one character
# string) the oracle normalises 370 to a digit, in 37 runs of ten code points
# with the values 0..9; the answer lists the DIGIT ZERO of each run, which is
# the port's table. docs/changelog/CHANGELOG-9.0.42.0.md quotes the 9.0.41
# answer of the same sweep (-PackageVersion 9.0.41) and of the U+00B2 case.
$digitZeros = "0030 0660 06F0 07C0 0966 09E6 0A66 0AE6 0B66 0BE6 0C66 0CE6 0D66 0DE6 0E50 0ED0 0F20 1040 1090 17E0 1810 1946 19D0 1A80 1A90 1B50 1BB0 1C40 1C50 A620 A8D0 A900 A9D0 A9F0 AA50 ABF0 FF10"
Add-Case "MetadataCore.pas UnicodeDigitZeros (since 9.0.42)" "NormalizeDigitsOnly over the BMP: digit count / zeros of the runs of 0..9" `
  "370 / $digitZeros" "370 / $digitZeros" BmpDigits
Add-Case "docs/changelog/CHANGELOG-9.0.42.0.md (since 9.0.42)" "NormalizeDigitsOnly(U+00B2 SUPERSCRIPT TWO)" `
  "" "" Normalize -Text (Join-CodePoints 0x00B2)

# --- Run ----------------------------------------------------------------------

$util = [PhoneNumbers.PhoneNumberUtil]::GetInstance()

function Invoke-Case {
  param($Case)
  switch ($Case.Kind) {
    "Find" {
      $found = [System.Collections.Generic.List[string]]::new()
      $mode = [PhoneNumbers.PhoneNumberUtil+Leniency]::($Case.Leniency)
      foreach ($match in $util.FindNumbers($Case.Text, $Case.Region, $mode, $Case.MaxTries)) {
        $found.Add(("{0}|{1}|{2}" -f $match.Start, $match.RawString,
            $util.Format($match.Number, [PhoneNumbers.PhoneNumberFormat]::E164)))
      }
      return [string]::Join(" ; ", $found)
    }
    "Parse" {
      try {
        $number = $util.Parse($Case.Text, $Case.Region)
        return ("cc={0} nsn={1} ext={2}" -f $number.CountryCode,
          $util.GetNationalSignificantNumber($number), $number.Extension)
      }
      catch {
        $exception = $_.Exception
        while ($null -ne $exception -and -not ($exception -is [PhoneNumbers.NumberParseException])) {
          $exception = $exception.InnerException
        }
        if ($null -eq $exception) {
          throw
        }
        return ("error={0}" -f $exception.ErrorType)
      }
    }
    "Viable" { return [PhoneNumbers.PhoneNumberUtil]::IsViablePhoneNumber($Case.Text).ToString() }
    "Extract" { return [PhoneNumbers.PhoneNumberUtil]::ExtractPossibleNumber($Case.Text) }
    "Normalize" { return [PhoneNumbers.PhoneNumberUtil]::NormalizeDigitsOnly($Case.Text) }
    "Regex" {
      $options = [System.Text.RegularExpressions.RegexOptions]$Case.Options
      return [System.Text.RegularExpressions.Regex]::IsMatch($Case.Text, $Case.Pattern, $options).ToString()
    }
    "Methods" {
      $names = [PhoneNumbers.PhoneNumberUtil].GetMethods() |
        Where-Object { $_.Name.Contains($Case.Text) } | ForEach-Object Name | Sort-Object -Unique
      return [string]::Join(",", [string[]]@($names))
    }
    "EnumNames" { return [string]::Join(",", [enum]::GetNames([PhoneNumbers.PhoneNumberType])) }
    "BmpDigits" {
      $digits = 0
      $zeros = [System.Collections.Generic.List[string]]::new()
      for ($i = 0; $i -le 0xFFFF; $i++) {
        $d = [PhoneNumbers.PhoneNumberUtil]::NormalizeDigitsOnly([string][char]$i)
        if ($d.Length -eq 0) { continue }
        $digits++
        if ([string]::Equals($d, "0", [StringComparison]::Ordinal) -and $i + 9 -le 0xFFFF) {
          $run = -join (0..9 | ForEach-Object { [PhoneNumbers.PhoneNumberUtil]::NormalizeDigitsOnly([string][char]($i + $_)) })
          if ([string]::Equals($run, "0123456789", [StringComparison]::Ordinal)) { $zeros.Add($i.ToString("X4")) }
        }
      }
      return ("{0} / {1}" -f $digits, [string]::Join(" ", $zeros))
    }
    default { throw "Unknown case kind '$($Case.Kind)'." }
  }
}

$mismatches = 0
foreach ($case in $cases) {
  $results = @(Invoke-Case $case)
  if ($results.Count -eq 1 -and $results[0] -is [string]) {
    $actual = Format-Visible $results[0]
    $ok = [string]::Equals($actual, $case.Oracle, [StringComparison]::Ordinal)
  }
  else {
    $actual = "<no single string result: {0} values>" -f $results.Count
    $ok = $false
  }
  if (-not $ok) {
    $mismatches++
  }
  Write-Host ("{0} {1}" -f $(if ($ok) { "OK      " } else { "MISMATCH" }), $case.Where)
  Write-Host ("           input    : {0}" -f $case.Name)
  if ($case.JavaNote) {
    Write-Host ("           java/port: n/a ({0})" -f $case.JavaNote)
  }
  else {
    Write-Host ("           java/port: '{0}'" -f $case.Java)
  }
  Write-Host ("           oracle   : '{0}'" -f $actual)
  if (-not $ok) {
    Write-Host ("           recorded : '{0}'" -f $case.Oracle)
  }
}

Write-Host ("{0} cases, {1} mismatches" -f $cases.Count, $mismatches)
if ($mismatches -gt 0) {
  exit 1
}
exit 0
