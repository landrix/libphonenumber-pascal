param(
  # Empty means "the canonical pin"; see tools/oracle_helpers.ps1, Get-OraclePin.
  [string]$PackageId = "",
  [string]$PackageVersion = "",
  [string]$TargetFramework = "",
  [string]$OracleRoot = "",
  # Only the case files whose base name matches this wildcard (e.g. "matcher*").
  [string]$Source = "*",
  # Print the input, java/port value and oracle answer of every case, not only
  # of the mismatches.
  [switch]$Detailed
)

<#
  Reproduces the statements this repository makes about the behaviour of the
  C# reference oracle (and of .NET): the pinned Java-versus-oracle
  divergences, whose test expects the JAVA value and records the oracle answer
  next to it, the further oracle answers quoted in comments, docs and release
  notes, the hand written test expectations that their units attribute to the
  oracle and - with -PackageVersion - the history notes about older oracle
  releases.

  Every such statement is a case: the oracle answers quoted in the comments
  of src/, the release notes and the differential probe, and every hand
  written expectation (with its pinned divergences and quoted answers) of the
  test units that attribute values to the oracle - PhoneNumberUtil,
  MetadataCore, AsYouTypeFormatter, ShortNumberInfo and PhoneNumberMatcher.
  A new hand written expectation that quotes an oracle answer needs a case.
  Generated expectations (tests/data/reference_cases_java_csharp.json,
  tests/data/aytf_reference_cases.json) and the mass differential are oracle
  runs of their own.

  The cases are data: every *.psd1 file in tools/oracle_claims/, one file per
  source, or several with the same Source when one would be too large for
  Import-PowerShellDataFile (the file format is described in
  tools/oracle_claims/README.md).
  Each case names the place that states it, the Java/port value and the
  recorded oracle answer. The script runs the oracle on each input and
  compares the result with the recorded answer, ordinally. A mismatch means
  the oracle changed (a divergence was fixed, or the oracle answers
  differently), and the place named in the case has to be revisited together
  with the case. Exit code 1 on a mismatch, 0 otherwise.

  Run it on every metadata refresh, after the oracle pin moved (AGENTS.md,
  "Vendor Update Workflow"). -PackageVersion runs it against another cached
  package version; the history notes in the docs ("up to 9.0.42 the oracle
  found no match") are reproduced that way: the cases tagged "since 9.0.4x"
  then report the older answers as mismatches.

  Every answer is shown with each character outside printable ASCII, and "<"
  itself, written as <U+XXXX>, so the recorded answers are plain ASCII; the
  inputs in the case files use the same notation.

  The oracle assembly is the cache tools/generate_reference_cases.ps1 restores
  (tools/.nuget-oracle/); run that script first if the cache is missing.
  Requires PowerShell 7 (pwsh) because the oracle targets net8.0.
#>

$ErrorActionPreference = "Stop"
# The same rules whatever the caller set: a misspelt variable or a missing
# property is an error of the script, never a silent $null.
Set-StrictMode -Version Latest

# An exception thrown by the oracle (or .NET) code a case runs: that is the
# answer of the case (Format-Exception). Every other failure - building an
# argument, finding the overload, converting a value, rendering the result,
# an error of this script (a missing property under strict mode, say) - is an
# error of the case itself and reported as a mismatch.
class OracleAnswerException : System.Exception {
  OracleAnswerException([System.Exception]$Inner) : base("The oracle threw.", $Inner) {}
}

. (Join-Path $PSScriptRoot "oracle_helpers.ps1")

# MethodInfo.Invoke reports an exception of the invoked method as a
# TargetInvocationException; this keeps that distinction, which PowerShell's
# own method call would drop.
Add-Type -TypeDefinition @"
using System;
using System.Reflection;
public sealed class ClaimsReflectionCall {
  public object Value;
  public bool Threw;
  public Exception Thrown;
}
public static class ClaimsReflection {
  public static ClaimsReflectionCall Invoke(MethodInfo method, object target, object[] arguments) {
    ClaimsReflectionCall call = new ClaimsReflectionCall();
    try { call.Value = method.Invoke(target, arguments); }
    catch (TargetInvocationException e) { call.Threw = true; call.Thrown = e.InnerException; }
    return call;
  }
  // Enumerates a lazy sequence of the oracle; what its enumerator throws is
  // the oracle's answer, and nothing else can throw here.
  public static ClaimsReflectionCall Enumerate(System.Collections.IEnumerable sequence) {
    ClaimsReflectionCall call = new ClaimsReflectionCall();
    System.Collections.Generic.List<object> items = new System.Collections.Generic.List<object>();
    try {
      foreach (object item in sequence) { items.Add(item); }
      call.Value = items;
    }
    catch (Exception e) { call.Threw = true; call.Thrown = e; }
    return call;
  }
}
"@

# The oracle exception behind an error record, or $null when the error is not
# one: only a .NET method PowerShell actually invoked can throw an oracle
# answer (MethodInvocationException). A method that PowerShell could not bind
# (MethodException), a conversion that failed, a missing property and every
# other error of this script are no answer.
function Get-OracleThrown {
  param($ErrorRecord)
  $e = $ErrorRecord.Exception
  if ($e -is [OracleAnswerException]) { return $e.InnerException }
  if ($e -isnot [System.Management.Automation.MethodInvocationException] -or $null -eq $e.InnerException) { return $null }
  $inner = $e.InnerException
  while ($inner -is [System.Reflection.TargetInvocationException] -and $null -ne $inner.InnerException) {
    $inner = $inner.InnerException
  }
  if ($inner -is [System.Management.Automation.RuntimeException]) { return $null }
  return $inner
}

# In a catch block around oracle calls: an oracle exception leaves as
# OracleAnswerException (the answer), anything else as the error it is.
function Resolve-OracleFailure {
  param($ErrorRecord)
  $thrown = Get-OracleThrown $ErrorRecord
  if ($null -ne $thrown) { throw [OracleAnswerException]::new($thrown) }
  throw $ErrorRecord
}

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

# --- Notation ------------------------------------------------------------------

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

# The inverse for the inputs of the case files: <U+XXXX> (4 to 6 hex digits)
# is that code point; a supplementary one becomes its surrogate pair, a lone
# surrogate code unit stays a lone code unit. A "<" that does not start such
# an escape is an error, so the notation stays injective.
function ConvertFrom-Visible {
  param([string]$Text)
  $sb = [System.Text.StringBuilder]::new()
  $i = 0
  while ($i -lt $Text.Length) {
    $ch = $Text[$i]
    if ($ch -ne '<') {
      [void]$sb.Append($ch)
      $i++
      continue
    }
    $m = [regex]::Match($Text.Substring($i), '^<U\+([0-9A-F]{4,6})>')
    if (-not $m.Success) {
      throw "Bad escape in '$Text' at index ${i}: write '<' as <U+003C>."
    }
    $code = [Convert]::ToInt32($m.Groups[1].Value, 16)
    if ($code -ge 0xD800 -and $code -le 0xDFFF) {
      [void]$sb.Append([char]$code)
    }
    else {
      [void]$sb.Append([char]::ConvertFromUtf32($code))
    }
    $i += $m.Length
  }
  return $sb.ToString()
}

# --- Building arguments ------------------------------------------------------------

$numberBuilderOrder = @("CountryCode", "NationalNumber", "Extension", "ItalianLeadingZero",
  "NumberOfLeadingZeros", "RawInput", "CountryCodeSource", "PreferredDomesticCarrierCode")
$formatBuilderOrder = @("Pattern", "Format", "LeadingDigitsPattern", "NationalPrefixFormattingRule",
  "NationalPrefixOptionalWhenFormatting", "DomesticCarrierCodeFormattingRule")

# The keys of a hashtable of a case file. Never $Hash.Keys: a key named "Keys"
# would shadow that property.
function Get-HashKeys {
  param([System.Collections.IDictionary]$Hash)
  return , @($Hash.get_Keys())
}

function Test-IsInteger {
  param($Value)
  return ($Value -is [int] -or $Value -is [long])
}

function Assert-StringValue {
  param($Value, [string]$What)
  if ($Value -isnot [string]) { throw "$What must be a string." }
}

# A hashtable argument of a case becomes an oracle object:
#   @{ Parse = '<text>'; Region = 'US' }   PhoneNumberUtil.Parse
#   @{ Keep = '<text>'; Region = 'US' }    PhoneNumberUtil.ParseAndKeepRawInput
#   @{ CountryCode = 49; Nsn = '0115' }    a hand built PhoneNumber; Nsn sets
#       NationalNumber and, for each leading zero, ItalianLeadingZero and
#       NumberOfLeadingZeros (exactly what a parse of those digits records).
#       Explicit keys: see $numberBuilderOrder, each calls Builder.Set<Key>.
#   @{ Pattern = '(\d{3})(\d{4})'; Format = '$1-$2'; ... }   a NumberFormat
#       (keys: $formatBuilderOrder; LeadingDigitsPattern may be a list).
# An array argument of NumberFormat hashtables becomes a List<NumberFormat>.
# Every value is checked for its type: a value that PowerShell would coerce
# ('1e3' to 1000, '' to 0, 'False' to $true) is an error of the case.
function ConvertTo-OracleObject {
  param($Spec)
  if ($Spec -isnot [System.Collections.IDictionary]) { throw "A number or format argument must be a hashtable, not '$Spec'." }
  $keys = Get-HashKeys $Spec
  foreach ($parseKey in "Parse", "Keep") {
    if (-not $Spec.Contains($parseKey)) { continue }
    # Exactly the text and the region: any other key (an Extension, say)
    # would be silently lost, so it is an error.
    foreach ($key in $keys) {
      if ($key -cne $parseKey -and $key -cne "Region") { throw "Unknown key '$key' next to $parseKey in a number argument (only $parseKey and Region)." }
    }
    if (-not $Spec.Contains("Region") -or $Spec["Region"] -isnot [string] -or $Spec[$parseKey] -isnot [string]) {
      throw "A $parseKey number argument needs the string keys $parseKey and Region."
    }
    $text = ConvertFrom-Visible $Spec[$parseKey]
    $region = ConvertFrom-Visible $Spec["Region"]
    $method = if ($parseKey -eq "Parse") { "Parse" } else { "ParseAndKeepRawInput" }
    # The parse builds an ARGUMENT; it is no answer of the case, so a parse
    # that throws is an error of the case, not an oracle answer.
    try {
      $number = Invoke-OracleMethod ([PhoneNumbers.PhoneNumberUtil]) $util $method @($text, $region)
    }
    catch [OracleAnswerException] {
      throw ("The argument @{{ {0} = '{1}'; Region = '{2}' }} does not parse ({3}); a number argument must parse." -f
        $parseKey, $Spec[$parseKey], $Spec["Region"], (Format-Exception $_.Exception.InnerException @()))
    }
    if ($number -isnot [PhoneNumbers.PhoneNumber]) { throw "$method did not return a PhoneNumber." }
    return $number
  }
  if ($Spec.Contains("Pattern")) {
    foreach ($key in $keys) {
      if ($formatBuilderOrder -cnotcontains $key) { throw "Unknown NumberFormat key '$key'." }
    }
    $builder = [PhoneNumbers.NumberFormat]::CreateBuilder()
    foreach ($key in $formatBuilderOrder) {
      if (-not $Spec.Contains($key)) { continue }
      $value = $Spec[$key]
      switch ($key) {
        "LeadingDigitsPattern" {
          $patterns = @($value)
          if ($patterns.Count -eq 0) { throw "LeadingDigitsPattern must not be empty." }
          foreach ($p in $patterns) {
            Assert-StringValue $p "Every LeadingDigitsPattern"
            [void]$builder.AddLeadingDigitsPattern((ConvertFrom-Visible $p))
          }
        }
        "NationalPrefixOptionalWhenFormatting" {
          if ($value -isnot [bool]) { throw 'NationalPrefixOptionalWhenFormatting must be $true or $false.' }
          [void]$builder.SetNationalPrefixOptionalWhenFormatting($value)
        }
        default {
          Assert-StringValue $value "The NumberFormat key $key"
          [void]$builder."Set$key"((ConvertFrom-Visible $value))
        }
      }
    }
    return $builder.Build()
  }
  foreach ($key in $keys) {
    if ($key -cne "Nsn" -and $numberBuilderOrder -cnotcontains $key) { throw "Unknown PhoneNumber key '$key'." }
  }
  $values = @{}
  foreach ($key in $keys) {
    if ($key -cne "Nsn") { $values[$key] = $Spec[$key] }
  }
  if ($Spec.Contains("Nsn")) {
    foreach ($key in "NationalNumber", "ItalianLeadingZero", "NumberOfLeadingZeros") {
      if ($Spec.Contains($key)) { throw "Nsn sets $key; give one or the other." }
    }
    $nsn = $Spec["Nsn"]
    if ($nsn -isnot [string] -or $nsn -cnotmatch '^[0-9]+$') { throw "Nsn must be a string of ASCII digits, not '$nsn'." }
    $national = [uint64]0
    if (-not [uint64]::TryParse($nsn, [System.Globalization.NumberStyles]::None,
        [System.Globalization.CultureInfo]::InvariantCulture, [ref]$national)) {
      throw "Nsn '$nsn' does not fit a national number."
    }
    $values["NationalNumber"] = $national
    $zeros = 0
    while ($zeros -lt $nsn.Length - 1 -and $nsn[$zeros] -eq '0') { $zeros++ }
    if ($zeros -gt 0) {
      $values["ItalianLeadingZero"] = $true
      $values["NumberOfLeadingZeros"] = $zeros
    }
  }
  $builder = [PhoneNumbers.PhoneNumber]::CreateBuilder()
  foreach ($key in $numberBuilderOrder) {
    if (-not $values.ContainsKey($key)) { continue }
    $value = $values[$key]
    switch ($key) {
      "NationalNumber" {
        if ($value -isnot [uint64] -and (-not (Test-IsInteger $value) -or $value -lt 0)) {
          throw "NationalNumber must be a non negative integer, not '$value'."
        }
        $value = [uint64]$value
      }
      { $_ -in "CountryCode", "NumberOfLeadingZeros" } {
        if ($value -isnot [int]) { throw "$key must be an integer, not '$value'." }
      }
      "ItalianLeadingZero" {
        if ($value -isnot [bool]) { throw 'ItalianLeadingZero must be $true or $false.' }
      }
      "CountryCodeSource" { $value = ConvertTo-EnumMember ([PhoneNumbers.PhoneNumber+Types+CountryCodeSource]) $value -Required }
      default {
        Assert-StringValue $value "The PhoneNumber key $key"
        $value = ConvertFrom-Visible $value
      }
    }
    [void]$builder."Set$key"($value)
  }
  return $builder.Build()
}

# Exactly one defined member, by its name, case sensitive: no number, no
# comma separated list of flags. $null when $Value is none (an error with
# -Required).
function ConvertTo-EnumMember {
  param([type]$Type, $Value, [switch]$Required)
  if ($Value -is [string] -and [enum]::GetNames($Type) -ccontains $Value) {
    return [enum]::Parse($Type, $Value)
  }
  if ($Required) { throw "'$Value' is no member name of $($Type.Name)." }
  return $null
}

function ConvertTo-OracleArgument {
  param($Value)
  if ($Value -is [System.Collections.IDictionary]) { return , (ConvertTo-OracleObject $Value) }
  if ($Value -is [string]) { return , (ConvertFrom-Visible $Value) }
  if ($Value -is [array]) {
    $list = [System.Collections.Generic.List[PhoneNumbers.NumberFormat]]::new()
    foreach ($item in $Value) {
      if ($item -isnot [System.Collections.IDictionary] -or -not $item.Contains("Pattern")) {
        throw "A list argument holds NumberFormat hashtables (with Pattern) only."
      }
      $list.Add((ConvertTo-OracleObject $item))
    }
    return , $list
  }
  if ($Value -is [bool] -or (Test-IsInteger $Value)) { return , $Value }
  throw "An argument must be a string, an integer, a Boolean, a hashtable or a list of them, not '$Value'."
}

# Converts one argument to a parameter type; $null result in .Ok = $false when
# the argument does not fit. Strings never stand for objects and objects never
# turn into strings, so overloads such as IsNumberMatch(PhoneNumber, string)
# and IsNumberMatch(PhoneNumber, PhoneNumber) stay apart.
function ConvertTo-Parameter {
  param($Value, [type]$Type)
  if ($null -eq $Value) {
    return @{ Ok = (-not $Type.IsValueType); Value = $null }
  }
  if ($Type.IsInstanceOfType($Value)) { return @{ Ok = $true; Value = $Value } }
  if ($Type.IsEnum -and $Value -is [string]) {
    $member = ConvertTo-EnumMember $Type $Value
    if ($null -eq $member) { return @{ Ok = $false } }
    return @{ Ok = $true; Value = $member }
  }
  if ($Type -eq [char] -and $Value -is [string] -and $Value.Length -eq 1) {
    return @{ Ok = $true; Value = [char]$Value }
  }
  if ($Type -eq [System.Text.StringBuilder] -and $Value -is [string]) {
    return @{ Ok = $true; Value = [System.Text.StringBuilder]::new($Value) }
  }
  $numeric = @([int], [long], [uint64], [int16], [byte])
  if ($numeric -contains $Type -and ($Value -is [int] -or $Value -is [long])) {
    try { return @{ Ok = $true; Value = [System.Convert]::ChangeType($Value, $Type) } } catch { return @{ Ok = $false } }
  }
  return @{ Ok = $false }
}

# Calls the method $Name of $TypeObj (public or not, instance or static) whose
# parameters take the arguments; exactly one overload must fit.
function Invoke-OracleMethod {
  param([type]$TypeObj, $Instance, [string]$Name, [object[]]$Arguments)
  $flags = [System.Reflection.BindingFlags]"Public,NonPublic,Instance,Static"
  $fits = @()
  foreach ($method in $TypeObj.GetMethods($flags)) {
    if ($method.Name -cne $Name) { continue }
    $parameters = $method.GetParameters()
    if ($parameters.Count -ne $Arguments.Count) { continue }
    $converted = New-Object object[] $parameters.Count
    $ok = $true
    for ($k = 0; $k -lt $parameters.Count; $k++) {
      $c = ConvertTo-Parameter $Arguments[$k] $parameters[$k].ParameterType
      if (-not $c.Ok) { $ok = $false; break }
      $converted[$k] = $c.Value
    }
    if ($ok) { $fits += , @($method, $converted) }
  }
  if ($fits.Count -ne 1) {
    throw ("{0}.{1}: {2} overloads take {3} argument(s) of these types." -f $TypeObj.Name, $Name, $fits.Count, $Arguments.Count)
  }
  $method = $fits[0][0]
  $target = if ($method.IsStatic) { $null } else { $Instance }
  # What the method itself throws is the answer; a failure of reflection
  # (the arguments do not fit after all, no instance) is an error of the case.
  # PowerShell unwraps the TargetInvocationException that tells the two
  # apart, so the call goes through ClaimsReflection.Invoke.
  $call = [ClaimsReflection]::Invoke($method, $target, $fits[0][1])
  if ($call.Threw) { throw [OracleAnswerException]::new($call.Thrown) }
  $result = $call.Value
  # A lazy sequence runs oracle code while it is enumerated, so it is
  # enumerated here, where what it throws is still the answer. Collections
  # (a set, a list) are complete already and keep their type.
  $isCollection = $result -is [System.Collections.ICollection] -or ($null -ne $result -and
    @($result.GetType().GetInterfaces() | Where-Object { $_.IsGenericType -and $_.GetGenericTypeDefinition() -eq [System.Collections.Generic.ICollection`1] }).Count -gt 0)
  if ($result -is [System.Collections.IEnumerable] -and $result -isnot [string] -and -not $isCollection) {
    $enumerated = [ClaimsReflection]::Enumerate($result)
    if ($enumerated.Threw) { throw [OracleAnswerException]::new($enumerated.Thrown) }
    $result = $enumerated.Value
  }
  return , $result
}

# --- Rendering results ---------------------------------------------------------

$defaultNumberFields = @("cc", "nsn", "ext")

# A PhoneNumber as "cc=<code> nsn=<GetNationalSignificantNumber> ext=<ext>" or
# the fields the case lists: cc, nn (NationalNumber), nsn, ext, ilz
# (ItalianLeadingZero), lz (NumberOfLeadingZeros), raw (RawInput), ccs
# (CountryCodeSource), pdcc (PreferredDomesticCarrierCode), and E164,
# INTERNATIONAL, NATIONAL, RFC3966 (PhoneNumberUtil.Format in that format).
function Format-PhoneNumber {
  param($Number, [string[]]$Fields)
  $parts = foreach ($field in $Fields) {
    $value = switch ($field) {
      "cc" { $Number.CountryCode }
      "nn" { $Number.NationalNumber }
      "nsn" { $util.GetNationalSignificantNumber($Number) }
      "ext" { $Number.Extension }
      "ilz" { $Number.ItalianLeadingZero }
      "lz" { $Number.NumberOfLeadingZeros }
      "raw" { $Number.RawInput }
      "ccs" { $Number.CountryCodeSource }
      "pdcc" { $Number.PreferredDomesticCarrierCode }
      { $_ -in "E164", "INTERNATIONAL", "NATIONAL", "RFC3966" } {
        $util.Format($Number, [enum]::Parse([PhoneNumbers.PhoneNumberFormat], $field))
      }
      default { throw "Unknown PhoneNumber field '$field'." }
    }
    "{0}={1}" -f $field, $value
  }
  return [string]::Join(" ", [string[]]@($parts))
}

# A match is "start|rawString|E164", with "|extension" added only when
# $MatchExtension is set (Extension = $true of a Find case, "ext" in the
# explicit Fields of a method case) - the default fields of a number do not.
function Format-Result {
  param($Value, [string[]]$Fields, [bool]$MatchExtension = $false)
  if ($null -eq $Value) { return "null" }
  if ($Value -is [string]) { return $Value }
  if ($Value -is [bool] -or $Value -is [enum] -or $Value -is [ValueType]) { return [string]$Value }
  if ($Value -is [PhoneNumbers.PhoneNumber]) { return Format-PhoneNumber $Value $Fields }
  if ($Value -is [PhoneNumbers.PhoneNumberMatch]) {
    $text = "{0}|{1}|{2}" -f $Value.Start, $Value.RawString,
      $util.Format($Value.Number, [PhoneNumbers.PhoneNumberFormat]::E164)
    if ($MatchExtension) { $text += "|" + $Value.Number.Extension }
    return $text
  }
  if ($Value -is [System.Collections.IEnumerable]) {
    $items = [System.Collections.Generic.List[string]]::new()
    foreach ($item in $Value) { $items.Add((Format-Result $item $Fields $MatchExtension)) }
    $isSet = $Value.GetType().GetInterfaces() | Where-Object { $_.IsGenericType -and $_.GetGenericTypeDefinition() -eq [System.Collections.Generic.ISet`1] }
    if ($isSet) { $items.Sort([System.StringComparer]::Ordinal) }
    return [string]::Join(" ; ", $items)
  }
  return $Value.ToString()
}

# An exception of the oracle as an answer: "error=<ErrorType>" for a
# NumberParseException ("error=<ErrorType> message=<Message>" when the case
# lists the field "message"), "exception=<type name>" of the innermost
# exception for anything else.
function Format-Exception {
  param($Exception, [string[]]$Fields)
  $e = $Exception
  while ($null -ne $e -and -not ($e -is [PhoneNumbers.NumberParseException])) { $e = $e.InnerException }
  if ($null -ne $e) {
    $text = "error={0}" -f $e.ErrorType
    if ($Fields -contains "message") { $text += " message=" + $e.Message }
    return $text
  }
  # The innermost exception, below the wrappers of reflection and PowerShell.
  return "exception={0}" -f $Exception.GetBaseException().GetType().Name
}

# --- Kinds ---------------------------------------------------------------------

$util = [PhoneNumbers.PhoneNumberUtil]::GetInstance()
$shortInfo = [PhoneNumbers.ShortNumberInfo]::GetInstance()

function Get-CaseArgs {
  param($Case)
  $list = [System.Collections.Generic.List[object]]::new()
  if ($Case.Contains("Args")) {
    foreach ($a in @($Case["Args"])) { $list.Add((ConvertTo-OracleArgument $a)) }
  }
  return , $list.ToArray()
}

# Runs one case and returns its answer. Only an OracleAnswerException - an
# exception the oracle code itself threw - becomes an answer; every other
# exception leaves this function as an error of the case.
function Invoke-Case {
  param($Case)
  $fields = if ($Case.Contains("Fields")) { [string[]]@($Case["Fields"]) } else { $defaultNumberFields }
  try {
    return Invoke-CaseKind $Case $fields
  }
  catch [OracleAnswerException] {
    return Format-Exception $_.Exception.InnerException $fields
  }
}

function Invoke-CaseKind {
  param($Case, [string[]]$fields)
  # The extension column of a match only when the case asks for it.
  $matchExtension = $Case.Contains("Fields") -and @($Case["Fields"]) -ccontains "ext"
  switch ($Case["Kind"]) {
    "PhoneNumberUtil" {
      $arguments = Get-CaseArgs $Case
      return Format-Result (Invoke-OracleMethod ([PhoneNumbers.PhoneNumberUtil]) $util $Case["Method"] $arguments) $fields $matchExtension
    }
    "ShortNumberInfo" {
      $arguments = Get-CaseArgs $Case
      return Format-Result (Invoke-OracleMethod ([PhoneNumbers.ShortNumberInfo]) $shortInfo $Case["Method"] $arguments) $fields $matchExtension
    }
    "PhoneNumberMatcher" {
      $arguments = Get-CaseArgs $Case
      return Format-Result (Invoke-OracleMethod ([PhoneNumbers.PhoneNumberMatcher]) $null $Case["Method"] $arguments) $fields $matchExtension
    }
    "Find" {
      $leniency = if ($Case.Contains("Leniency")) { $Case["Leniency"] } else { "VALID" }
      [void](ConvertTo-EnumMember ([PhoneNumbers.PhoneNumberUtil+Leniency]) $leniency -Required)
      $maxTries = if ($Case.Contains("MaxTries")) { [long]$Case["MaxTries"] } else { [long]::MaxValue }
      $extension = $Case.Contains("Extension") -and $Case["Extension"]
      $arguments = @((ConvertFrom-Visible $Case["Text"]), (ConvertFrom-Visible $Case["Region"]), $leniency, $maxTries)
      $found = Invoke-OracleMethod ([PhoneNumbers.PhoneNumberUtil]) $util "FindNumbers" $arguments
      $rendered = foreach ($match in $found) {
        if ($match -isnot [PhoneNumbers.PhoneNumberMatch]) { throw "FindNumbers yielded something else than a PhoneNumberMatch." }
        Format-Result $match @() $extension
      }
      return [string]::Join(" ; ", [string[]]@($rendered))
    }
    "AsYouType" {
      $remember = [int[]]@()
      if ($Case.Contains("RememberAt")) { $remember = [int[]]@($Case["RememberAt"]) }
      $typed = ConvertFrom-Visible $Case["Input"]
      # Checked before anything runs as well (Test-CaseShape); repeated here
      # so that no index can silently fall outside the input.
      foreach ($index in $remember) {
        if ($index -lt 0 -or $index -ge $typed.Length) { throw "RememberAt index $index is outside the input." }
      }
      $formatterType = [PhoneNumbers.AsYouTypeFormatter]
      $formatter = Invoke-OracleMethod ([PhoneNumbers.PhoneNumberUtil]) $util "GetAsYouTypeFormatter" @((ConvertFrom-Visible $Case["Region"]))
      if ($formatter -isnot $formatterType) { throw "GetAsYouTypeFormatter did not return a formatter." }
      $outputs = [System.Collections.Generic.List[string]]::new()
      for ($k = 0; $k -lt $typed.Length; $k++) {
        $method = if ($remember -contains $k) { "InputDigitAndRememberPosition" } else { "InputDigit" }
        $output = Invoke-OracleMethod $formatterType $formatter $method @($typed[$k])
        if ($output -isnot [string]) { throw "$method did not return a string." }
        $outputs.Add($output)
      }
      $text = [string]::Join(" | ", $outputs)
      if ($remember.Count -gt 0) {
        $text += " ; remembered={0}" -f (Invoke-OracleMethod $formatterType $formatter "GetRememberedPosition" @())
      }
      return $text
    }
    "ShortExampleSweep" {
      # Every region: its example short number, parsed in the region, then
      # IsPossibleShortNumberForRegion and IsValidShortNumberForRegion in that
      # region, and whether the parsed national significant number is the
      # example itself.
      $getExample = [PhoneNumbers.ShortNumberInfo].GetMethod("GetExampleShortNumber",
        [System.Reflection.BindingFlags]"NonPublic,Public,Instance", $null, [type[]]@([string]), $null)
      if ($null -eq $getExample) { throw "ShortNumberInfo has no GetExampleShortNumber(string)." }
      $examples = 0; $possible = 0; $valid = 0; $sameNsn = 0
      try {
        foreach ($region in $util.GetSupportedRegions()) {
          $call = [ClaimsReflection]::Invoke($getExample, $shortInfo, [object[]]@($region))
          if ($call.Threw) { throw [OracleAnswerException]::new($call.Thrown) }
          $example = $call.Value
          if ([string]::IsNullOrEmpty($example)) { continue }
          $examples++
          $number = $util.Parse($example, $region)
          if ($shortInfo.IsPossibleShortNumberForRegion($number, $region)) { $possible++ }
          if ($shortInfo.IsValidShortNumberForRegion($number, $region)) { $valid++ }
          if ([string]::Equals($util.GetNationalSignificantNumber($number), $example, [StringComparison]::Ordinal)) { $sameNsn++ }
        }
      }
      catch { Resolve-OracleFailure $_ }
      return ("examples={0} possible={1} valid={2} nsnEqualsExample={3}" -f $examples, $possible, $valid, $sameNsn)
    }
    "ExampleE164RoundTripSweep" {
      # Every example number of the phone metadata (regions and non geo
      # entities, every description), written in E164 and parsed in its own
      # region ("001" for a non geo entity), formatted back as E164.
      $descNames = @("FixedLine", "Mobile", "TollFree", "PremiumRate", "SharedCost", "PersonalNumber",
        "Voip", "Pager", "Uan", "Voicemail", "NoInternationalDialling")
      $examples = 0; $roundTrip = 0; $valid = 0
      try {
        $territories = [System.Collections.Generic.List[object]]::new()
        foreach ($region in $util.GetSupportedRegions()) { $territories.Add(@($region, $util.GetMetadataForRegion($region))) }
        foreach ($cc in $util.GetSupportedGlobalNetworkCallingCodes()) {
          $territories.Add(@("001", $util.GetMetadataForNonGeographicalRegion($cc)))
        }
        foreach ($t in $territories) {
          foreach ($descName in $descNames) {
            # A property that does not exist is an error of this script
            # (strict mode), not an oracle answer.
            $desc = $t[1].$descName
            if ($null -eq $desc) { continue }
            $example = $desc.ExampleNumber
            if ([string]::IsNullOrEmpty($example)) { continue }
            $examples++
            $e164 = "+{0}{1}" -f $t[1].CountryCode, $example
            try { $number = $util.Parse($e164, $t[0]) }
            catch {
              # Only a parse the oracle refuses is skipped.
              if ($null -eq (Get-OracleThrown $_)) { throw }
              continue
            }
            $formatted = $util.Format($number, [PhoneNumbers.PhoneNumberFormat]::E164)
            if ([string]::Equals($formatted, $e164, [StringComparison]::Ordinal)) { $roundTrip++ }
            if ($util.IsValidNumber($number)) { $valid++ }
          }
        }
      }
      catch { Resolve-OracleFailure $_ }
      return ("examples={0} roundTrip={1} valid={2}" -f $examples, $roundTrip, $valid)
    }
    "TruncateTooLongNumber" {
      # TruncateTooLongNumber takes a PhoneNumber.Builder and changes it in
      # place: "<returned bool> <the number afterwards, as Fields>". The
      # argument must be a number: anything else is an error of the case.
      $number = ConvertTo-OracleObject @($Case["Args"])[0]
      if ($number -isnot [PhoneNumbers.PhoneNumber]) { throw "The argument of TruncateTooLongNumber must be a number, not a $($number.GetType().Name)." }
      $builder = $number.ToBuilder()
      $truncated = Invoke-OracleMethod ([PhoneNumbers.PhoneNumberUtil]) $util "TruncateTooLongNumber" @($builder)
      if ($truncated -isnot [bool]) { throw "TruncateTooLongNumber did not return a Boolean." }
      return "{0} {1}" -f $truncated, (Format-PhoneNumber $builder.Build() $fields)
    }
    "Regex" {
      $options = if ($Case.Contains("Options")) {
        ConvertTo-EnumMember ([System.Text.RegularExpressions.RegexOptions]) $Case["Options"] -Required
      }
      else { [System.Text.RegularExpressions.RegexOptions]::None }
      # Text and pattern in the same notation.
      $arguments = @((ConvertFrom-Visible $Case["Text"]), (ConvertFrom-Visible $Case["Pattern"]), $options)
      $isMatch = Invoke-OracleMethod ([System.Text.RegularExpressions.Regex]) $null "IsMatch" $arguments
      if ($isMatch -isnot [bool]) { throw "Regex.IsMatch did not return a Boolean." }
      return $isMatch.ToString()
    }
    "Methods" {
      $part = ConvertFrom-Visible $Case["Text"]
      $names = [PhoneNumbers.PhoneNumberUtil].GetMethods() |
        Where-Object { $_.Name.Contains($part) } | ForEach-Object Name | Sort-Object -Unique
      return [string]::Join(",", [string[]]@($names))
    }
    "EnumNames" { return [string]::Join(",", [enum]::GetNames([PhoneNumbers.PhoneNumberType])) }
    "BmpDigits" {
      $digits = 0
      $zeros = [System.Collections.Generic.List[string]]::new()
      try {
        for ($i = 0; $i -le 0xFFFF; $i++) {
          $d = [PhoneNumbers.PhoneNumberUtil]::NormalizeDigitsOnly([string][char]$i)
          if ($d.Length -eq 0) { continue }
          $digits++
          if ([string]::Equals($d, "0", [StringComparison]::Ordinal) -and $i + 9 -le 0xFFFF) {
            $run = -join (0..9 | ForEach-Object { [PhoneNumbers.PhoneNumberUtil]::NormalizeDigitsOnly([string][char]($i + $_)) })
            if ([string]::Equals($run, "0123456789", [StringComparison]::Ordinal)) { $zeros.Add($i.ToString("X4")) }
          }
        }
      }
      catch { Resolve-OracleFailure $_ }
      return ("{0} / {1}" -f $digits, [string]::Join(" ", $zeros))
    }
    default { throw "Unknown case kind '$($Case["Kind"])'." }
  }
}

function Format-CaseArgument {
  param($Value)
  if ($Value -is [System.Collections.IDictionary]) {
    return "{" + [string]::Join("; ", [string[]]@((Get-HashKeys $Value) | Sort-Object | ForEach-Object { "{0}={1}" -f $_, (Format-CaseArgument $Value[$_]) })) + "}"
  }
  if ($Value -is [array]) {
    return "[" + [string]::Join(", ", [string[]]@($Value | ForEach-Object { Format-CaseArgument $_ })) + "]"
  }
  if ($Value -is [string]) { return "'$Value'" }
  return "$Value"
}

function Get-CaseInput {
  param($Case)
  if ($Case.Contains("Name")) { return $Case["Name"] }
  switch ($Case["Kind"]) {
    "Find" {
      $text = "FindNumbers('{0}', '{1}', {2}" -f $Case["Text"], $Case["Region"], $(if ($Case.Contains("Leniency")) { $Case["Leniency"] } else { "VALID" })
      if ($Case.Contains("MaxTries")) { $text += ", maxTries {0}" -f $Case["MaxTries"] }
      return $text + ")"
    }
    "AsYouType" { return "AsYouTypeFormatter('{0}') <- '{1}'" -f $Case["Region"], $Case["Input"] }
    "Regex" {
      $options = if ($Case.Contains("Options")) { " " + $Case["Options"] } else { "" }
      return ".NET Regex '{0}'{1} on '{2}'" -f $Case["Pattern"], $options, $Case["Text"]
    }
    default {
      if (-not $Case.Contains("Method")) { return $Case["Kind"] }
      $shown = [System.Collections.Generic.List[string]]::new()
      if ($Case.Contains("Args")) {
        foreach ($a in @($Case["Args"])) { $shown.Add((Format-CaseArgument $a)) }
      }
      return "{0}.{1}({2})" -f $Case["Kind"], $Case["Method"], [string]::Join(", ", [string[]]@($shown))
    }
  }
}

# --- Load ----------------------------------------------------------------------

$caseDir = Join-Path $PSScriptRoot "oracle_claims"
$caseFiles = @(Get-ChildItem -LiteralPath $caseDir -Filter "*.psd1" | Where-Object { $_.BaseName -like $Source } | Sort-Object Name)
if ($caseFiles.Count -eq 0) {
  throw "No case file in '$caseDir' matches -Source '$Source'."
}
# The keys every case may carry, and per kind the keys it needs and the
# further keys it may have. Any other key, a missing one, or a value of the
# wrong shape is an error of the case file: the script stops before it runs
# anything.
$commonKeys = @("Where", "Kind", "Name", "Expected", "Oracle", "JavaNote", "Since")
$methodKind = @{ Required = @("Method"); Optional = @("Args", "Fields") }
$kindKeys = @{
  PhoneNumberUtil = $methodKind
  ShortNumberInfo = $methodKind
  PhoneNumberMatcher = $methodKind
  Find = @{ Required = @("Text", "Region"); Optional = @("Leniency", "MaxTries", "Extension") }
  AsYouType = @{ Required = @("Region", "Input"); Optional = @("RememberAt") }
  TruncateTooLongNumber = @{ Required = @("Args"); Optional = @("Fields") }
  Regex = @{ Required = @("Text", "Pattern"); Optional = @("Options") }
  Methods = @{ Required = @("Text"); Optional = @() }
  EnumNames = @{ Required = @(); Optional = @() }
  BmpDigits = @{ Required = @(); Optional = @() }
  ShortExampleSweep = @{ Required = @(); Optional = @() }
  ExampleE164RoundTripSweep = @{ Required = @(); Optional = @() }
}
$knownFields = @("cc", "nn", "nsn", "ext", "ilz", "lz", "raw", "ccs", "pdcc", "E164", "INTERNATIONAL", "NATIONAL",
  "RFC3966", "message")
$stringKeys = @("Where", "Kind", "Name", "Expected", "Oracle", "JavaNote", "Since", "Method", "Text", "Region",
  "Leniency", "Input", "Pattern", "Options")

# The errors of one case as strings (none: the case is well formed).
function Test-CaseShape {
  param($Case)
  $errors = [System.Collections.Generic.List[string]]::new()
  if ($Case -isnot [System.Collections.IDictionary]) {
    $errors.Add("a case must be a hashtable")
    return , $errors
  }
  $kind = if ($Case.Contains("Kind")) { $Case["Kind"] } else { $null }
  if ($kind -isnot [string] -or -not $kindKeys.ContainsKey($kind)) {
    $errors.Add(("unknown or missing Kind '{0}' (one of {1})" -f $kind, [string]::Join(", ", [string[]]@((Get-HashKeys $kindKeys) | Sort-Object))))
    return , $errors
  }
  $spec = $kindKeys[$kind]
  foreach ($key in (Get-HashKeys $Case)) {
    if ($commonKeys -cnotcontains $key -and $spec["Required"] -cnotcontains $key -and $spec["Optional"] -cnotcontains $key) {
      $errors.Add("key '$key' does not belong to a $kind case")
    }
  }
  foreach ($key in @("Where") + $spec["Required"]) {
    if (-not $Case.Contains($key)) { $errors.Add("missing key '$key' (a $kind case needs it)") }
  }
  foreach ($key in $stringKeys) {
    if ($Case.Contains($key) -and $Case[$key] -isnot [string]) { $errors.Add("key '$key' must be a string") }
  }
  if ($Case.Contains("JavaNote") -eq $Case.Contains("Expected")) {
    $errors.Add("needs exactly one of Expected and JavaNote")
  }
  if ($Case.Contains("JavaNote") -and -not $Case.Contains("Oracle")) {
    $errors.Add("has a JavaNote, so it needs Oracle")
  }
  if ($Case.Contains("Fields")) {
    $fieldList = @($Case["Fields"])
    if ($fieldList.Count -eq 0) { $errors.Add("Fields must not be empty (leave it out for the default)") }
    foreach ($field in $fieldList) {
      if ($field -isnot [string] -or $knownFields -cnotcontains $field) { $errors.Add("unknown field '$field' in Fields") }
    }
  }
  if ($Case.Contains("MaxTries") -and -not (Test-IsInteger $Case["MaxTries"])) {
    $errors.Add("MaxTries must be an integer")
  }
  if ($Case.Contains("Extension") -and $Case["Extension"] -isnot [bool]) { $errors.Add('Extension must be $true or $false') }
  if ($Case.Contains("RememberAt")) {
    $indices = @($Case["RememberAt"])
    if ($indices.Count -eq 0) { $errors.Add("RememberAt must not be empty (leave it out instead)") }
    $inputLength = -1
    if ($Case["Input"] -is [string]) {
      try { $inputLength = (ConvertFrom-Visible $Case["Input"]).Length } catch { $errors.Add("Input: $($_.Exception.Message)") }
    }
    $seen = [System.Collections.Generic.HashSet[int]]::new()
    foreach ($index in $indices) {
      if ($index -isnot [int]) { $errors.Add("RememberAt must list integers, not '$index'"); continue }
      if ($index -lt 0 -or ($inputLength -ge 0 -and $index -ge $inputLength)) {
        $errors.Add("RememberAt index $index is outside the input (0 to $($inputLength - 1))")
      }
      if (-not $seen.Add($index)) { $errors.Add("RememberAt lists $index twice") }
    }
  }
  if ($kind -eq "TruncateTooLongNumber" -and $Case.Contains("Args")) {
    $truncateArgs = @($Case["Args"])
    if ($truncateArgs.Count -ne 1 -or $truncateArgs[0] -isnot [System.Collections.IDictionary] -or $truncateArgs[0].Contains("Pattern")) {
      $errors.Add("a TruncateTooLongNumber case takes exactly one number argument")
    }
  }
  return , $errors
}

$cases = [System.Collections.Generic.List[object]]::new()
$shapeErrors = [System.Collections.Generic.List[string]]::new()
foreach ($file in $caseFiles) {
  $bytes = [System.IO.File]::ReadAllBytes($file.FullName)
  foreach ($b in $bytes) {
    if ($b -gt 0x7E -or ($b -lt 0x20 -and $b -ne 0x09 -and $b -ne 0x0A -and $b -ne 0x0D)) {
      throw "$($file.Name): only printable ASCII is allowed; write other characters as <U+XXXX>."
    }
  }
  $data = Import-PowerShellDataFile -LiteralPath $file.FullName
  # A file is exactly a Source and a non empty list of cases: a file that
  # checks nothing is an error, not a pass.
  foreach ($key in (Get-HashKeys $data)) {
    if ($key -cne "Source" -and $key -cne "Cases") { $shapeErrors.Add(("{0}: unknown top level key '{1}' (only Source and Cases)" -f $file.Name, $key)) }
  }
  if (-not $data.Contains("Source") -or $data["Source"] -isnot [string] -or [string]::IsNullOrWhiteSpace($data["Source"])) {
    $shapeErrors.Add(("{0}: needs a Source string" -f $file.Name))
  }
  $fileCases = @()
  if ($data.Contains("Cases")) { $fileCases = @($data["Cases"]) }
  if ($fileCases.Count -eq 0) {
    $shapeErrors.Add(("{0}: has no cases" -f $file.Name))
  }
  foreach ($case in $fileCases) {
    $caseWhere = if ($case -is [System.Collections.IDictionary] -and $case.Contains("Where")) { $case["Where"] } else { "?" }
    foreach ($problem in (Test-CaseShape $case)) {
      $shapeErrors.Add(("{0}: '{1}': {2}" -f $file.Name, $caseWhere, $problem))
    }
    $cases.Add([pscustomobject]@{ File = $file.BaseName; Source = $data["Source"]; Case = $case })
  }
}
if ($shapeErrors.Count -gt 0) {
  throw ("Malformed cases, nothing was run:" + [Environment]::NewLine + [string]::Join([Environment]::NewLine, $shapeErrors))
}

# --- Run -----------------------------------------------------------------------

$mismatches = 0
$divergences = 0
foreach ($entry in $cases) {
  $case = $entry.Case
  $recorded = if ($case.Contains("Oracle")) { [string]$case["Oracle"] } else { [string]$case["Expected"] }
  if ($case.Contains("Expected") -and -not [string]::Equals([string]$case["Expected"], $recorded, [StringComparison]::Ordinal)) {
    $divergences++
  }
  # An error of the case itself (an argument that cannot be built, no or
  # several fitting overloads, a value that does not convert, a result that
  # cannot be rendered, an error of this script) is a mismatch with its
  # message, never an answer.
  try {
    $results = @(Invoke-Case $case)
  }
  catch {
    $results = @([pscustomobject]@{ CaseError = $_.Exception.Message })
  }
  if ($results.Count -eq 1 -and $results[0] -is [pscustomobject] -and $null -ne $results[0].PSObject.Properties["CaseError"]) {
    $actual = "<case error: {0}>" -f $results[0].CaseError
    $ok = $false
  }
  elseif ($results.Count -eq 1 -and $results[0] -is [string]) {
    $actual = Format-Visible $results[0]
    $ok = [string]::Equals($actual, $recorded, [StringComparison]::Ordinal)
  }
  else {
    $actual = "<no single string result: {0} values>" -f $results.Count
    $ok = $false
  }
  if (-not $ok) { $mismatches++ }
  $where = "{0}: {1}" -f $entry.File, $case["Where"]
  if ($case.Contains("Since")) { $where += " (since {0})" -f $case["Since"] }
  $inputText = Get-CaseInput $case
  if ($ok -and -not $Detailed) {
    Write-Host ("OK       {0} | {1}" -f $where, $inputText)
    continue
  }
  Write-Host ("{0} {1}" -f $(if ($ok) { "OK      " } else { "MISMATCH" }), $where)
  Write-Host ("           input    : {0}" -f $inputText)
  if ($case.Contains("JavaNote")) {
    Write-Host ("           java/port: n/a ({0})" -f $case["JavaNote"])
  }
  else {
    Write-Host ("           java/port: '{0}'" -f $case["Expected"])
  }
  Write-Host ("           oracle   : '{0}'" -f $actual)
  if (-not $ok) {
    Write-Host ("           recorded : '{0}'" -f $recorded)
  }
}

Write-Host ("{0} cases in {1} file(s), {2} pinned divergences (recorded oracle answer differs from java/port), {3} mismatches" -f `
    $cases.Count, $caseFiles.Count, $divergences, $mismatches)
if ($mismatches -gt 0) {
  exit 1
}
exit 0
