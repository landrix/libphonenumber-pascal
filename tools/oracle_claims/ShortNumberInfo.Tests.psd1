# Oracle claims of tests/LibPhoneNumber.ShortNumberInfo.Tests.pas: every
# expectation of the ShortNumberInfo half of the unit (the metadata half checks
# the generated tables against the generator and the XML, not the oracle).
# Format: tools/oracle_claims/README.md.
#
# The port takes (country calling code, national significant number) where the
# oracle takes a PhoneNumber; @{ CountryCode = ..; Nsn = '..' } builds that
# PhoneNumber (leading zeros of the NSN become NumberOfLeadingZeros).
@{
  Source = 'tests/LibPhoneNumber.ShortNumberInfo.Tests.pas'
  Cases = @(
    @{ Where = 'IsEmergencyNumber_MatchesExactlyInSeveralRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('911', 'US'); Expected = 'True' }
    @{ Where = 'IsEmergencyNumber_MatchesExactlyInSeveralRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('112', 'US'); Expected = 'True' }
    @{ Where = 'IsEmergencyNumber_MatchesExactlyInSeveralRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('999', 'US'); Expected = 'False' }
    @{ Where = 'IsEmergencyNumber_MatchesExactlyInSeveralRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('999', 'GB'); Expected = 'True' }
    @{ Where = 'IsEmergencyNumber_MatchesExactlyInSeveralRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('112', 'DE'); Expected = 'True' }
    @{ Where = 'IsEmergencyNumber_MatchesExactlyInSeveralRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('110', 'DE'); Expected = 'True' }
    @{ Where = 'IsEmergencyNumber_MatchesExactlyInSeveralRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('1101', 'DE'); Expected = 'False' }
    @{ Where = 'IsEmergencyNumber_MatchesExactlyInSeveralRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('112', 'FR'); Expected = 'True' }
    @{ Where = 'IsEmergencyNumber_MatchesExactlyInSeveralRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('911', 'AU'); Expected = 'False' }

    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('911', 'US'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('9116666666', 'US'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('9116666666', 'US'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('1126666666', 'US'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('1126666666', 'US'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('1101', 'DE'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('999123', 'GB'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('112123', 'FR'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('000123', 'AU'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('1101', 'DE'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('999123', 'GB'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('112123', 'FR'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('000123', 'AU'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('999', 'US'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_AllowsAppendedDigits'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('911', 'AU'); Expected = 'False' }

    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('190', 'BR'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('190', 'BR'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('1900', 'BR'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('1900', 'BR'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('911', 'BR'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('911', 'BR'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('9111', 'BR'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('9111', 'BR'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('133', 'CL'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('1330', 'CL'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('133', 'CL'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('1330', 'CL'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('131', 'CL'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('112', 'CL'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('118', 'NI'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('1180', 'NI'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('118', 'NI'); Expected = 'True' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('1180', 'NI'); Expected = 'False' }
    @{ Where = 'ConnectsToEmergencyNumber_IsExactInBrazilChileAndNicaragua'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('911', 'NI'); Expected = 'False' }

    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('+911', 'US'); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('+911', 'US'); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('911', 'ZZ'); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('911', 'XX'); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('911', ''); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('112', '001'); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('', 'US'); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('', 'US'); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('abc', 'US'); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('911', 'ZZ'); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('911', 'XX'); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('911', ''); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('112', '001'); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_RejectALeadingPlusAndUnknownRegions'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('abc', 'US'); Expected = 'False' }

    # RegionArguments_AreCanonicalised: the port canonicalises the region argument
    # (a deliberate deviation); the expectations are the oracle answers for the
    # canonical spelling, so the cases run that spelling. The oracle itself takes
    # the region code as given: the last cases record its answer for 'us'.
    @{ Where = 'RegionArguments_AreCanonicalised (canonical spelling)'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('911', 'US'); Expected = 'True' }
    @{ Where = 'RegionArguments_AreCanonicalised (canonical spelling)'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('911', 'US'); Expected = 'True' }
    @{ Where = 'RegionArguments_AreCanonicalised (canonical spelling)'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('112 34', 'FR'); Expected = 'True' }
    @{ Where = 'RegionArguments_AreCanonicalised (canonical spelling)'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 1; Nsn = '911' }, 'US'); Expected = 'True' }
    @{ Where = 'RegionArguments_AreCanonicalised (canonical spelling)'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 1; Nsn = '911' }, 'US'); Expected = 'True' }
    @{ Where = 'RegionArguments_AreCanonicalised (canonical spelling)'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('911', 'XX'); Expected = 'False' }
    @{ Where = 'RegionArguments_AreCanonicalised (lower case, oracle only)'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('911', 'us')
       JavaNote = 'the port canonicalises the region and answers as for US'; Oracle = 'False' }
    @{ Where = 'RegionArguments_AreCanonicalised (lower case, oracle only)'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('911', 'us')
       JavaNote = 'the port canonicalises the region and answers as for US'; Oracle = 'False' }

    @{ Where = 'EmergencyNumbers_TolerateFormattingCharacters'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('9-1-1', 'US'); Expected = 'True' }
    @{ Where = 'EmergencyNumbers_TolerateFormattingCharacters'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('9-1-1', 'US'); Expected = 'True' }
    @{ Where = 'EmergencyNumbers_TolerateFormattingCharacters'; Kind = 'ShortNumberInfo'; Method = 'IsEmergencyNumber'; Args = @('112 34', 'FR'); Expected = 'False' }
    @{ Where = 'EmergencyNumbers_TolerateFormattingCharacters'; Kind = 'ShortNumberInfo'; Method = 'ConnectsToEmergencyNumber'; Args = @('112 34', 'FR'); Expected = 'True' }

    @{ Where = 'IsPossibleShortNumber_IsMoreLenientThanIsValid'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 1; Nsn = '123' }, 'US'); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsMoreLenientThanIsValid'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 1; Nsn = '123' }, 'US'); Expected = 'False' }
    @{ Where = 'IsPossibleShortNumber_IsMoreLenientThanIsValid'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 1; Nsn = '999' }, 'US'); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsMoreLenientThanIsValid'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 1; Nsn = '999' }, 'US'); Expected = 'False' }
    @{ Where = 'IsPossibleShortNumber_IsMoreLenientThanIsValid'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 49; Nsn = '12345' }, 'DE'); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsMoreLenientThanIsValid'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 49; Nsn = '12345' }, 'DE'); Expected = 'False' }
    @{ Where = 'IsPossibleShortNumber_IsMoreLenientThanIsValid'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 55; Nsn = '1911' }, 'BR'); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsMoreLenientThanIsValid'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 55; Nsn = '1911' }, 'BR'); Expected = 'False' }
    @{ Where = 'IsPossibleShortNumber_IsMoreLenientThanIsValid'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 49; Nsn = '115' }, 'DE'); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsMoreLenientThanIsValid'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 49; Nsn = '115' }, 'DE'); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsMoreLenientThanIsValid'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumber'; Args = @(@{ CountryCode = 49; Nsn = '115' }); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsMoreLenientThanIsValid'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumber'; Args = @(@{ CountryCode = 49; Nsn = '115' }); Expected = 'True' }

    # LeadingZeros_AreCappedAtTen: the parsed numbers of the test comment, and the
    # short number answers on them. The cap came with upstream (Java) 9.0.44; the
    # oracle releases 9.0.41 to 9.0.45 all give these answers.
    @{ Where = 'LeadingZeros_AreCappedAtTen (parse)'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+86 00000000000012', 'ZZ'); Fields = @('cc', 'nn', 'lz', 'nsn')
       Expected = 'cc=86 nn=12 lz=11 nsn=000000000012' }
    @{ Where = 'LeadingZeros_AreCappedAtTen (parse)'; Kind = 'PhoneNumberUtil'; Method = 'Parse'; Args = @('+86 00000000000123', 'ZZ'); Fields = @('cc', 'nn', 'lz', 'nsn')
       Expected = 'cc=86 nn=123 lz=10 nsn=0000000000123' }
    @{ Where = 'LeadingZeros_AreCappedAtTen'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumber'; Args = @(@{ Parse = '+86 00000000000012'; Region = 'ZZ' }); Expected = 'True' }
    @{ Where = 'LeadingZeros_AreCappedAtTen'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ Parse = '+86 00000000000012'; Region = 'ZZ' }, 'CN'); Expected = 'True' }
    @{ Where = 'LeadingZeros_AreCappedAtTen'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumber'; Args = @(@{ Parse = '+86 00000000000012'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'LeadingZeros_AreCappedAtTen'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ Parse = '+86 00000000000012'; Region = 'ZZ' }, 'CN'); Expected = 'False' }
    @{ Where = 'LeadingZeros_AreCappedAtTen'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCost'; Args = @(@{ Parse = '+86 00000000000012'; Region = 'ZZ' }); Expected = 'UNKNOWN_COST' }
    @{ Where = 'LeadingZeros_AreCappedAtTen'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ Parse = '+86 00000000000012'; Region = 'ZZ' }, 'CN'); Expected = 'UNKNOWN_COST' }
    @{ Where = 'LeadingZeros_AreCappedAtTen'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumber'; Args = @(@{ Parse = '+86 00000000000123'; Region = 'ZZ' }); Expected = 'False' }
    @{ Where = 'LeadingZeros_AreCappedAtTen'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ Parse = '+86 00000000000123'; Region = 'ZZ' }, 'CN'); Expected = 'False' }
    @{ Where = 'LeadingZeros_AreCappedAtTen (hand built, 200 zeros)'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumber'; Args = @(@{ CountryCode = 86; NationalNumber = 12; ItalianLeadingZero = $true; NumberOfLeadingZeros = 200 }); Expected = 'True' }

    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 7; Nsn = '1234' }, 'RU'); Expected = 'False' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 7; Nsn = '1234' }, 'KZ'); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumber'; Args = @(@{ CountryCode = 7; Nsn = '1234' }); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumber'; Args = @(@{ CountryCode = 7; Nsn = '1234' }); Expected = 'False' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 7; Nsn = '12345' }, 'RU'); Expected = 'False' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 7; Nsn = '12345' }, 'KZ'); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumber'; Args = @(@{ CountryCode = 7; Nsn = '12345' }); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumber'; Args = @(@{ CountryCode = 7; Nsn = '12345' }); Expected = 'False' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 7; Nsn = '12' }, 'RU'); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 7; Nsn = '12' }, 'KZ'); Expected = 'False' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumber'; Args = @(@{ CountryCode = 7; Nsn = '12' }); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumber'; Args = @(@{ CountryCode = 7; Nsn = '12' }); Expected = 'False' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 7; Nsn = '123456' }, 'RU'); Expected = 'False' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 7; Nsn = '123456' }, 'KZ'); Expected = 'False' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumber'; Args = @(@{ CountryCode = 7; Nsn = '123456' }); Expected = 'False' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 7; Nsn = '112' }, 'RU'); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 7; Nsn = '112' }, 'KZ'); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumber'; Args = @(@{ CountryCode = 7; Nsn = '112' }); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumber'; Args = @(@{ CountryCode = 7; Nsn = '112' }); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 7; Nsn = '112' }, 'RU'); Expected = 'True' }
    @{ Where = 'IsPossibleShortNumber_IsTheUnionOverAllRegionsOfTheCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 7; Nsn = '112' }, 'KZ'); Expected = 'True' }

    @{ Where = 'ShortNumbers_AreOnlyPossibleInTheirOwnCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 49; Nsn = '115' }, 'AT'); Expected = 'False' }
    @{ Where = 'ShortNumbers_AreOnlyPossibleInTheirOwnCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 49; Nsn = '115' }, 'AT'); Expected = 'False' }
    @{ Where = 'ShortNumbers_AreOnlyPossibleInTheirOwnCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 33; Nsn = '1000' }, 'US'); Expected = 'False' }
    @{ Where = 'ShortNumbers_AreOnlyPossibleInTheirOwnCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 33; Nsn = '1000' }, 'US'); Expected = 'False' }
    @{ Where = 'ShortNumbers_AreOnlyPossibleInTheirOwnCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumberForRegion'; Args = @(@{ CountryCode = 33; Nsn = '3200' }, 'GP'); Expected = 'False' }
    @{ Where = 'ShortNumbers_AreOnlyPossibleInTheirOwnCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 33; Nsn = '3200' }, 'GP'); Expected = 'False' }
    @{ Where = 'ShortNumbers_AreOnlyPossibleInTheirOwnCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsCarrierSpecificForRegion'; Args = @(@{ CountryCode = 33; Nsn = '611' }, 'US'); Expected = 'False' }
    @{ Where = 'ShortNumbers_AreOnlyPossibleInTheirOwnCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsSmsServiceForRegion'; Args = @(@{ CountryCode = 33; Nsn = '30000' }, 'US'); Expected = 'False' }
    @{ Where = 'ShortNumbers_AreOnlyPossibleInTheirOwnCallingCode'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 33; Nsn = '1000' }, 'US'); Expected = 'UNKNOWN_COST' }

    @{ Where = 'GetExpectedCostForRegion_CoversAllFourCostCategories'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 33; Nsn = '1000' }, 'FR'); Expected = 'PREMIUM_RATE' }
    @{ Where = 'GetExpectedCostForRegion_CoversAllFourCostCategories'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 33; Nsn = '611' }, 'FR'); Expected = 'STANDARD_RATE' }
    @{ Where = 'GetExpectedCostForRegion_CoversAllFourCostCategories'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 49; Nsn = '110' }, 'DE'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCostForRegion_CoversAllFourCostCategories'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 49; Nsn = '115' }, 'DE'); Expected = 'UNKNOWN_COST' }
    @{ Where = 'GetExpectedCostForRegion_CoversAllFourCostCategories'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '24280' }, 'US'); Expected = 'PREMIUM_RATE' }
    @{ Where = 'GetExpectedCostForRegion_CoversAllFourCostCategories'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '23333' }, 'US'); Expected = 'STANDARD_RATE' }
    @{ Where = 'GetExpectedCostForRegion_CoversAllFourCostCategories'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 55; Nsn = '102' }, 'BR'); Expected = 'STANDARD_RATE' }
    @{ Where = 'GetExpectedCostForRegion_TreatsEmergencyNumbersAsTollFree'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '911' }, 'US'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCostForRegion_TreatsEmergencyNumbersAsTollFree'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '112' }, 'US'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCostForRegion_TreatsEmergencyNumbersAsTollFree'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 55; Nsn = '190' }, 'BR'); Expected = 'TOLL_FREE' }

    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '24280' }, 'CA'); Expected = 'UNKNOWN_COST' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '23333' }, 'CA'); Expected = 'UNKNOWN_COST' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '211' }, 'US'); Expected = 'UNKNOWN_COST' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '211' }, 'CA'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '911' }, 'CA'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '911' }, 'SX'); Expected = 'UNKNOWN_COST' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '911' }, 'TT'); Expected = 'UNKNOWN_COST' }
    # '988' is TOLL_FREE in every region of calling code 1 (the list of
    # GetRegionCodesForCountryCode(1) on the pinned oracle).
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'US'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'AG'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'AI'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'AS'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'BB'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'BM'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'BS'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'CA'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'DM'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'DO'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'GD'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'GU'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'JM'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'KN'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'KY'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'LC'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'MP'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'MS'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'PR'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'SX'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'TC'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'TT'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'VC'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'VG'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCostForRegion'; Args = @(@{ CountryCode = 1; Nsn = '988' }, 'VI'); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode (per region, test comment)'; Kind = 'PhoneNumberUtil'; Method = 'GetRegionCodesForCountryCode'; Args = @(1); Expected = 'US ; AG ; AI ; AS ; BB ; BM ; BS ; CA ; DM ; DO ; GD ; GU ; JM ; KN ; KY ; LC ; MP ; MS ; PR ; SX ; TC ; TT ; VC ; VG ; VI' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCost'; Args = @(@{ CountryCode = 1; Nsn = '24280' }); Expected = 'PREMIUM_RATE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCost'; Args = @(@{ CountryCode = 1; Nsn = '23333' }); Expected = 'UNKNOWN_COST' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCost'; Args = @(@{ CountryCode = 1; Nsn = '211' }); Expected = 'UNKNOWN_COST' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCost'; Args = @(@{ CountryCode = 1; Nsn = '911' }); Expected = 'UNKNOWN_COST' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCost'; Args = @(@{ CountryCode = 1; Nsn = '988' }); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCost'; Args = @(@{ CountryCode = 49; Nsn = '110' }); Expected = 'TOLL_FREE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCost'; Args = @(@{ CountryCode = 33; Nsn = '1000' }); Expected = 'PREMIUM_RATE' }
    @{ Where = 'GetExpectedCost_MergesTheRegionsOfASharedCallingCode'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCost'; Args = @(@{ CountryCode = 33; Nsn = '611' }); Expected = 'STANDARD_RATE' }

    @{ Where = 'GetExpectedCost_IsUnknownForAnUnknownCallingCode'; Kind = 'ShortNumberInfo'; Method = 'GetExpectedCost'; Args = @(@{ CountryCode = 999; Nsn = '911' }); Expected = 'UNKNOWN_COST' }
    @{ Where = 'GetExpectedCost_IsUnknownForAnUnknownCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumber'; Args = @(@{ CountryCode = 999; Nsn = '911' }); Expected = 'False' }
    @{ Where = 'GetExpectedCost_IsUnknownForAnUnknownCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumber'; Args = @(@{ CountryCode = 999; Nsn = '911' }); Expected = 'False' }
    @{ Where = 'GetExpectedCost_IsUnknownForAnUnknownCallingCode'; Kind = 'ShortNumberInfo'; Method = 'IsCarrierSpecific'; Args = @(@{ CountryCode = 999; Nsn = '911' }); Expected = 'False' }

    @{ Where = 'SharedCallingCode_IsValidInAnyOfItsRegions'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 1; Nsn = '10000' }, 'US'); Expected = 'False' }
    @{ Where = 'SharedCallingCode_IsValidInAnyOfItsRegions'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 1; Nsn = '10000' }, 'CA'); Expected = 'True' }
    @{ Where = 'SharedCallingCode_IsValidInAnyOfItsRegions'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumber'; Args = @(@{ CountryCode = 1; Nsn = '10000' }); Expected = 'True' }
    @{ Where = 'SharedCallingCode_IsValidInAnyOfItsRegions'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumber'; Args = @(@{ CountryCode = 1; Nsn = '10000' }); Expected = 'True' }
    @{ Where = 'SharedCallingCode_IsValidInAnyOfItsRegions'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 1; Nsn = '211' }, 'US'); Expected = 'True' }
    @{ Where = 'SharedCallingCode_IsValidInAnyOfItsRegions'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumberForRegion'; Args = @(@{ CountryCode = 1; Nsn = '211' }, 'CA'); Expected = 'True' }
    @{ Where = 'SharedCallingCode_IsValidInAnyOfItsRegions'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumber'; Args = @(@{ CountryCode = 1; Nsn = '211' }); Expected = 'True' }
    @{ Where = 'SharedCallingCode_IsValidInAnyOfItsRegions'; Kind = 'ShortNumberInfo'; Method = 'IsValidShortNumber'; Args = @(@{ CountryCode = 1; Nsn = '123' }); Expected = 'False' }
    @{ Where = 'SharedCallingCode_IsValidInAnyOfItsRegions'; Kind = 'ShortNumberInfo'; Method = 'IsPossibleShortNumber'; Args = @(@{ CountryCode = 1; Nsn = '123' }); Expected = 'True' }

    @{ Where = 'IsCarrierSpecific_FollowsTheCarrierSpecificDescription'; Kind = 'ShortNumberInfo'; Method = 'IsCarrierSpecificForRegion'; Args = @(@{ CountryCode = 33; Nsn = '611' }, 'FR'); Expected = 'True' }
    @{ Where = 'IsCarrierSpecific_FollowsTheCarrierSpecificDescription'; Kind = 'ShortNumberInfo'; Method = 'IsCarrierSpecific'; Args = @(@{ CountryCode = 33; Nsn = '611' }); Expected = 'True' }
    @{ Where = 'IsCarrierSpecific_FollowsTheCarrierSpecificDescription'; Kind = 'ShortNumberInfo'; Method = 'IsCarrierSpecificForRegion'; Args = @(@{ CountryCode = 55; Nsn = '151' }, 'BR'); Expected = 'True' }
    @{ Where = 'IsCarrierSpecific_FollowsTheCarrierSpecificDescription'; Kind = 'ShortNumberInfo'; Method = 'IsCarrierSpecific'; Args = @(@{ CountryCode = 55; Nsn = '151' }); Expected = 'True' }
    @{ Where = 'IsCarrierSpecific_FollowsTheCarrierSpecificDescription'; Kind = 'ShortNumberInfo'; Method = 'IsCarrierSpecificForRegion'; Args = @(@{ CountryCode = 1; Nsn = '211' }, 'US'); Expected = 'True' }
    @{ Where = 'IsCarrierSpecific_FollowsTheCarrierSpecificDescription'; Kind = 'ShortNumberInfo'; Method = 'IsCarrierSpecificForRegion'; Args = @(@{ CountryCode = 1; Nsn = '211' }, 'CA'); Expected = 'True' }
    @{ Where = 'IsCarrierSpecific_FollowsTheCarrierSpecificDescription'; Kind = 'ShortNumberInfo'; Method = 'IsCarrierSpecific'; Args = @(@{ CountryCode = 1; Nsn = '211' }); Expected = 'True' }
    @{ Where = 'IsCarrierSpecific_FollowsTheCarrierSpecificDescription'; Kind = 'ShortNumberInfo'; Method = 'IsCarrierSpecificForRegion'; Args = @(@{ CountryCode = 33; Nsn = '1000' }, 'FR'); Expected = 'False' }
    @{ Where = 'IsCarrierSpecific_FollowsTheCarrierSpecificDescription'; Kind = 'ShortNumberInfo'; Method = 'IsCarrierSpecific'; Args = @(@{ CountryCode = 33; Nsn = '1000' }); Expected = 'False' }
    @{ Where = 'IsCarrierSpecific_FollowsTheCarrierSpecificDescription'; Kind = 'ShortNumberInfo'; Method = 'IsCarrierSpecific'; Args = @(@{ CountryCode = 1; Nsn = '10000' }); Expected = 'False' }

    @{ Where = 'IsSmsServiceForRegion_FollowsTheSmsServicesDescription'; Kind = 'ShortNumberInfo'; Method = 'IsSmsServiceForRegion'; Args = @(@{ CountryCode = 33; Nsn = '30000' }, 'FR'); Expected = 'True' }
    @{ Where = 'IsSmsServiceForRegion_FollowsTheSmsServicesDescription'; Kind = 'ShortNumberInfo'; Method = 'IsSmsServiceForRegion'; Args = @(@{ CountryCode = 1; Nsn = '24280' }, 'US'); Expected = 'True' }
    @{ Where = 'IsSmsServiceForRegion_FollowsTheSmsServicesDescription'; Kind = 'ShortNumberInfo'; Method = 'IsSmsServiceForRegion'; Args = @(@{ CountryCode = 1; Nsn = '10000' }, 'CA'); Expected = 'True' }
    @{ Where = 'IsSmsServiceForRegion_FollowsTheSmsServicesDescription'; Kind = 'ShortNumberInfo'; Method = 'IsSmsServiceForRegion'; Args = @(@{ CountryCode = 1; Nsn = '10000' }, 'US'); Expected = 'False' }
    @{ Where = 'IsSmsServiceForRegion_FollowsTheSmsServicesDescription'; Kind = 'ShortNumberInfo'; Method = 'IsSmsServiceForRegion'; Args = @(@{ CountryCode = 33; Nsn = '611' }, 'FR'); Expected = 'False' }
    @{ Where = 'IsSmsServiceForRegion_FollowsTheSmsServicesDescription'; Kind = 'ShortNumberInfo'; Method = 'IsSmsServiceForRegion'; Args = @(@{ CountryCode = 49; Nsn = '115' }, 'DE'); Expected = 'False' }

    # ExampleShortNumbers_AreReadOffTheMetadata: GetExampleShortNumber and
    # GetExampleShortNumberForCost are internal in the oracle; the script reaches
    # them through reflection.
    @{ Where = 'ExampleShortNumbers_AreReadOffTheMetadata'; Kind = 'ShortNumberInfo'; Method = 'GetExampleShortNumberForCost'; Args = @('FR', 'PREMIUM_RATE'); Expected = '1000' }
    @{ Where = 'ExampleShortNumbers_AreReadOffTheMetadata'; Kind = 'ShortNumberInfo'; Method = 'GetExampleShortNumberForCost'; Args = @('FR', 'STANDARD_RATE'); Expected = '611' }
    @{ Where = 'ExampleShortNumbers_AreReadOffTheMetadata'; Kind = 'ShortNumberInfo'; Method = 'GetExampleShortNumberForCost'; Args = @('US', 'PREMIUM_RATE'); Expected = '24280' }
    @{ Where = 'ExampleShortNumbers_AreReadOffTheMetadata'; Kind = 'ShortNumberInfo'; Method = 'GetExampleShortNumberForCost'; Args = @('US', 'STANDARD_RATE'); Expected = '23333' }
    @{ Where = 'ExampleShortNumbers_AreReadOffTheMetadata'; Kind = 'ShortNumberInfo'; Method = 'GetExampleShortNumberForCost'; Args = @('US', 'UNKNOWN_COST'); Expected = '' }
    @{ Where = 'ExampleShortNumbers_AreReadOffTheMetadata'; Kind = 'ShortNumberInfo'; Method = 'GetExampleShortNumberForCost'; Args = @('DE', 'PREMIUM_RATE'); Expected = '' }
    @{ Where = 'ExampleShortNumbers_AreReadOffTheMetadata'; Kind = 'ShortNumberInfo'; Method = 'GetExampleShortNumberForCost'; Args = @('XX', 'TOLL_FREE'); Expected = '' }
    @{ Where = 'ExampleShortNumbers_AreReadOffTheMetadata'; Kind = 'ShortNumberInfo'; Method = 'GetExampleShortNumber'; Args = @('XX'); Expected = '' }
    # The test only checks that DE has a (non empty) example; the case records which.
    @{ Where = 'ExampleShortNumbers_AreReadOffTheMetadata'; Kind = 'ShortNumberInfo'; Method = 'GetExampleShortNumber'; Args = @('DE'); Expected = '110' }

    @{ Where = 'EveryShortCodeExampleNumber_IsAValidShortNumberInItsRegion'; Kind = 'ShortExampleSweep'
       Name = 'every region: GetExampleShortNumber, parsed in the region: IsPossibleShortNumberForRegion, IsValidShortNumberForRegion, NSN = example'
       Expected = 'examples=241 possible=241 valid=241 nsnEqualsExample=241' }
  )
}
