# Oracle claims of tests/LibPhoneNumber.PhoneNumberUtil.Tests.pas.
# Format: tools/oracle_claims/README.md. Expected = the value the test expects
# (the Java value); Oracle = the recorded oracle answer where it differs.
#
# The pinned Java-versus-oracle divergences, the oracle answers quoted in
# comments and every hand written expectation the unit attributes to the
# oracle. This file holds the parse, format and isNumberMatch tests; the
# Accessory_* and RecordOverloads_* tests are in
# PhoneNumberUtil.Tests.Accessory.psd1, because Import-PowerShellDataFile does
# not read that many cases from one file.
@{
  Source = 'tests/LibPhoneNumber.PhoneNumberUtil.Tests.pas'
  Cases = @(
    # --- Parse_SupplementaryCharactersFollowJavaNotTheOracle -----------------
    # Also the "Code point scanning" block of src/LibPhoneNumber.MetadataCore.pas.
    @{ Where = 'Parse_SupplementaryCharactersFollowJavaNotTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('<U+1D7CF><U+1D7D0><U+1D7D1>', 'US'); Expected = 'error=TOO_SHORT_NSN'; Oracle = 'error=NOT_A_NUMBER' }
    @{ Where = 'Parse_SupplementaryCharactersFollowJavaNotTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsViablePhoneNumber'
       Args = @('<U+1D7CF><U+1D7D0><U+1D7D1>'); Expected = 'True'; Oracle = 'False' }
    @{ Where = 'Parse_SupplementaryCharactersFollowJavaNotTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('+1 650 253 0000<U+10330>', 'ZZ'); Expected = 'error=NOT_A_NUMBER'; Oracle = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_SupplementaryCharactersFollowJavaNotTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('+1 650 253 0000<U+1D7CF>', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_SupplementaryCharactersFollowJavaNotTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('+1 650 253 000<U+1D7CF>', 'ZZ'); Expected = 'cc=1 nsn=650253000 ext=' }

    # --- Parse_ExtensionLabelsUseTheJavaCaseFoldingClosure --------------------
    # Also FoldExtnLabelChar in src/LibPhoneNumber.MetadataCore.pas.
    @{ Where = 'Parse_ExtensionLabelsUseTheJavaCaseFoldingClosure'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('+1 650 253 0000 exten<U+017F>ion 12', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=12'; Oracle = 'error=NOT_A_NUMBER' }
    @{ Where = 'Parse_ExtensionLabelsUseTheJavaCaseFoldingClosure'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('+1 650 253 0000 <U+0131>nt 12', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=12'; Oracle = 'error=NOT_A_NUMBER' }
    @{ Where = 'Parse_ExtensionLabelsUseTheJavaCaseFoldingClosure'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('+1 650 253 0000 <U+0130>NT 12', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=12'; Oracle = 'error=NOT_A_NUMBER' }
    @{ Where = 'Parse_ExtensionLabelsUseTheJavaCaseFoldingClosure'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('+1 650 253 0000 extension 12', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=12' }

    # --- Parse_ReturnsTooLongNsn_WhenDigitsExceedCapacity ---------------------
    # Also ParseHelper MaxNsnDigits in src/LibPhoneNumber.PhoneNumberUtil.pas.
    @{ Where = 'Parse_ReturnsTooLongNsn_WhenDigitsExceedCapacity (17 national digits)'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('+49 12345678901234567', 'DE'); Expected = 'cc=49 nsn=12345678901234567 ext=' }
    @{ Where = 'Parse_ReturnsTooLongNsn_WhenDigitsExceedCapacity (18 national digits)'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('+49 123456789012345678', 'DE'); Expected = 'error=TOO_LONG' }

    # --- Accessory_InvalidExampleNumberKeepsItsContract -----------------------
    @{ Where = 'Accessory_InvalidExampleNumberKeepsItsContract'; Kind = 'Methods'; Text = 'InvalidExampleNumber'
       Name = 'public PhoneNumberUtil methods whose name contains InvalidExampleNumber'
       JavaNote = 'oracle surface only; Java has getInvalidExampleNumber, the port TryGetInvalidExampleNumber'; Oracle = '' }

    # --- Parse_ExtensionMarkersFollowTheUpstreamExtnPattern ----------------------
    @{ Where = 'Parse_ExtensionMarkersFollowTheUpstreamExtnPattern'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+49 151 1234567 extension: 42', 'DE'); Expected = 'cc=49 nsn=1511234567 ext=42' }
    @{ Where = 'Parse_ExtensionMarkersFollowTheUpstreamExtnPattern'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+49 151 1234567 Durchwahl 77', 'DE'); Expected = 'error=TOO_LONG' }
    @{ Where = 'Parse_ExtensionMarkersFollowTheUpstreamExtnPattern'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+49 151 1234567 dw: 9', 'DE'); Expected = 'error=NOT_A_NUMBER' }
    @{ Where = 'Parse_ExtensionMarkersFollowTheUpstreamExtnPattern'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+49 151 12345678 ext 9', 'DE'); Expected = 'cc=49 nsn=15112345678 ext=9' }
    @{ Where = 'Parse_ExtensionMarkersFollowTheUpstreamExtnPattern'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+49 151 12345678 ext 9'; Region = 'DE' }); Expected = 'True' }

    # --- Parse_RejectsATrailingHashWithoutExtensionDigits ------------------------
    @{ Where = 'Parse_RejectsATrailingHashWithoutExtensionDigits'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+49 351 8338916#', 'DE'); Expected = 'error=NOT_A_NUMBER' }
    @{ Where = 'Parse_RejectsATrailingHashWithoutExtensionDigits'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+49 351 8338916', 'DE'); Expected = 'cc=49 nsn=3518338916 ext=' }
    @{ Where = 'Parse_RejectsATrailingHashWithoutExtensionDigits'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+49 351 8338916#12', 'DE'); Expected = 'cc=49 nsn=3518338916 ext=12' }

    # --- IsValidNumber_RejectsNanpN11Codes ---------------------------------------
    @{ Where = 'IsValidNumber_RejectsNanpN11Codes'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+1 202 411 0123'; Region = 'US' }); Expected = 'FIXED_LINE_OR_MOBILE' }
    @{ Where = 'IsValidNumber_RejectsNanpN11Codes'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+1 202 411 0123'; Region = 'US' }); Expected = 'True' }
    @{ Where = 'IsValidNumber_RejectsNanpN11Codes'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @('+1 202 411 0123', 'US'); Expected = 'True' }

    # --- Parse_ReturnsTooLongNsn_WhenDigitsExceedCapacity ------------------------
    @{ Where = 'Parse_ReturnsTooLongNsn_WhenDigitsExceedCapacity (19 national digits)'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+49 1234567890123456789', 'DE'); Expected = 'error=TOO_LONG' }

    # --- Parse_KeepsSignificantLeadingZero_WhenTerritoryHasNoNationalPrefix ------
    @{ Where = 'Parse_KeepsSignificantLeadingZero_WhenTerritoryHasNoNationalPrefix'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+2290195123456', 'BJ'); Fields = @('cc', 'nsn', 'E164'); Expected = 'cc=229 nsn=0195123456 E164=+2290195123456' }
    @{ Where = 'Parse_KeepsSignificantLeadingZero_WhenTerritoryHasNoNationalPrefix'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+2290195123456'; Region = 'BJ' }); Expected = 'True' }
    @{ Where = 'Parse_KeepsSignificantLeadingZero_WhenTerritoryHasNoNationalPrefix'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+242061234567', 'CG'); Fields = @('cc', 'nsn', 'E164'); Expected = 'cc=242 nsn=061234567 E164=+242061234567' }
    @{ Where = 'Parse_KeepsSignificantLeadingZero_WhenTerritoryHasNoNationalPrefix'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+242061234567'; Region = 'CG' }); Expected = 'True' }
    @{ Where = 'Parse_KeepsSignificantLeadingZero_WhenTerritoryHasNoNationalPrefix'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+2250123456789', 'CI'); Fields = @('cc', 'nsn', 'E164'); Expected = 'cc=225 nsn=0123456789 E164=+2250123456789' }
    @{ Where = 'Parse_KeepsSignificantLeadingZero_WhenTerritoryHasNoNationalPrefix'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+2250123456789'; Region = 'CI' }); Expected = 'True' }
    @{ Where = 'Parse_KeepsSignificantLeadingZero_WhenTerritoryHasNoNationalPrefix'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('0195123456', 'BJ'); Expected = 'cc=229 nsn=0195123456 ext=' }

    # --- Parse_UsesMainRegionMetadataAfterExplicitCallingCode --------------------
    @{ Where = 'Parse_UsesMainRegionMetadataAfterExplicitCallingCode'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 2345678', 'BB'); Fields = @('nsn', 'E164'); Expected = 'nsn=2345678 E164=+12345678' }
    @{ Where = 'Parse_UsesMainRegionMetadataAfterExplicitCallingCode'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('2345678', 'BB'); Fields = @('nsn', 'E164'); Expected = 'nsn=2462345678 E164=+12462345678' }
    @{ Where = 'Parse_UsesMainRegionMetadataAfterExplicitCallingCode'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('570000', 'GG'); Fields = @('nsn', 'E164'); Expected = 'nsn=1481570000 E164=+441481570000' }
    @{ Where = 'Parse_UsesMainRegionMetadataAfterExplicitCallingCode'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+441481570000', 'GG'); Fields = @('nsn', 'E164'); Expected = 'nsn=1481570000 E164=+441481570000' }

    # --- Parse_RollsBackANationalPrefixStripThatIsTooShort -----------------------
    @{ Where = 'Parse_RollsBackANationalPrefixStripThatIsTooShort'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 1234567890', 'US'); Fields = @('nsn', 'E164'); Expected = 'nsn=1234567890 E164=+11234567890' }
    @{ Where = 'Parse_RollsBackANationalPrefixStripThatIsTooShort'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @('+1 1234567890', 'US'); Expected = 'True' }
    @{ Where = 'Parse_RollsBackANationalPrefixStripThatIsTooShort'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+1 1234567890'; Region = 'US' }); Expected = 'False' }

    # --- FormatOutOfCountryCallingNumber_MatchesTheOracle ------------------------
    @{ Where = 'FormatOutOfCountryCallingNumber_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }, 'BS'); Expected = '1 (650) 253-0000' }
    @{ Where = 'FormatOutOfCountryCallingNumber_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }, 'IT'); Expected = '02 3661 8300' }
    @{ Where = 'FormatOutOfCountryCallingNumber_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'; Args = @(@{ Parse = '+19002530000'; Region = 'ZZ' }, 'DE'); Expected = '00 1 900-253-0000' }
    @{ Where = 'FormatOutOfCountryCallingNumber_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'; Args = @(@{ Parse = '+447912345678'; Region = 'ZZ' }, 'US'); Expected = '011 44 7912 345678' }
    @{ Where = 'FormatOutOfCountryCallingNumber_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }, 'US'); Expected = '011 800 1234 5678' }
    @{ Where = 'FormatOutOfCountryCallingNumber_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }, 'AU'); Expected = '0011 39 02 3661 8300' }
    @{ Where = 'FormatOutOfCountryCallingNumber_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }, 'RU'); Expected = '8~10 39 02 3661 8300' }
    @{ Where = 'FormatOutOfCountryCallingNumber_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }, 'SG'); Expected = '+39 02 3661 8300' }
    @{ Where = 'FormatOutOfCountryCallingNumber_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }, 'AQ'); Expected = '+1 650-253-0000' }
    @{ Where = 'FormatOutOfCountryCallingNumber_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }, '001'); Expected = '+1 650-253-0000' }
    @{ Where = 'FormatOutOfCountryCallingNumber_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }, ''); Expected = '+1 650-253-0000' }

    # --- FormatNationalNumberWithCarrierCode_MatchesTheOracle --------------------
    @{ Where = 'FormatNationalNumberWithCarrierCode_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithCarrierCode'; Args = @(@{ Parse = '+551130111234'; Region = 'ZZ' }, ''); Expected = '(11) 3011-1234' }
    @{ Where = 'FormatNationalNumberWithCarrierCode_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithCarrierCode'; Args = @(@{ Parse = '+551130111234'; Region = 'ZZ' }, '21'); Expected = '0 21 (11) 3011-1234' }
    @{ Where = 'FormatNationalNumberWithCarrierCode_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Format'; Args = @(@{ Parse = '+5511961234567'; Region = 'ZZ' }, 'NATIONAL'); Expected = '(11) 96123-4567' }
    @{ Where = 'FormatNationalNumberWithCarrierCode_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithCarrierCode'; Args = @(@{ Parse = '+5511961234567'; Region = 'ZZ' }, '15'); Expected = '0 15 (11) 96123-4567' }
    @{ Where = 'FormatNationalNumberWithCarrierCode_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithCarrierCode'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }, '15'); Expected = '(650) 253-0000' }
    @{ Where = 'FormatNationalNumberWithCarrierCode_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithCarrierCode'; Args = @(@{ CountryCode = 0; Nsn = '12345' }, '89'); Expected = '12345' }

    # --- FormatNationalNumberWithPreferredCarrierCode_PrefersTheParsedCode -------
    @{ Where = 'FormatNationalNumberWithPreferredCarrierCode_PrefersTheParsedCode'; Kind = 'PhoneNumberUtil'; Method = 'ParseAndKeepRawInput'; Args = @('012 3121286979', 'BR'); Fields = @('pdcc', 'nsn'); Expected = 'pdcc=12 nsn=3121286979' }
    @{ Where = 'FormatNationalNumberWithPreferredCarrierCode_PrefersTheParsedCode'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithPreferredCarrierCode'; Args = @(@{ Keep = '012 3121286979'; Region = 'BR' }, ''); Expected = '0 12 (31) 2128-6979' }
    @{ Where = 'FormatNationalNumberWithPreferredCarrierCode_PrefersTheParsedCode'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithPreferredCarrierCode'; Args = @(@{ Keep = '012 3121286979'; Region = 'BR' }, '99'); Expected = '0 12 (31) 2128-6979' }
    @{ Where = 'FormatNationalNumberWithPreferredCarrierCode_PrefersTheParsedCode'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithCarrierCode'; Args = @(@{ Keep = '012 3121286979'; Region = 'BR' }, '99'); Expected = '0 99 (31) 2128-6979' }
    @{ Where = 'FormatNationalNumberWithPreferredCarrierCode_PrefersTheParsedCode'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithCarrierCode'; Args = @(@{ Keep = '012 3121286979'; Region = 'BR' }, ''); Expected = '(31) 2128-6979' }
    @{ Where = 'FormatNationalNumberWithPreferredCarrierCode_PrefersTheParsedCode'; Kind = 'PhoneNumberUtil'; Method = 'Format'; Args = @(@{ Keep = '012 3121286979'; Region = 'BR' }, 'NATIONAL'); Expected = '(31) 2128-6979' }
    @{ Where = 'FormatNationalNumberWithPreferredCarrierCode_PrefersTheParsedCode'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('012 3121286979', 'BR'); Fields = @('pdcc'); Expected = 'pdcc=' }
    @{ Where = 'FormatNationalNumberWithPreferredCarrierCode_PrefersTheParsedCode'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithPreferredCarrierCode'; Args = @(@{ Parse = '012 3121286979'; Region = 'BR' }, '99'); Expected = '0 99 (31) 2128-6979' }
    @{ Where = 'FormatNationalNumberWithPreferredCarrierCode_PrefersTheParsedCode'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithPreferredCarrierCode'; Args = @(@{ Parse = '012 3121286979'; Region = 'BR' }, ''); Expected = '(31) 2128-6979' }

    # --- FormatByPattern_MatchesTheOracle ----------------------------------------
    @{ Where = 'FormatByPattern_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }, 'NATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '($1) $2-$3' })); Expected = '(650) 253-0000' }
    @{ Where = 'FormatByPattern_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }, 'INTERNATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '($1) $2-$3' })); Expected = '+1 (650) 253-0000' }
    @{ Where = 'FormatByPattern_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'; Args = @(@{ Parse = '+16507129823'; Region = 'ZZ' }, 'RFC3966', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '($1) $2-$3' })); Expected = 'tel:+1-650-712-9823' }
    @{ Where = 'FormatByPattern_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'; Args = @(@{ Parse = '+12423651234'; Region = 'ZZ' }, 'NATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '$1 $2-$3'; NationalPrefixFormattingRule = '$NP ($FG)' })); Expected = '1 (242) 365-1234' }
    @{ Where = 'FormatByPattern_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }, 'NATIONAL', @(@{ Pattern = '(\d{2})(\d{5})(\d{3})'; Format = '$1-$2 $3'; NationalPrefixFormattingRule = '$NP ($FG)' })); Expected = '02-36618 300' }
    @{ Where = 'FormatByPattern_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'; Args = @(@{ Parse = '+16502530000 ext. 4567'; Region = 'ZZ' }, 'NATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '($1) $2-$3' })); Expected = '(650) 253-0000 ext. 4567' }
    @{ Where = 'FormatByPattern_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }, 'INTERNATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '$1 $2-$3' })); Expected = '+1 650 253-0000' }

    # --- FormatInOriginalFormat_MatchesTheOracle ---------------------------------
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '+442087654321'; Region = 'GB' }, 'GB'); Expected = '+44 20 8765 4321' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '011442087654321'; Region = 'US' }, 'US'); Expected = '011 44 20 8765 4321' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '442087654321'; Region = 'GB' }, 'GB'); Expected = '44 20 8765 4321' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '02087654321'; Region = 'GB' }, 'GB'); Expected = '020 8765 4321' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '2087654321'; Region = 'GB' }, 'GB'); Expected = '20 8765 4321' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '18003456789'; Region = 'US' }, 'US'); Expected = '1 800-345-6789' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '2530000'; Region = 'US' }, 'US'); Expected = '253-0000' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '7345678901'; Region = 'US' }, 'US'); Expected = '(734) 567-8901' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '0734567 8901'; Region = 'US' }, 'US'); Expected = '0734567 8901' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '02-4567-8900'; Region = 'KR' }, 'KR'); Expected = '02-4567-8900' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '01180012345678'; Region = 'US' }, 'US'); Expected = '011 800 1234 5678' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '+80012345678'; Region = 'KR' }, 'KR'); Expected = '+800 1234 5678' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '3312345678'; Region = 'MX' }, 'MX'); Expected = '33 1234 5678' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '013312345678'; Region = 'MX' }, 'MX'); Expected = '013312345678' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '044(33)1234-5678'; Region = 'MX' }, 'MX'); Expected = '044(33)1234-5678' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '045(33)1234-5678'; Region = 'MX' }, 'MX'); Expected = '045(33)1234-5678' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '0212345678'; Region = 'IT' }, 'IT'); Expected = '02 1234 5678' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '00777012'; Region = 'JP' }, 'JP'); Expected = '0077-7012' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '0777012'; Region = 'JP' }, 'JP'); Expected = '0777012' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '012 3121286979'; Region = 'BR' }, 'BR'); Expected = '012 3121286979' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '0011 16502530000'; Region = 'AU' }, 'AU'); Expected = '0011 1 650-253-0000' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Keep = '0012 16502530000'; Region = 'AU' }, 'AU'); Expected = '0012 16502530000' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ Parse = '+442087654321'; Region = 'GB' }, 'GB'); Expected = '020 8765 4321' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ CountryCode = 1; Nsn = '650253000' }, 'US'); Expected = '650253000' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatInOriginalFormat'; Args = @(@{ CountryCode = 0; Nsn = '12345' }, 'US'); Expected = '12345' }
    @{ Where = 'FormatInOriginalFormat_MatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'; Args = @(@{ CountryCode = 0; Nsn = '12345' }, 'US'); Expected = '12345' }

    # --- Parse_AppliesExtractPossibleNumber --------------------------------------
    @{ Where = 'Parse_AppliesExtractPossibleNumber'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('*1234', 'US'); Expected = 'cc=1 nsn=1234 ext=' }
    @{ Where = 'Parse_AppliesExtractPossibleNumber'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('Tel: 650 253 0000', 'US'); Expected = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_AppliesExtractPossibleNumber'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('650 253 0000...', 'US'); Expected = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_AppliesExtractPossibleNumber'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('650 253 0000)', 'US'); Expected = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_AppliesExtractPossibleNumber'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('(530) 583-6985 x302/x2303', 'US'); Expected = 'cc=1 nsn=5305836985 ext=302' }
    @{ Where = 'Parse_AppliesExtractPossibleNumber'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('abc-def', 'US'); Expected = 'error=NOT_A_NUMBER' }

    # --- Parse_AppliesTheViabilityGate -------------------------------------------
    @{ Where = 'Parse_AppliesTheViabilityGate'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('12', 'US'); Expected = 'cc=1 nsn=12 ext=' }
    @{ Where = 'Parse_AppliesTheViabilityGate'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('1-2', 'US'); Expected = 'error=NOT_A_NUMBER' }
    @{ Where = 'Parse_AppliesTheViabilityGate'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('12;ext=34', 'US'); Expected = 'error=NOT_A_NUMBER' }
    @{ Where = 'Parse_AppliesTheViabilityGate'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('123;ext=45', 'US'); Expected = 'cc=1 nsn=123 ext=45' }
    @{ Where = 'Parse_AppliesTheViabilityGate'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000;ext=123456789012345678901', 'ZZ'); Expected = 'error=NOT_A_NUMBER' }
    @{ Where = 'Parse_AppliesTheViabilityGate'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('tel:+1-650-253-0000;phone-context=+1', 'ZZ'); Expected = 'error=NOT_A_NUMBER' }

    # --- Parse_HandlesRfc3966PhoneContext ----------------------------------------
    @{ Where = 'Parse_HandlesRfc3966PhoneContext'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('tel:253-0000;phone-context=+1-650', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_HandlesRfc3966PhoneContext'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('tel:253-0000;phone-context=www.google.com', 'US'); Expected = 'cc=1 nsn=2530000 ext=' }
    @{ Where = 'Parse_HandlesRfc3966PhoneContext'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('253-0000;phone-context=+1-650', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_HandlesRfc3966PhoneContext'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('tel:253-0000;isub=12345;phone-context=+1-650', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_HandlesRfc3966PhoneContext'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000;isub=12345', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_HandlesRfc3966PhoneContext'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('tel:253-0000;phone-context=1-650', 'US'); Expected = 'error=NOT_A_NUMBER' }
    @{ Where = 'Parse_HandlesRfc3966PhoneContext'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('tel:253-0000;phone-context=', 'US'); Expected = 'error=NOT_A_NUMBER' }

    # --- Parse_AcceptsUnicodeDecimalDigits ---------------------------------------
    @{ Where = 'Parse_AcceptsUnicodeDecimalDigits'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('<U+FF16><U+FF15><U+FF10><U+FF12><U+FF15><U+FF13><U+FF10><U+FF10><U+FF10><U+FF10>', 'US'); Expected = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_AcceptsUnicodeDecimalDigits'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('<U+FF0B><U+FF11><U+FF16><U+FF15><U+FF10><U+FF12><U+FF15><U+FF13><U+FF10><U+FF10><U+FF10><U+FF10>', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_AcceptsUnicodeDecimalDigits'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('<U+0666><U+0665><U+0660><U+0662><U+0665><U+0663><U+0660><U+0660><U+0660><U+0660>', 'US'); Expected = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_AcceptsUnicodeDecimalDigits'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('<U+096C><U+096B><U+0966><U+0968><U+096B><U+0969><U+0966><U+0966><U+0966><U+0966>', 'US'); Expected = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_AcceptsUnicodeDecimalDigits'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1<U+00A0>650<U+00A0>253 0000', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=' }

    # --- Parse_FillsTheExtensionFromEveryExtnBranch ------------------------------
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000;ext=1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 ext. 12345678901234567890', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=12345678901234567890' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 ext. 1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 extension: 1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 xtn 1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 anexo 1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 EXT. 1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 <U+0434><U+043E><U+0431> 1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 <U+FF45><U+FF58><U+FF54><U+FF4E> 1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 extensio<U+0301>n 1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 extensi<U+00F3>n 1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000<U+0009>ext 12', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=12' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 x123456789', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=123456789' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000#1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000<U+FF03>1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000<U+FF58>1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000~1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000<U+FF5E>1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 int 1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 <U+FF49><U+FF4E><U+FF54> 1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 - 503#', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=503' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000,,1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000;1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000,1234', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=1234' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 ext. <U+FF11><U+FF12><U+FF13><U+FF14>', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=<U+FF11><U+FF12><U+FF13><U+FF14>' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 x1234567890', 'ZZ'); Expected = 'error=TOO_LONG' }
    @{ Where = 'Parse_FillsTheExtensionFromEveryExtnBranch'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+1 650 253 0000 ext. 123456789012345678901', 'ZZ'); Expected = 'error=TOO_LONG' }

    # --- IsNumberMatch_CompareTwoNumbers -----------------------------------------
    @{ Where = 'IsNumberMatch_CompareTwoNumbers'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005'; Region = 'NZ' }, @{ Parse = '+64 3 331 6005'; Region = 'NZ' }); Expected = 'EXACT_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoNumbers'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005'; Region = 'NZ' }, @{ Parse = '+64 3 331 6006'; Region = 'NZ' }); Expected = 'NO_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoNumbers'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005'; Region = 'NZ' }, @{ Parse = '+1 650 253 0000'; Region = 'US' }); Expected = 'NO_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoNumbers'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005 extn 1234'; Region = 'NZ' }, @{ Parse = '+64 3 331 6005 extn 1235'; Region = 'NZ' }); Expected = 'NO_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoNumbers'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005 extn 1234'; Region = 'NZ' }, @{ Parse = '+64 3 331 6005'; Region = 'NZ' }); Expected = 'SHORT_NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoNumbers'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+1 345 657 1234'; Region = 'ZZ' }, @{ Parse = '+1 657 1234'; Region = 'ZZ' }); Expected = 'SHORT_NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoNumbers'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+39 02 3661 8300'; Region = 'IT' }, @{ Parse = '+39 2 3661 8300'; Region = 'IT' }); Expected = 'SHORT_NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoNumbers'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+39 02 3661 8300', 'IT'); Expected = 'cc=39 nsn=0236618300 ext=' }
    @{ Where = 'IsNumberMatch_CompareTwoNumbers'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+39 2 3661 8300', 'IT'); Expected = 'cc=39 nsn=236618300 ext=' }

    # --- IsNumberMatch_CompareTwoStrings -----------------------------------------
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005', '+64 3 331 6005'); Expected = 'EXACT_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005', '+64 03 331 6005'); Expected = 'EXACT_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005', '+64 03 331-6005'); Expected = 'EXACT_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+443316005', '+44 331 6005'); Expected = 'EXACT_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+80012345678', '+80012345678'); Expected = 'EXACT_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005 extn 1234', '+6433316005#1234'); Expected = 'EXACT_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005 ext. 1234', '+6433316005;ext=1234'); Expected = 'EXACT_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005', '3 331 6005'); Expected = 'NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005', '03 331 6005'); Expected = 'NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+81 345 657 1234', '345 657 1234'); Expected = 'NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('1234', '1234'); Expected = 'NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('331 6005', '331 6005'); Expected = 'NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005', '+64 03 331 6005 extn 1234'); Expected = 'SHORT_NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('3 331 6005', '331 6005'); Expected = 'SHORT_NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005', '331 6005'); Expected = 'SHORT_NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+1 345 657 1234', '657 1234'); Expected = 'SHORT_NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+1 345 657 1234', '345 657'); Expected = 'NO_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005', '+16433316005'); Expected = 'NO_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005', '+6133316005'); Expected = 'NO_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005', '+64 3 331 6006'); Expected = 'NO_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005 extn 1234', '+64 3 331 6005 extn 1235'); Expected = 'NO_MATCH' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('', '+64 3 331 6005'); Expected = 'NOT_A_NUMBER' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('abc', '+64 3 331 6005'); Expected = 'NOT_A_NUMBER' }
    @{ Where = 'IsNumberMatch_CompareTwoStrings'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @('+64 3 331 6005', 'abc'); Expected = 'NOT_A_NUMBER' }

    # --- IsNumberMatch_CompareNumberAndString ------------------------------------
    @{ Where = 'IsNumberMatch_CompareNumberAndString'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005'; Region = 'NZ' }, '+64 3 331 6005'); Expected = 'EXACT_MATCH' }
    @{ Where = 'IsNumberMatch_CompareNumberAndString'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005'; Region = 'NZ' }, '+6433316005'); Expected = 'EXACT_MATCH' }
    @{ Where = 'IsNumberMatch_CompareNumberAndString'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005'; Region = 'NZ' }, '03 331 6005'); Expected = 'NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareNumberAndString'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005'; Region = 'NZ' }, '3 331 6005'); Expected = 'NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareNumberAndString'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005'; Region = 'NZ' }, '331 6005'); Expected = 'SHORT_NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareNumberAndString'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005'; Region = 'NZ' }, '0331 6005'); Expected = 'SHORT_NSN_MATCH' }
    @{ Where = 'IsNumberMatch_CompareNumberAndString'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005'; Region = 'NZ' }, '+1 650 253 0000'); Expected = 'NO_MATCH' }
    @{ Where = 'IsNumberMatch_CompareNumberAndString'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberMatch'; Args = @(@{ Parse = '+64 3 331 6005'; Region = 'NZ' }, 'abc'); Expected = 'NOT_A_NUMBER' }

    # --- Parse_RetriesCountryCodeExtractionWithoutPlus ---------------------------
    @{ Where = 'Parse_RetriesCountryCodeExtractionWithoutPlus'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+01164 3 331 6005', 'US'); Fields = @('cc', 'nsn', 'E164'); Expected = 'cc=64 nsn=33316005 E164=+6433316005' }
    @{ Where = 'Parse_RetriesCountryCodeExtractionWithoutPlus'; Kind = 'PhoneNumberUtil'; Method = 'ParseAndKeepRawInput'; Args = @('+01164 3 331 6005', 'US'); Fields = @('ccs', 'raw'); Expected = 'ccs=FROM_NUMBER_WITH_IDD raw=+01164 3 331 6005' }
    @{ Where = 'Parse_RetriesCountryCodeExtractionWithoutPlus'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+0116502530000', 'US'); Expected = 'cc=65 nsn=02530000 ext=' }
    @{ Where = 'Parse_RetriesCountryCodeExtractionWithoutPlus'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+01116502530000', 'US'); Expected = 'cc=1 nsn=6502530000 ext=' }
    @{ Where = 'Parse_RetriesCountryCodeExtractionWithoutPlus'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+004930123456', 'DE'); Expected = 'cc=49 nsn=30123456 ext=' }
    @{ Where = 'Parse_RetriesCountryCodeExtractionWithoutPlus'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+00442079460321', 'GB'); Expected = 'cc=44 nsn=2079460321 ext=' }
    @{ Where = 'Parse_RetriesCountryCodeExtractionWithoutPlus'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+0011643316005', 'AU'); Expected = 'cc=64 nsn=3316005 ext=' }
    @{ Where = 'Parse_RetriesCountryCodeExtractionWithoutPlus'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+01164 3 331 6005', 'NZ'); Expected = 'error=INVALID_COUNTRY_CODE' }
    @{ Where = 'Parse_RetriesCountryCodeExtractionWithoutPlus'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+01164 3 331 6005', 'ZZ'); Expected = 'error=INVALID_COUNTRY_CODE' }
    @{ Where = 'Parse_RetriesCountryCodeExtractionWithoutPlus'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+06502530000', 'US'); Expected = 'error=INVALID_COUNTRY_CODE' }
    @{ Where = 'Parse_RetriesCountryCodeExtractionWithoutPlus'; Kind = 'PhoneNumberUtil'; Method = 'ParseAndKeepRawInput'; Args = @('+64 3 331 6005', 'US'); Fields = @('cc', 'nsn', 'ccs'); Expected = 'cc=64 nsn=33316005 ccs=FROM_NUMBER_WITH_PLUS_SIGN' }

  )
}
