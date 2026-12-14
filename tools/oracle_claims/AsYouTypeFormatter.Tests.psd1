# Oracle claims of tests/LibPhoneNumber.AsYouTypeFormatter.Tests.pas (the
# fixture TAsYouTypeFormatterTests; the upstream suite fixture runs on the
# testing metadata with Java values and states nothing about the oracle).
# Format: tools/oracle_claims/README.md.
#
# The data driven tests read tests/data/aytf_reference_cases.json, which
# tools/generate_aytf_cases.ps1 generates from the oracle - an oracle run of
# its own, so they need no case here. The cases below are the hand written
# expectations the unit records as read off the oracle.
@{
  Source = 'tests/LibPhoneNumber.AsYouTypeFormatter.Tests.pas'
  Cases = @(
    # --- non ASCII digits: the raw characters below three accrued digits -------
    @{ Where = 'NonAsciiDigits_AreNormalisedLikeUpstream (ASCII 65, full width 0)'; Kind = 'AsYouType'; Region = 'US'
       Input = '65<U+FF10>'; Expected = '6 | 65 | 650' }
    @{ Where = 'NonAsciiDigits_AreNormalisedLikeUpstream (full width)'; Kind = 'AsYouType'; Region = 'US'
       Input = '<U+FF16><U+FF15><U+FF10><U+FF12>'; Expected = '<U+FF16> | <U+FF16><U+FF15> | 650 | 650-2' }
    @{ Where = 'NonAsciiDigits_AreNormalisedLikeUpstream (Arabic-Indic)'; Kind = 'AsYouType'; Region = 'US'
       Input = '<U+0666><U+0665><U+0660><U+0662>'; Expected = '<U+0666> | <U+0666><U+0665> | 650 | 650-2' }

    # --- the parse refusal that makes the hand built record necessary ----------
    @{ Where = 'KeepingAlphaChars_DoesNotStripAnExtensionFromAnUnviablePrefix'; Kind = 'PhoneNumberUtil'; Method = 'ParseAndKeepRawInput'
       Args = @('1AEXT234', 'US'); Expected = 'error=NOT_A_NUMBER' }
    @{ Where = 'KeepingAlphaChars_DoesNotStripAnExtensionFromAnUnviablePrefix'; Kind = 'PhoneNumberUtil'; Method = 'FormatOutOfCountryKeepingAlphaChars'
       Args = @(@{ CountryCode = 1; Nsn = '8003569377'; RawInput = '1AEXT234' }, 'GB'); Expected = '00 1 1AEXT234' }
  )
}
