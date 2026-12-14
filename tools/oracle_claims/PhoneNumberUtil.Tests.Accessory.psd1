# Oracle claims of tests/LibPhoneNumber.PhoneNumberUtil.Tests.pas, second half:
# the accessory API and the record taking overloads (Accessory_* and
# RecordOverloads_*). The first half is PhoneNumberUtil.Tests.psd1; the unit
# has more cases than Import-PowerShellDataFile reads from one file.
# Format: tools/oracle_claims/README.md.
@{
  Source = 'tests/LibPhoneNumber.PhoneNumberUtil.Tests.pas'
  Cases = @(
    # --- Accessory_ExampleNumbersMatchTheOracle ----------------------------------
    @{ Where = 'Accessory_ExampleNumbersMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumber'; Args = @('DE'); Expected = 'cc=49 nsn=30123456 ext=' }
    @{ Where = 'Accessory_ExampleNumbersMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumber'; Args = @('US'); Expected = 'cc=1 nsn=2015550123 ext=' }
    @{ Where = 'Accessory_ExampleNumbersMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('DE', 'MOBILE'); Expected = 'cc=49 nsn=15123456789 ext=' }
    @{ Where = 'Accessory_ExampleNumbersMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('DE', 'VOICEMAIL'); Expected = 'cc=49 nsn=177991234567 ext=' }
    @{ Where = 'Accessory_ExampleNumbersMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('DE', 'FIXED_LINE_OR_MOBILE'); Expected = 'cc=49 nsn=30123456 ext=' }
    @{ Where = 'Accessory_ExampleNumbersMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForNonGeoEntity'; Args = @(800); Expected = 'cc=800 nsn=12345678 ext=' }
    @{ Where = 'Accessory_ExampleNumbersMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForNonGeoEntity'; Args = @(979); Expected = 'cc=979 nsn=123456789 ext=' }
    @{ Where = 'Accessory_ExampleNumbersMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForNonGeoEntity'; Args = @(882); Expected = 'cc=882 nsn=3421234 ext=' }
    @{ Where = 'Accessory_ExampleNumbersMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForNonGeoEntity'; Args = @(49); Expected = 'null' }
    @{ Where = 'Accessory_ExampleNumbersMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumber'; Args = @('001'); Expected = 'null' }

    # --- Accessory_SupportedTypesMatchTheOracle ----------------------------------
    # A set is rendered sorted, so the order is not the one of the test comment.
    @{ Where = 'Accessory_SupportedTypesMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetSupportedTypesForRegion'; Args = @('DE'); Expected = 'FIXED_LINE ; MOBILE ; PAGER ; PERSONAL_NUMBER ; PREMIUM_RATE ; SHARED_COST ; TOLL_FREE ; UAN ; VOICEMAIL' }
    @{ Where = 'Accessory_SupportedTypesMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetSupportedTypesForRegion'; Args = @('US'); Expected = 'FIXED_LINE ; MOBILE ; PERSONAL_NUMBER ; PREMIUM_RATE ; TOLL_FREE' }
    @{ Where = 'Accessory_SupportedTypesMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetSupportedTypesForRegion'; Args = @('ZZ'); Expected = '' }
    @{ Where = 'Accessory_SupportedTypesMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetSupportedTypesForNonGeoEntity'; Args = @(800); Expected = 'TOLL_FREE' }
    @{ Where = 'Accessory_SupportedTypesMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetSupportedTypesForNonGeoEntity'; Args = @(979); Expected = 'PREMIUM_RATE' }
    @{ Where = 'Accessory_SupportedTypesMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetSupportedTypesForNonGeoEntity'; Args = @(49); Expected = '' }

    # --- Accessory_GeographyAndCodeLengthsMatchTheOracle -------------------------
    # Per row of the test table: the three values, then the type and INTERNATIONAL
    # format the row comment names.
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }); Expected = '2' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }); Expected = '2' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }); Expected = 'FIXED_LINE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+4930123456', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+49 30 123456' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+4915123456789'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+4915123456789'; Region = 'ZZ' }); Expected = '0' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+4915123456789'; Region = 'ZZ' }); Expected = '4' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+4915123456789'; Region = 'ZZ' }); Expected = 'MOBILE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+4915123456789', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+49 1512 3456789' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }); Expected = '3' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }); Expected = '3' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }); Expected = 'FIXED_LINE_OR_MOBILE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+16502530000', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+1 650-253-0000' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }); Expected = '0' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }); Expected = '3' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }); Expected = 'TOLL_FREE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+18002530000', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+1 800-253-0000' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }); Expected = '2' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }); Expected = '2' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }); Expected = 'FIXED_LINE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+390236618300', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+39 02 3661 8300' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+393123456789'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+393123456789'; Region = 'ZZ' }); Expected = '0' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+393123456789'; Region = 'ZZ' }); Expected = '3' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+393123456789'; Region = 'ZZ' }); Expected = 'MOBILE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+393123456789', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+39 312 345 6789' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+442070313000'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+442070313000'; Region = 'ZZ' }); Expected = '2' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+442070313000'; Region = 'ZZ' }); Expected = '2' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+442070313000'; Region = 'ZZ' }); Expected = 'FIXED_LINE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+442070313000', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+44 20 7031 3000' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+447912345678'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+447912345678'; Region = 'ZZ' }); Expected = '0' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+447912345678'; Region = 'ZZ' }); Expected = '4' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+447912345678'; Region = 'ZZ' }); Expected = 'MOBILE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+447912345678', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+44 7912 345678' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }); Expected = '3' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }); Expected = '3' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }); Expected = 'MOBILE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+5491123456789', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+54 9 11 2345-6789' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+541123456789'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+541123456789'; Region = 'ZZ' }); Expected = '2' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+541123456789'; Region = 'ZZ' }); Expected = '2' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+541123456789'; Region = 'ZZ' }); Expected = 'FIXED_LINE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+541123456789', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+54 11 2345-6789' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+8618912341234'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+8618912341234'; Region = 'ZZ' }); Expected = '0' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+8618912341234'; Region = 'ZZ' }); Expected = '3' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+8618912341234'; Region = 'ZZ' }); Expected = 'MOBILE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+8618912341234', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+86 189 1234 1234' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+861012345678'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+861012345678'; Region = 'ZZ' }); Expected = '2' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+861012345678'; Region = 'ZZ' }); Expected = '2' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+861012345678'; Region = 'ZZ' }); Expected = 'FIXED_LINE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+861012345678', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+86 10 1234 5678' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+523312345678'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+523312345678'; Region = 'ZZ' }); Expected = '2' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+523312345678'; Region = 'ZZ' }); Expected = '2' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+523312345678'; Region = 'ZZ' }); Expected = 'FIXED_LINE_OR_MOBILE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+523312345678', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+52 33 1234 5678' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+6565218000'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+6565218000'; Region = 'ZZ' }); Expected = '0' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+6565218000'; Region = 'ZZ' }); Expected = '4' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+6565218000'; Region = 'ZZ' }); Expected = 'FIXED_LINE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+6565218000', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+65 6521 8000' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }); Expected = '0' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }); Expected = '4' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }); Expected = 'TOLL_FREE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+80012345678', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+800 1234 5678' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @(@{ Parse = '+61236618300'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfGeographicalAreaCode'; Args = @(@{ Parse = '+61236618300'; Region = 'ZZ' }); Expected = '1' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+61236618300'; Region = 'ZZ' }); Expected = '1' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+61236618300'; Region = 'ZZ' }); Expected = 'FIXED_LINE' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+61236618300', 'ZZ'); Fields = @('INTERNATIONAL'); Expected = 'INTERNATIONAL=+61 2 3661 8300' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+4930123456 ext. 12', 'ZZ'); Expected = 'cc=49 nsn=30123456 ext=12' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetLengthOfNationalDestinationCode'; Args = @(@{ Parse = '+4930123456 ext. 12'; Region = 'ZZ' }); Expected = '2' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @('FIXED_LINE_OR_MOBILE', 49); Expected = 'True' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @('MOBILE', 55); Expected = 'True' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @('MOBILE', 49); Expected = 'False' }
    @{ Where = 'Accessory_GeographyAndCodeLengthsMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsNumberGeographical'; Args = @('TOLL_FREE', 52); Expected = 'False' }

    # --- Accessory_TruncateTooLongNumberMatchesTheOracle -------------------------
    # Kind TruncateTooLongNumber: the returned Boolean, then the number afterwards.
    @{ Where = 'Accessory_TruncateTooLongNumberMatchesTheOracle'; Kind = 'TruncateTooLongNumber'; Args = @(@{ Parse = '+165025300001'; Region = 'ZZ' }); Fields = @('nsn'); Name = 'TruncateTooLongNumber(Parse(''+165025300001'', ''ZZ''))'; Expected = 'True nsn=6502530000' }
    @{ Where = 'Accessory_TruncateTooLongNumberMatchesTheOracle'; Kind = 'TruncateTooLongNumber'; Args = @(@{ Parse = '+4480123456780123'; Region = 'ZZ' }); Fields = @('nsn'); Name = 'TruncateTooLongNumber(Parse(''+4480123456780123'', ''ZZ''))'; Expected = 'False nsn=80123456780123' }
    @{ Where = 'Accessory_TruncateTooLongNumberMatchesTheOracle'; Kind = 'TruncateTooLongNumber'; Args = @(@{ Parse = '+49301234567890'; Region = 'ZZ' }); Fields = @('nsn'); Name = 'TruncateTooLongNumber(Parse(''+49301234567890'', ''ZZ''))'; Expected = 'True nsn=301234567890' }
    @{ Where = 'Accessory_TruncateTooLongNumberMatchesTheOracle'; Kind = 'TruncateTooLongNumber'; Args = @(@{ Parse = '+3902366183001234'; Region = 'ZZ' }); Fields = @('nsn'); Name = 'TruncateTooLongNumber(Parse(''+3902366183001234'', ''ZZ''))'; Expected = 'True nsn=02366183001' }
    @{ Where = 'Accessory_TruncateTooLongNumberMatchesTheOracle'; Kind = 'TruncateTooLongNumber'; Args = @(@{ Parse = '+12401234567'; Region = 'ZZ' }); Fields = @('nsn'); Name = 'TruncateTooLongNumber(Parse(''+12401234567'', ''ZZ''))'; Expected = 'False nsn=2401234567' }
    @{ Where = 'Accessory_TruncateTooLongNumberMatchesTheOracle'; Kind = 'TruncateTooLongNumber'; Args = @(@{ Parse = '+11234'; Region = 'ZZ' }); Fields = @('nsn'); Name = 'TruncateTooLongNumber(Parse(''+11234'', ''ZZ''))'; Expected = 'False nsn=1234' }

    # --- Accessory_AlphaNumberMobileTokenAndNsnMatchTheOracle --------------------
    @{ Where = 'Accessory_AlphaNumberMobileTokenAndNsnMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsAlphaNumber'; Args = @('1800 six-flags'); Expected = 'True' }
    @{ Where = 'Accessory_AlphaNumberMobileTokenAndNsnMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsAlphaNumber'; Args = @('1800 six-flags ext. 1234'); Expected = 'True' }
    @{ Where = 'Accessory_AlphaNumberMobileTokenAndNsnMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsAlphaNumber'; Args = @('+800 six-flags'); Expected = 'True' }
    @{ Where = 'Accessory_AlphaNumberMobileTokenAndNsnMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsAlphaNumber'; Args = @('0800 FLOWERS'); Expected = 'True' }
    @{ Where = 'Accessory_AlphaNumberMobileTokenAndNsnMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsAlphaNumber'; Args = @('1800 123-1234'); Expected = 'False' }
    @{ Where = 'Accessory_AlphaNumberMobileTokenAndNsnMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsAlphaNumber'; Args = @('1 six-flags'); Expected = 'False' }
    @{ Where = 'Accessory_AlphaNumberMobileTokenAndNsnMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsAlphaNumber'; Args = @('+49 30 123456'); Expected = 'False' }
    @{ Where = 'Accessory_AlphaNumberMobileTokenAndNsnMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetCountryMobileToken'; Args = @(54); Expected = '9' }
    @{ Where = 'Accessory_AlphaNumberMobileTokenAndNsnMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetCountryMobileToken'; Args = @(49); Expected = '' }
    @{ Where = 'Accessory_AlphaNumberMobileTokenAndNsnMatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNationalSignificantNumber'; Args = @(@{ Parse = '02 3661 8300'; Region = 'IT' }); Expected = '0236618300' }

    # --- Accessory_NationalSignificantNumberMatchesTheOracle ---------------------
    @{ Where = 'Accessory_NationalSignificantNumberMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNationalSignificantNumber'; Args = @(@{  }); Expected = '0' }
    @{ Where = 'Accessory_NationalSignificantNumberMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNationalSignificantNumber'; Args = @(@{ CountryCode = 1 }); Expected = '0' }
    @{ Where = 'Accessory_NationalSignificantNumberMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNationalSignificantNumber'; Args = @(@{ Parse = '+100000000000650'; Region = 'ZZ' }); Expected = '0000000000650' }
    @{ Where = 'Accessory_NationalSignificantNumberMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNationalSignificantNumber'; Args = @(@{ Parse = '+10000000000650'; Region = 'ZZ' }); Expected = '0000000000650' }
    @{ Where = 'Accessory_NationalSignificantNumberMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNationalSignificantNumber'; Args = @(@{ Parse = '+39000000000000236'; Region = 'ZZ' }); Expected = '0000000000236' }
    @{ Where = 'Accessory_NationalSignificantNumberMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+100000000000650', 'ZZ'); Fields = @('nn', 'lz'); Expected = 'nn=650 lz=11' }
    @{ Where = 'Accessory_NationalSignificantNumberMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+10000000000650', 'ZZ'); Fields = @('nn', 'lz'); Expected = 'nn=650 lz=10' }
    @{ Where = 'Accessory_NationalSignificantNumberMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+39000000000000236', 'ZZ'); Fields = @('nn', 'lz'); Expected = 'nn=236 lz=12' }
    @{ Where = 'Accessory_NationalSignificantNumberMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNationalSignificantNumber'; Args = @(@{ CountryCode = 1; NationalNumber = 650; ItalianLeadingZero = $true; NumberOfLeadingZeros = 11 }); Expected = '0000000000650' }

    # --- RecordOverloads_MatchTheOracle ------------------------------------------
    # Per row of the test table, on Parse(Input, 'ZZ'). A null region renders as
    # 'null' (Java and the oracle return null; the port answers the empty string).
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }); Expected = 'FIXED_LINE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }); Expected = 'DE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }, 'MOBILE'); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }, 'MOBILE'); Expected = 'TOO_SHORT' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+4915123456789'; Region = 'ZZ' }); Expected = 'MOBILE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+4915123456789'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+4915123456789'; Region = 'ZZ' }); Expected = 'DE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+4915123456789'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+4915123456789'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+4915123456789'; Region = 'ZZ' }, 'MOBILE'); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+4915123456789'; Region = 'ZZ' }, 'MOBILE'); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+4915123456789'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }); Expected = 'FIXED_LINE_OR_MOBILE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }); Expected = 'US' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }, 'MOBILE'); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }, 'MOBILE'); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+16135550123'; Region = 'ZZ' }); Expected = 'FIXED_LINE_OR_MOBILE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+16135550123'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+16135550123'; Region = 'ZZ' }); Expected = 'CA' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+16135550123'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+16135550123'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+16135550123'; Region = 'ZZ' }, 'MOBILE'); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+16135550123'; Region = 'ZZ' }, 'MOBILE'); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+16135550123'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+12423570000'; Region = 'ZZ' }); Expected = 'MOBILE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+12423570000'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+12423570000'; Region = 'ZZ' }); Expected = 'BS' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+12423570000'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+12423570000'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+12423570000'; Region = 'ZZ' }, 'MOBILE'); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+12423570000'; Region = 'ZZ' }, 'MOBILE'); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+12423570000'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }); Expected = 'TOLL_FREE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }); Expected = 'US' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }, 'MOBILE'); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }, 'MOBILE'); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }); Expected = 'TOLL_FREE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }); Expected = '001' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }, 'MOBILE'); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }, 'MOBILE'); Expected = 'INVALID_LENGTH' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+97912345678'; Region = 'ZZ' }); Expected = 'UNKNOWN' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+97912345678'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+97912345678'; Region = 'ZZ' }); Expected = '001' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+97912345678'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+97912345678'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE_LOCAL_ONLY' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+97912345678'; Region = 'ZZ' }, 'MOBILE'); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+97912345678'; Region = 'ZZ' }, 'MOBILE'); Expected = 'INVALID_LENGTH' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+97912345678'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }); Expected = 'FIXED_LINE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }); Expected = 'IT' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }, 'MOBILE'); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }, 'MOBILE'); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+39848123456'; Region = 'ZZ' }); Expected = 'SHARED_COST' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+39848123456'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+39848123456'; Region = 'ZZ' }); Expected = 'IT' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+39848123456'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+39848123456'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+39848123456'; Region = 'ZZ' }, 'MOBILE'); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+39848123456'; Region = 'ZZ' }, 'MOBILE'); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+39848123456'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+904441234'; Region = 'ZZ' }); Expected = 'UAN' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+904441234'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+904441234'; Region = 'ZZ' }); Expected = 'TR' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+904441234'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+904441234'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+904441234'; Region = 'ZZ' }, 'MOBILE'); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+904441234'; Region = 'ZZ' }, 'MOBILE'); Expected = 'TOO_SHORT' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+904441234'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }); Expected = 'MOBILE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }); Expected = 'AR' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }, 'MOBILE'); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }, 'MOBILE'); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+11234567890'; Region = 'ZZ' }); Expected = 'UNKNOWN' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+11234567890'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+11234567890'; Region = 'ZZ' }); Expected = 'null' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+11234567890'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+11234567890'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+11234567890'; Region = 'ZZ' }, 'MOBILE'); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+11234567890'; Region = 'ZZ' }, 'MOBILE'); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+11234567890'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+493012'; Region = 'ZZ' }); Expected = 'UNKNOWN' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+493012'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+493012'; Region = 'ZZ' }); Expected = 'DE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+493012'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+493012'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+493012'; Region = 'ZZ' }, 'MOBILE'); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+493012'; Region = 'ZZ' }, 'MOBILE'); Expected = 'TOO_SHORT' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+493012'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+4930123456789012345'; Region = 'ZZ' }); Expected = 'UNKNOWN' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+4930123456789012345'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Parse = '+4930123456789012345'; Region = 'ZZ' }); Expected = 'DE' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ Parse = '+4930123456789012345'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+4930123456789012345'; Region = 'ZZ' }); Expected = 'TOO_LONG' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+4930123456789012345'; Region = 'ZZ' }, 'MOBILE'); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+4930123456789012345'; Region = 'ZZ' }, 'MOBILE'); Expected = 'TOO_LONG' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ Parse = '+4930123456789012345'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+493012'; Region = 'ZZ' }, 'FIXED_LINE'); Expected = 'IS_POSSIBLE_LOCAL_ONLY' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }, 'FIXED_LINE'); Expected = 'TOO_LONG' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ Parse = '+5491123456789'; Region = 'ZZ' }, 'FIXED_LINE'); Expected = 'False' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }, 'FIXED_LINE'); Expected = 'INVALID_LENGTH' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ Keep = '613 555 0123'; Region = 'CA' }); Expected = 'CA' }
    @{ Where = 'RecordOverloads_MatchTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Keep = '613 555 0123'; Region = 'CA' }); Expected = 'True' }

    # --- RecordOverloads_IsValidNumberForRegionMatchesTheOracle ------------------
    @{ Where = 'RecordOverloads_IsValidNumberForRegionMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }, 'DE'); Expected = 'True' }
    @{ Where = 'RecordOverloads_IsValidNumberForRegionMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }, 'US'); Expected = 'False' }
    @{ Where = 'RecordOverloads_IsValidNumberForRegionMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+4930123456'; Region = 'ZZ' }, '001'); Expected = 'False' }
    @{ Where = 'RecordOverloads_IsValidNumberForRegionMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+16135550123'; Region = 'ZZ' }, 'CA'); Expected = 'True' }
    @{ Where = 'RecordOverloads_IsValidNumberForRegionMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+16135550123'; Region = 'ZZ' }, 'US'); Expected = 'False' }
    @{ Where = 'RecordOverloads_IsValidNumberForRegionMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }, 'US'); Expected = 'True' }
    @{ Where = 'RecordOverloads_IsValidNumberForRegionMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+16502530000'; Region = 'ZZ' }, 'CA'); Expected = 'False' }
    @{ Where = 'RecordOverloads_IsValidNumberForRegionMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }, 'US'); Expected = 'True' }
    @{ Where = 'RecordOverloads_IsValidNumberForRegionMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+18002530000'; Region = 'ZZ' }, 'CA'); Expected = 'True' }
    @{ Where = 'RecordOverloads_IsValidNumberForRegionMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }, '001'); Expected = 'True' }
    @{ Where = 'RecordOverloads_IsValidNumberForRegionMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+80012345678'; Region = 'ZZ' }, 'US'); Expected = 'False' }
    @{ Where = 'RecordOverloads_IsValidNumberForRegionMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+493012'; Region = 'ZZ' }, 'DE'); Expected = 'False' }
    @{ Where = 'RecordOverloads_IsValidNumberForRegionMatchesTheOracle'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+11234567890'; Region = 'ZZ' }, 'US'); Expected = 'False' }

    # --- RecordOverloads_AcceptHandBuiltRecords ----------------------------------
    # The test passes the canonical region spelling to the oracle: 'DE' for 'de',
    # 'IT' for 'it' (the canonicalisation itself is a port rule).
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ CountryCode = 49; NationalNumber = 30123456 }); Expected = 'FIXED_LINE' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ CountryCode = 49; NationalNumber = 30123456 }); Expected = 'True' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ CountryCode = 49; NationalNumber = 30123456 }, 'DE'); Expected = 'True' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ CountryCode = 49; NationalNumber = 30123456 }); Expected = 'DE' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ CountryCode = 49; NationalNumber = 30123456 }); Expected = 'True' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ CountryCode = 49; NationalNumber = 30123456 }); Expected = 'IS_POSSIBLE' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForType'; Args = @(@{ CountryCode = 49; NationalNumber = 30123456 }, 'MOBILE'); Expected = 'False' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ CountryCode = 49; NationalNumber = 30123456 }, 'MOBILE'); Expected = 'TOO_SHORT' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ CountryCode = 49; NationalNumber = 30123456 }); Expected = 'True' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ CountryCode = 999; NationalNumber = 1234567 }); Expected = 'UNKNOWN' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ CountryCode = 999; NationalNumber = 1234567 }); Expected = 'False' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ CountryCode = 999; NationalNumber = 1234567 }, 'DE'); Expected = 'False' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{ CountryCode = 999; NationalNumber = 1234567 }); Expected = 'null' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{ CountryCode = 999; NationalNumber = 1234567 }); Expected = 'False' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ CountryCode = 999; NationalNumber = 1234567 }); Expected = 'INVALID_COUNTRY_CODE' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberForTypeWithReason'; Args = @(@{ CountryCode = 999; NationalNumber = 1234567 }, 'MOBILE'); Expected = 'INVALID_COUNTRY_CODE' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{ CountryCode = 999; NationalNumber = 1234567 }); Expected = 'True' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{  }); Expected = 'UNKNOWN' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{  }); Expected = 'False' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodeForNumber'; Args = @(@{  }); Expected = 'null' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @(@{  }); Expected = 'False' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{  }); Expected = 'INVALID_COUNTRY_CODE' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'CanBeInternationallyDialled'; Args = @(@{  }); Expected = 'True' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'GetNumberType'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }); Expected = 'FIXED_LINE' }
    @{ Where = 'RecordOverloads_AcceptHandBuiltRecords'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumberForRegion'; Args = @(@{ Parse = '+390236618300'; Region = 'ZZ' }, 'IT'); Expected = 'True' }

    # --- RecordOverloads_StringOverloadsAreUnchanged -----------------------------
    @{ Where = 'RecordOverloads_StringOverloadsAreUnchanged'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '030 123456'; Region = 'DE' }); Expected = 'True' }
    @{ Where = 'RecordOverloads_StringOverloadsAreUnchanged'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @('030 123456', 'DE'); Expected = 'True' }
    @{ Where = 'RecordOverloads_StringOverloadsAreUnchanged'; Kind = 'PhoneNumberUtil'; Method = 'IsValidNumber'; Args = @(@{ Parse = '+49 30 12'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'RecordOverloads_StringOverloadsAreUnchanged'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @('+49 30 12', 'ZZ'); Expected = 'True' }
    @{ Where = 'RecordOverloads_StringOverloadsAreUnchanged'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumberWithReason'; Args = @(@{ Parse = '+49 30 12'; Region = 'ZZ' }); Expected = 'IS_POSSIBLE' }
    # A string that does not parse is neither valid nor possible. The oracle has
    # no IsValidNumber(string, string): the cases show that the string does not
    # parse (so the port's string overload answers False) and the oracle's own
    # IsPossibleNumber(string, string).
    @{ Where = 'RecordOverloads_StringOverloadsAreUnchanged'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('abc', 'DE'); Name = 'IsValidNumber(''abc'', ''DE'') = False: Parse(''abc'', ''DE'')'; Expected = 'error=NOT_A_NUMBER' }
    @{ Where = 'RecordOverloads_StringOverloadsAreUnchanged'; Kind = 'PhoneNumberUtil'; Method = 'IsPossibleNumber'; Args = @('abc', 'DE'); Expected = 'False' }
    @{ Where = 'RecordOverloads_StringOverloadsAreUnchanged'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('030 123456', 'ZZ'); Name = 'IsValidNumber(''030 123456'', ''ZZ'') = False: Parse(''030 123456'', ''ZZ'')'; Expected = 'error=INVALID_COUNTRY_CODE' }
  )
}
