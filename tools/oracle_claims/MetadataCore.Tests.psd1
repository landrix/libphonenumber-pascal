# Oracle claims of tests/LibPhoneNumber.MetadataCore.Tests.pas: every hand
# written expectation the unit attributes to the oracle, and the oracle
# answers quoted in its comments.
# Format: tools/oracle_claims/README.md.
#
# The port's format engine takes (country calling code, national significant
# number, extension) where the oracle takes a PhoneNumber;
# @{ CountryCode = ..; Nsn = '..' } builds that PhoneNumber (leading zeros of
# the NSN become NumberOfLeadingZeros). The two reference corpus gates of the
# unit (ReferenceCases_*) compare with tests/data/reference_cases_java_csharp.json,
# a generated oracle run of its own.
@{
  Source = 'tests/LibPhoneNumber.MetadataCore.Tests.pas'
  Cases = @(
    # --- Format engine: values of the reference corpus entries ---------------

    @{ Where = 'FormatEngine_PicksThePatternByLeadingDigitsAndFullMatch'; Kind = 'PhoneNumberUtil'; Method = 'Format'
       Args = @(@{ CountryCode = 49; Nsn = '30123456' }, 'INTERNATIONAL'); Expected = '+49 30 123456' }
    @{ Where = 'FormatEngine_PicksThePatternByLeadingDigitsAndFullMatch'; Kind = 'PhoneNumberUtil'; Method = 'Format'
       Args = @(@{ CountryCode = 49; Nsn = '30123456' }, 'NATIONAL'); Expected = '030 123456' }
    @{ Where = 'FormatEngine_PicksThePatternByLeadingDigitsAndFullMatch'; Kind = 'PhoneNumberUtil'; Method = 'Format'
       Args = @(@{ CountryCode = 49; Nsn = '30123456' }, 'RFC3966'); Expected = 'tel:+49-30-123456' }

    @{ Where = 'FormatEngine_FallsBackToTheRawNsn_WhenNoPatternMatches'; Kind = 'PhoneNumberUtil'; Method = 'Format'
       Args = @(@{ CountryCode = 49; Nsn = '1511234567' }, 'INTERNATIONAL'); Expected = '+49 1511234567' }
    @{ Where = 'FormatEngine_FallsBackToTheRawNsn_WhenNoPatternMatches'; Kind = 'PhoneNumberUtil'; Method = 'Format'
       Args = @(@{ CountryCode = 49; Nsn = '1511234567' }, 'NATIONAL'); Expected = '1511234567' }
    @{ Where = 'FormatEngine_FallsBackToTheRawNsn_WhenNoPatternMatches'; Kind = 'PhoneNumberUtil'; Method = 'Format'
       Args = @(@{ CountryCode = 49; Nsn = '1511234567' }, 'RFC3966'); Expected = 'tel:+49-1511234567' }

    @{ Where = 'FormatEngine_UsesTheIntlFormatsForInternationalAndRfc3966'; Kind = 'PhoneNumberUtil'; Method = 'Format'
       Args = @(@{ CountryCode = 54; Nsn = '91123456789' }, 'INTERNATIONAL'); Expected = '+54 9 11 2345-6789' }
    @{ Where = 'FormatEngine_UsesTheIntlFormatsForInternationalAndRfc3966'; Kind = 'PhoneNumberUtil'; Method = 'Format'
       Args = @(@{ CountryCode = 54; Nsn = '91123456789' }, 'NATIONAL'); Expected = '011 15-2345-6789' }
    @{ Where = 'FormatEngine_UsesTheIntlFormatsForInternationalAndRfc3966'; Kind = 'PhoneNumberUtil'; Method = 'Format'
       Args = @(@{ CountryCode = 54; Nsn = '91123456789' }, 'RFC3966'); Expected = 'tel:+54-9-11-2345-6789' }

    @{ Where = 'FormatEngine_SupportsTheCarrierCodePath'; Kind = 'PhoneNumberUtil'; Method = 'Format'
       Args = @(@{ CountryCode = 55; Nsn = '11961234567' }, 'NATIONAL'); Expected = '(11) 96123-4567' }

    # --- FormatByPattern with non ASCII separators ----------------------------

    @{ Where = 'FormatEngine_ScansSeparatorsAsCodePoints'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, 'NATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '$1<U+3000>$2-$3' }))
       Expected = '650<U+3000>253-0000' }
    @{ Where = 'FormatEngine_ScansSeparatorsAsCodePoints'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, 'RFC3966', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '$1<U+3000>$2-$3' }))
       Expected = 'tel:+1-650-253-0000' }
    @{ Where = 'FormatEngine_ScansSeparatorsAsCodePoints'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, 'RFC3966', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '<U+00A0><U+FF5E>$1 $2<U+FF0D>$3' }))
       Expected = 'tel:+1-650-253-0000' }

    # --- Extended formatter API -----------------------------------------------

    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, 'BS'); Expected = '1 (650) 253-0000' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 39; Nsn = '0236618300' }, 'IT'); Expected = '02 3661 8300' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 65; Nsn = '65218000' }, 'SG'); Expected = '6521 8000' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 54; Nsn = '91187654321' }, 'AR'); Expected = '011 15-8765-4321' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 49; Nsn = '1234' }, 'DE'); Expected = '1234' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 49; Nsn = '1234' }, 'GB'); Expected = '00 49 1234' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 1; Nsn = '9002530000' }, 'DE'); Expected = '00 1 900-253-0000' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, 'PL'); Expected = '00 1 650-253-0000' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 44; Nsn = '7912345678' }, 'US'); Expected = '011 44 7912 345678' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 39; Nsn = '0236618300' }, 'US'); Expected = '011 39 02 3661 8300' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 54; Nsn = '91187654321' }, 'US'); Expected = '011 54 9 11 8765-4321' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 800; Nsn = '12345678' }, 'US'); Expected = '011 800 1234 5678' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 39; Nsn = '0236618300' }, 'SG'); Expected = '+39 02 3661 8300' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, 'AQ'); Expected = '+1 650-253-0000' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, '001'); Expected = '+1 650-253-0000' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, 'XX'); Expected = '+1 650-253-0000' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 54; Nsn = '91187654321'; Extension = '1234' }, 'US'); Expected = '011 54 9 11 8765-4321 ext. 1234' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryCallingNumbers'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 54; Nsn = '91187654321'; Extension = '1234' }, 'AR'); Expected = '011 15-8765-4321 ext. 1234' }

    @{ Where = 'FormatEngine_FormatsOutOfCountryWithPreferredIntlPrefix'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 39; Nsn = '0236618300' }, 'AU'); Expected = '0011 39 02 3661 8300' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryWithPreferredIntlPrefix'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 54; Nsn = '91187654321'; Extension = '1234' }, 'AU'); Expected = '0011 54 9 11 8765-4321 ext. 1234' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryWithPreferredIntlPrefix'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 39; Nsn = '0236618300' }, 'RU'); Expected = '8~10 39 02 3661 8300' }
    @{ Where = 'FormatEngine_FormatsOutOfCountryWithPreferredIntlPrefix'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryCallingNumber'
       Args = @(@{ CountryCode = 39; Nsn = '0236618300' }, 'UZ'); Expected = '00 39 02 3661 8300' }

    @{ Where = 'FormatEngine_FormatsNationalNumbersWithACarrierCode'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithCarrierCode'
       Args = @(@{ CountryCode = 55; Nsn = '1130111234' }, ''); Expected = '(11) 3011-1234' }
    @{ Where = 'FormatEngine_FormatsNationalNumbersWithACarrierCode'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithCarrierCode'
       Args = @(@{ CountryCode = 55; Nsn = '1130111234' }, '21'); Expected = '0 21 (11) 3011-1234' }
    @{ Where = 'FormatEngine_FormatsNationalNumbersWithACarrierCode'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithCarrierCode'
       Args = @(@{ CountryCode = 55; Nsn = '11961234567' }, '15'); Expected = '0 15 (11) 96123-4567' }
    @{ Where = 'FormatEngine_FormatsNationalNumbersWithACarrierCode'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithCarrierCode'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, '15'); Expected = '(650) 253-0000' }
    @{ Where = 'FormatEngine_FormatsNationalNumbersWithACarrierCode'; Kind = 'PhoneNumberUtil'; Method = 'FormatNationalNumberWithCarrierCode'
       Args = @(@{ CountryCode = 0; Nsn = '12345' }, '89'); Expected = '12345' }

    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, 'NATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '($1) $2-$3' }))
       Expected = '(650) 253-0000' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, 'INTERNATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '($1) $2-$3' }))
       Expected = '+1 (650) 253-0000' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 1; Nsn = '6507129823' }, 'RFC3966', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '($1) $2-$3' }))
       Expected = 'tel:+1-650-712-9823' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 1; Nsn = '2423651234' }, 'NATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '$1 $2-$3'; NationalPrefixFormattingRule = '$NP ($FG)' }))
       Expected = '1 (242) 365-1234' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 1; Nsn = '2423651234' }, 'INTERNATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '$1 $2-$3'; NationalPrefixFormattingRule = '$NP ($FG)' }))
       Expected = '+1 242 365-1234' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 39; Nsn = '0236618300' }, 'NATIONAL', @(@{ Pattern = '(\d{2})(\d{5})(\d{3})'; Format = '$1-$2 $3'; NationalPrefixFormattingRule = '$NP ($FG)' }))
       Expected = '02-36618 300' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 39; Nsn = '0236618300' }, 'INTERNATIONAL', @(@{ Pattern = '(\d{2})(\d{5})(\d{3})'; Format = '$1-$2 $3'; NationalPrefixFormattingRule = '$NP ($FG)' }))
       Expected = '+39 02-36618 300' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 44; Nsn = '2070313000' }, 'NATIONAL', @(@{ Pattern = '(\d{2})(\d{4})(\d{4})'; Format = '$1 $2 $3'; NationalPrefixFormattingRule = '$NP$FG' }))
       Expected = '020 7031 3000' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 44; Nsn = '2070313000' }, 'NATIONAL', @(@{ Pattern = '(\d{2})(\d{4})(\d{4})'; Format = '$1 $2 $3'; NationalPrefixFormattingRule = '($NP$FG)' }))
       Expected = '(020) 7031 3000' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 44; Nsn = '2070313000' }, 'NATIONAL', @(@{ Pattern = '(\d{2})(\d{4})(\d{4})'; Format = '$1 $2 $3' }))
       Expected = '20 7031 3000' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000'; Extension = '4567' }, 'NATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '($1) $2-$3' }))
       Expected = '(650) 253-0000 ext. 4567' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, 'NATIONAL', @(@{ Pattern = '(\d{2})(\d{2})'; Format = '$1-$2' }))
       Expected = '6502530000' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, 'NATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '$1/$2/$3'; LeadingDigitsPattern = '9' }))
       Expected = '6502530000' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 1; Nsn = '6502530000' }, 'NATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '$1/$2/$3'; LeadingDigitsPattern = '6' }))
       Expected = '650/253/0000' }
    @{ Where = 'FormatEngine_FormatsByPattern'; Kind = 'PhoneNumberUtil'; Method = 'FormatByPattern'
       Args = @(@{ CountryCode = 0; Nsn = '12345' }, 'NATIONAL', @(@{ Pattern = '(\d{3})(\d{3})(\d{4})'; Format = '($1) $2-$3' }))
       Expected = '12345' }

    # --- Example numbers: E164 round trip in their own region -----------------

    # Older releases count the example numbers of their own metadata
    # (9.0.43: 1141, 9.0.42: 1143, 9.0.41: 1144), all of them round tripping.
    @{ Where = 'ExampleNumbers_RoundTripThroughTheParser'; Kind = 'ExampleE164RoundTripSweep'; Since = '9.0.44'
       Name = 'every example number, E164 parsed in its own region and formatted as E164; then IsValidNumber'
       Expected = 'examples=1140 roundTrip=1140 valid=1140' }

    # --- Entry path of parseHelper ---------------------------------------------

    # The same sweep as src.psd1 (9.0.41 answered differently, see there).
    @{ Where = 'UnicodeDecimalDigits_CoverTheBmpNdRuns'; Kind = 'BmpDigits'; Since = '9.0.42'
       Name = 'NormalizeDigitsOnly over the BMP: digit count / zeros of the runs of 0..9'
       Expected = '370 / 0030 0660 06F0 07C0 0966 09E6 0A66 0AE6 0B66 0BE6 0C66 0CE6 0D66 0DE6 0E50 0ED0 0F20 1040 1090 17E0 1810 1946 19D0 1A80 1A90 1B50 1BB0 1C40 1C50 A620 A8D0 A900 A9D0 A9F0 AA50 ABF0 FF10' }

    @{ Where = 'ExtractPossibleNumber_TreatsALoneSurrogateAsUnwanted'; Kind = 'PhoneNumberUtil'; Method = 'ExtractPossibleNumber'
       Args = @('650 253 0000<U+D800>'); Expected = '650 253 0000' }
    @{ Where = 'ExtractPossibleNumber_TreatsALoneSurrogateAsUnwanted'; Kind = 'PhoneNumberUtil'; Method = 'ExtractPossibleNumber'
       Args = @('650 253 0000<U+DC00>'); Expected = '650 253 0000' }
    @{ Where = 'ExtractPossibleNumber_TreatsALoneSurrogateAsUnwanted'; Kind = 'PhoneNumberUtil'; Method = 'ExtractPossibleNumber'
       Args = @('<U+D800>650 253 0000'); Expected = '650 253 0000' }

    @{ Where = 'IsViablePhoneNumber_PortsValidPhoneNumber'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('+49 351 8338916#', 'DE'); Expected = 'error=NOT_A_NUMBER' }
    @{ Where = 'IsViablePhoneNumber_PortsValidPhoneNumber'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('650 253 0000#', 'US'); Expected = 'cc=1 nsn=650253 ext=0000' }
  )
}
