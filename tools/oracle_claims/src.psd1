# Oracle (and .NET) claims of the comments in src/.
# Format: tools/oracle_claims/README.md.
@{
  Source = 'src/'
  Cases = @(
    # LibPhoneNumber.MetadataCore.pas, MaybeStripExtension / extension scanner.
    @{ Where = 'MetadataCore.pas, full width extension digits'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('+1 650 253 0000 ext. <U+FF11><U+FF12>', 'ZZ'); Expected = 'cc=1 nsn=6502530000 ext=<U+FF11><U+FF12>' }

    # LibPhoneNumber.PhoneNumberUtil.pas, GetNationalSignificantNumber.
    @{ Where = 'PhoneNumberUtil.pas GetNationalSignificantNumber (ten zero cap)'; Kind = 'PhoneNumberUtil'; Method = 'Parse'
       Args = @('+100000000000650', 'ZZ'); Expected = 'cc=1 nsn=0000000000650 ext=' }

    # LibPhoneNumber.MetadataCore.pas UnicodeDigitZeros, also
    # tests/LibPhoneNumber.MetadataCore.Tests.pas UnicodeDecimalDigits_CoverTheBmpNdRuns:
    # of all 65536 BMP code units (surrogates included, each as a one character
    # string) the oracle normalises 370 to a digit, in 37 runs of ten code points
    # with the values 0..9; the answer lists the DIGIT ZERO of each run, which is
    # the port's table. docs/changelog/CHANGELOG-9.0.42.0.md quotes the 9.0.41
    # answer of the same sweep (-PackageVersion 9.0.41).
    @{ Where = 'MetadataCore.pas UnicodeDigitZeros'; Since = '9.0.42'; Kind = 'BmpDigits'
       Name = 'NormalizeDigitsOnly over the BMP: digit count / zeros of the runs of 0..9'
       Expected = '370 / 0030 0660 06F0 07C0 0966 09E6 0A66 0AE6 0B66 0BE6 0C66 0CE6 0D66 0DE6 0E50 0ED0 0F20 1040 1090 17E0 1810 1946 19D0 1A80 1A90 1B50 1BB0 1C40 1C50 A620 A8D0 A900 A9D0 A9F0 AA50 ABF0 FF10' }

    # LibPhoneNumber.PhoneNumberMatcher.pas, the pattern table: .NET's \d
    # matches U+0661 and its \s U+00A0 unless RegexOptions.ECMAScript is set.
    # System.Text.RegularExpressions, no oracle call.
    @{ Where = 'PhoneNumberMatcher.pas pattern table (.NET)'; Kind = 'Regex'; Text = '<U+0661>'; Pattern = '^\d$'
       JavaNote = '.NET regex semantics only'; Oracle = 'True' }
    @{ Where = 'PhoneNumberMatcher.pas pattern table (.NET)'; Kind = 'Regex'; Text = '<U+0661>'; Pattern = '^\d$'; Options = 'ECMAScript'
       JavaNote = '.NET regex semantics only'; Oracle = 'False' }
    @{ Where = 'PhoneNumberMatcher.pas pattern table (.NET)'; Kind = 'Regex'; Text = '<U+00A0>'; Pattern = '^\s$'
       JavaNote = '.NET regex semantics only'; Oracle = 'True' }
    @{ Where = 'PhoneNumberMatcher.pas pattern table (.NET)'; Kind = 'Regex'; Text = '<U+00A0>'; Pattern = '^\s$'; Options = 'ECMAScript'
       JavaNote = '.NET regex semantics only'; Oracle = 'False' }
  )
}
