# Oracle claims of tools/differential/PhoneNumbersDifferential.dpr.
# Format: tools/oracle_claims/README.md.
@{
  Source = 'tools/differential/PhoneNumbersDifferential.dpr'
  Cases = @(
    @{ Where = 'NumberTypeNames'; Kind = 'EnumNames'; Name = 'PhoneNumberType names in numeric value order'
       Expected = 'FIXED_LINE,MOBILE,FIXED_LINE_OR_MOBILE,TOLL_FREE,PREMIUM_RATE,SHARED_COST,VOIP,PERSONAL_NUMBER,PAGER,UAN,VOICEMAIL,UNKNOWN' }
  )
}
