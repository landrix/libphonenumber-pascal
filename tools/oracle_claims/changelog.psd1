# Oracle claims of the release notes, docs/changelog/CHANGELOG-*.md.
# Format: tools/oracle_claims/README.md.
@{
  Source = 'docs/changelog/'
  Cases = @(
    @{ Where = 'CHANGELOG-9.0.44.0.md, line feed behind the number'; Since = '9.0.44'; Kind = 'PhoneNumberUtil'
       Method = 'IsViablePhoneNumber'; Args = @('650 253 0000<U+000A>'); Expected = 'False' }
    @{ Where = 'CHANGELOG-9.0.44.0.md, country code retry after two plus signs'; Since = '9.0.44'; Kind = 'PhoneNumberUtil'
       Method = 'Parse'; Args = @('++00 49 30 1234567', 'DE'); Expected = 'cc=49 nsn=301234567 ext=' }
    @{ Where = 'CHANGELOG-9.0.42.0.md, U+00B2 SUPERSCRIPT TWO'; Since = '9.0.42'; Kind = 'PhoneNumberUtil'
       Method = 'NormalizeDigitsOnly'; Args = @('<U+00B2>'); Expected = '' }
  )
}
