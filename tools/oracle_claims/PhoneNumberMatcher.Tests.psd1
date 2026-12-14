# Oracle claims of tests/LibPhoneNumber.PhoneNumberMatcher.Tests.pas: every
# oracle value of the unit, plus the pinned Java-versus-oracle divergences.
# Not oracle values, so not cases: the iterator protocol (HasNext asked twice,
# the exception from Next after the last match) and the Java constructor's
# rejection of a negative maxTries - the cases of those tests cover only the
# matches the iteration yields and the oracle's own answer.
# Format: tools/oracle_claims/README.md.
#
# Expected is the value the test expects (start|rawString|E164 per match,
# joined with " ; "); Oracle is given only where the oracle answers
# differently - the pinned divergences of the block "PINNED JAVA VERSUS
# ORACLE DIVERGENCES", whose expectation is derived from the Java source.
@{
  Source = 'tests/LibPhoneNumber.PhoneNumberMatcher.Tests.pas'
  Cases = @(
    # --- basic finding ---------------------------------------------------------
    @{ Where = 'PlainSentence_EN_FindsBothNumbers'; Kind = 'Find'; Region = 'US'
       Text = 'Call me at 510-748-8230 if it''s before 9:30, or on 703-4800500 after 10am.'
       Expected = '11|510-748-8230|+15107488230 ; 51|703-4800500|+17034800500' }
    @{ Where = 'PlainSentence_DE_FindsBothNumbers'; Kind = 'Find'; Region = 'DE'
       Text = 'Bitte rufen Sie 030 12345678 oder +49 30 901820 an.'
       Expected = '16|030 12345678|+493012345678 ; 34|+49 30 901820|+4930901820' }
    @{ Where = 'TwoNumbersInOneText_KeepOrderAndOffsets'; Kind = 'Find'; Region = 'US'
       Text = 'My number is 650-253-0000 and my fax is 650-253-0001.'
       Expected = '13|650-253-0000|+16502530000 ; 40|650-253-0001|+16502530001' }
    @{ Where = 'TwoNumbersInOneText_KeepOrderAndOffsets'; Kind = 'Find'; Region = 'DE'
       Text = 'Rufen Sie mich unter 089 12345678 an oder schreiben Sie.'; Expected = '21|089 12345678|+498912345678' }
    @{ Where = 'NumberSurroundedByPunctuation_IsFound'; Kind = 'Find'; Region = 'US'; Text = 'My number-415-666-7777'; Expected = '10|415-666-7777|+14156667777' }
    @{ Where = 'NumberSurroundedByPunctuation_IsFound'; Kind = 'Find'; Region = 'US'; Text = '415-666-7777.Nice day.'; Expected = '0|415-666-7777|+14156667777' }
    @{ Where = 'NumberSurroundedByPunctuation_IsFound'; Kind = 'Find'; Region = 'US'; Text = 'Tel:415-666-7777.'; Expected = '4|415-666-7777|+14156667777' }
    @{ Where = 'NumberSurroundedByPunctuation_IsFound'; Kind = 'Find'; Region = 'US'; Text = 'Tel: 415-666-7777 on Saturdays.'; Expected = '5|415-666-7777|+14156667777' }
    @{ Where = 'EmptyText_HasNoMatches'; Kind = 'Find'; Region = 'US'; Text = ''; Expected = '' }
    @{ Where = 'EmptyText_HasNoMatches'; Kind = 'Find'; Region = 'US'; Text = ''; Leniency = 'POSSIBLE'; Expected = '' }
    @{ Where = 'TextWithoutAnyNumber_HasNoMatches'; Kind = 'Find'; Region = 'US'; Text = 'no numbers here at all'; Expected = '' }
    @{ Where = 'TextWithoutAnyNumber_HasNoMatches'; Kind = 'Find'; Region = 'US'; Text = 'no numbers here at all'; Leniency = 'POSSIBLE'; Expected = '' }
    @{ Where = 'UnknownRegion_OnlyFindsNumbersWithTheirOwnCallingCode'; Kind = 'Find'; Region = 'ZZ'; Text = '+1 650 253 0000'; Expected = '0|+1 650 253 0000|+16502530000' }
    @{ Where = 'UnknownRegion_OnlyFindsNumbersWithTheirOwnCallingCode'; Kind = 'Find'; Region = 'ZZ'; Text = '650 253 0000'; Expected = '' }
    @{ Where = 'UnknownRegion_OnlyFindsNumbersWithTheirOwnCallingCode'; Kind = 'Find'; Region = ''; Text = '+1 650 253 0000'; Expected = '0|+1 650 253 0000|+16502530000' }

    # --- MATCHING_BRACKETS -----------------------------------------------------
    @{ Where = 'MatchingBrackets_AcceptsBalancedAndDroppedBrackets'; Kind = 'Find'; Region = 'US'; Text = '(650) 253-0000'; Expected = '0|(650) 253-0000|+16502530000' }
    @{ Where = 'MatchingBrackets_AcceptsBalancedAndDroppedBrackets'; Kind = 'Find'; Region = 'US'; Text = '(650 253-0000'; Expected = '0|(650 253-0000|+16502530000' }
    @{ Where = 'MatchingBrackets_AcceptsBalancedAndDroppedBrackets'; Kind = 'Find'; Region = 'US'; Text = '650) 253-0000'; Expected = '0|650) 253-0000|+16502530000' }
    @{ Where = 'MatchingBrackets_AcceptsBalancedAndDroppedBrackets'; Kind = 'Find'; Region = 'DE'; Text = 'Hotline: +49 (0)30 901820'; Expected = '9|+49 (0)30 901820|+4930901820' }
    @{ Where = 'MatchingBrackets_RejectsUnbalancedBrackets'; Kind = 'Find'; Region = 'US'; Text = '(650) 253) 0000'; Expected = '' }
    @{ Where = 'MatchingBrackets_RejectsUnbalancedBrackets'; Kind = 'Find'; Region = 'US'; Text = '(650) 2)53-0000'; Expected = '' }
    @{ Where = 'MatchingBrackets_RejectsUpstreamNonMatchingBracketCases'; Kind = 'Find'; Region = 'US'; Text = '80.585 [79.964, 81.191]'; Expected = '' }
    @{ Where = 'MatchingBrackets_RejectsUpstreamNonMatchingBracketCases'; Kind = 'Find'; Region = 'US'; Text = '80.585 [79.964]'; Expected = '' }
    @{ Where = 'MatchingBrackets_RejectsUpstreamNonMatchingBracketCases'; Kind = 'Find'; Region = 'US'; Text = '80.585 ((79.964)'; Expected = '' }
    @{ Where = 'MatchingBrackets_RejectsUpstreamNonMatchingBracketCases'; Kind = 'Find'; Region = 'US'; Text = '(80).(585) (79).(9)64'; Expected = '' }

    # --- dates, time stamps, publication pages -------------------------------
    @{ Where = 'SlashSeparatedDates_AreNotNumbers'; Kind = 'Find'; Region = 'US'; Text = 'The date 03/10/2011 is not a number.'; Expected = '' }
    @{ Where = 'SlashSeparatedDates_AreNotNumbers'; Kind = 'Find'; Region = 'CA'; Text = '3/10/1984'; Leniency = 'POSSIBLE'; Expected = '' }
    @{ Where = 'SlashSeparatedDates_AreNotNumbers'; Kind = 'Find'; Region = 'DE'; Text = '10/12/82'; Leniency = 'POSSIBLE'; Expected = '' }
    @{ Where = 'TimeStamps_AreNotNumbers'; Kind = 'Find'; Region = 'US'; Text = '2012-01-02 08:00'; Expected = '' }
    @{ Where = 'TimeStamps_AreNotNumbers'; Kind = 'Find'; Region = 'US'; Text = '2012-01-02 08:00:23'; Expected = '' }
    @{ Where = 'TimeStamps_AreNotNumbers'; Kind = 'Find'; Region = 'US'; Text = '2012-01-02 08:00'; Leniency = 'POSSIBLE'; Expected = '' }
    @{ Where = 'TimeStampWithoutTheMinuteSuffix_IsStillANumber'; Kind = 'Find'; Region = 'US'; Text = '2012-01-02 08'; Expected = '0|2012-01-02 08|+12012010208' }
    @{ Where = 'PublicationPages_AreNotNumbers'; Kind = 'Find'; Region = 'US'; Text = 'Chen Li. VLDB J. 12(3): 211-227 (2003).'; Expected = '' }

    # --- Latin letter and currency context -------------------------------------
    @{ Where = 'LatinLetterContext_IsRejectedFromValidOn'; Kind = 'Find'; Region = 'US'; Text = 'abc8005001234'; Expected = '' }
    @{ Where = 'LatinLetterContext_IsRejectedFromValidOn'; Kind = 'Find'; Region = 'US'; Text = '8005001234def'; Expected = '' }
    @{ Where = 'LatinLetterContext_IsRejectedFromValidOn'; Kind = 'Find'; Region = 'US'; Text = 'abc415-666-7777def'; Expected = '' }
    @{ Where = 'LatinLetterContext_IsAcceptedWithPossible'; Kind = 'Find'; Region = 'US'; Text = 'abc8005001234'; Leniency = 'POSSIBLE'; Expected = '3|8005001234|+18005001234' }
    @{ Where = 'LatinLetterContext_IsAcceptedWithPossible'; Kind = 'Find'; Region = 'US'; Text = 'abc415-666-7777def'; Leniency = 'POSSIBLE'; Expected = '3|415-666-7777|+14156667777' }
    @{ Where = 'LeadClassStart_SkipsThePreviousCharacterCheck'; Kind = 'Find'; Region = 'US'; Text = 'x (650) 253-0000'; Expected = '2|(650) 253-0000|+16502530000' }
    @{ Where = 'CurrencyAndPercentContext_IsRejected'; Kind = 'Find'; Region = 'US'; Text = 'The number is 650 253 0000$'; Expected = '' }
    @{ Where = 'CurrencyAndPercentContext_IsRejected'; Kind = 'Find'; Region = 'US'; Text = 'The number is 650 253 0000%'; Expected = '' }
    # IsInvalidPunctuationSymbol is private in the oracle; the script reaches it
    # through reflection.
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsLatinLetter'; Args = @('c'); Expected = 'True' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsLatinLetter'; Args = @('C'); Expected = 'True' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsLatinLetter'; Args = @('<U+00C9>'); Expected = 'True' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsLatinLetter'; Args = @('<U+0301>'); Expected = 'True' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsLatinLetter'; Args = @(':'); Expected = 'False' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsLatinLetter'; Args = @('5'); Expected = 'False' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsLatinLetter'; Args = @('-'); Expected = 'False' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsLatinLetter'; Args = @('.'); Expected = 'False' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsLatinLetter'; Args = @(' '); Expected = 'False' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsLatinLetter'; Args = @('<U+6211>'); Expected = 'False' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsLatinLetter'; Args = @('<U+306E>'); Expected = 'False' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsInvalidPunctuationSymbol'; Args = @('%'); Expected = 'True' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsInvalidPunctuationSymbol'; Args = @('$'); Expected = 'True' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsInvalidPunctuationSymbol'; Args = @('<U+20AC>'); Expected = 'True' }
    @{ Where = 'IsLatinLetter_MatchesUpstream'; Kind = 'PhoneNumberMatcher'; Method = 'IsInvalidPunctuationSymbol'; Args = @('-'); Expected = 'False' }
    @{ Where = 'SupplementaryCharacterContext_UsesUtf16Offsets'; Kind = 'Find'; Region = 'US'; Text = '<U+1D400>650-253-0000'; Expected = '2|650-253-0000|+16502530000' }
    @{ Where = 'SupplementaryCharacterContext_UsesUtf16Offsets'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000<U+1D400>'; Expected = '0|650-253-0000|+16502530000' }
    @{ Where = 'SupplementaryCharacterContext_UsesUtf16Offsets'; Kind = 'Find'; Region = 'US'; Text = 'x<U+1D400>650-253-0000'; Expected = '3|650-253-0000|+16502530000' }
    @{ Where = 'SupplementaryCharacterContext_UsesUtf16Offsets'; Kind = 'Find'; Region = 'US'; Text = 'x650-253-0000'; Expected = '' }

    # --- leniency --------------------------------------------------------------
    @{ Where = 'Leniency_PossibleButNotValid'; Kind = 'Find'; Region = 'US'; Text = 'Call 1234567890 now'; Leniency = 'POSSIBLE'; Expected = '5|1234567890|+11234567890' }
    @{ Where = 'Leniency_PossibleButNotValid'; Kind = 'Find'; Region = 'US'; Text = 'Call 1234567890 now'; Leniency = 'VALID'; Expected = '' }
    @{ Where = 'Leniency_PossibleButNotValid'; Kind = 'Find'; Region = 'US'; Text = 'Call 1234567890 now'; Leniency = 'STRICT_GROUPING'; Expected = '' }
    @{ Where = 'Leniency_PossibleButNotValid'; Kind = 'Find'; Region = 'US'; Text = 'Call 1234567890 now'; Leniency = 'EXACT_GROUPING'; Expected = '' }
    @{ Where = 'Leniency_ValidButNotStrictGrouping'; Kind = 'Find'; Region = 'US'; Text = 'Call 650253 0000 now'; Leniency = 'POSSIBLE'; Expected = '5|650253 0000|+16502530000' }
    @{ Where = 'Leniency_ValidButNotStrictGrouping'; Kind = 'Find'; Region = 'US'; Text = 'Call 650253 0000 now'; Leniency = 'VALID'; Expected = '5|650253 0000|+16502530000' }
    @{ Where = 'Leniency_ValidButNotStrictGrouping'; Kind = 'Find'; Region = 'US'; Text = 'Call 650253 0000 now'; Leniency = 'STRICT_GROUPING'; Expected = '' }
    @{ Where = 'Leniency_ValidButNotStrictGrouping'; Kind = 'Find'; Region = 'US'; Text = 'Call 650253 0000 now'; Leniency = 'EXACT_GROUPING'; Expected = '' }
    @{ Where = 'Leniency_StrictButNotExactGrouping'; Kind = 'Find'; Region = 'US'; Text = 'Call 650 2530000 now'; Leniency = 'VALID'; Expected = '5|650 2530000|+16502530000' }
    @{ Where = 'Leniency_StrictButNotExactGrouping'; Kind = 'Find'; Region = 'US'; Text = 'Call 650 2530000 now'; Leniency = 'STRICT_GROUPING'; Expected = '5|650 2530000|+16502530000' }
    @{ Where = 'Leniency_StrictButNotExactGrouping'; Kind = 'Find'; Region = 'US'; Text = 'Call 650 2530000 now'; Leniency = 'EXACT_GROUPING'; Expected = '' }
    @{ Where = 'Leniency_AcceptedByEveryLevel'; Kind = 'Find'; Region = 'US'; Text = 'Call 650 253 0000 now'; Leniency = 'POSSIBLE'; Expected = '5|650 253 0000|+16502530000' }
    @{ Where = 'Leniency_AcceptedByEveryLevel'; Kind = 'Find'; Region = 'US'; Text = 'Call 650 253 0000 now'; Leniency = 'VALID'; Expected = '5|650 253 0000|+16502530000' }
    @{ Where = 'Leniency_AcceptedByEveryLevel'; Kind = 'Find'; Region = 'US'; Text = 'Call 650 253 0000 now'; Leniency = 'STRICT_GROUPING'; Expected = '5|650 253 0000|+16502530000' }
    @{ Where = 'Leniency_AcceptedByEveryLevel'; Kind = 'Find'; Region = 'US'; Text = 'Call 650 253 0000 now'; Leniency = 'EXACT_GROUPING'; Expected = '5|650 253 0000|+16502530000' }
    @{ Where = 'Leniency_AcceptedByEveryLevel'; Kind = 'Find'; Region = 'US'; Text = 'Call 6502530000 now'; Leniency = 'STRICT_GROUPING'; Expected = '5|6502530000|+16502530000' }
    @{ Where = 'Leniency_AcceptedByEveryLevel'; Kind = 'Find'; Region = 'US'; Text = 'Call 6502530000 now'; Leniency = 'EXACT_GROUPING'; Expected = '5|6502530000|+16502530000' }
    @{ Where = 'Leniency_GroupingRejectsScatteredDigits'; Kind = 'Find'; Region = 'US'; Text = 'Call 65 02 53 00 00 now'; Leniency = 'VALID'; Expected = '5|65 02 53 00 00|+16502530000' }
    @{ Where = 'Leniency_GroupingRejectsScatteredDigits'; Kind = 'Find'; Region = 'US'; Text = 'Call 65 02 53 00 00 now'; Leniency = 'STRICT_GROUPING'; Expected = '' }
    @{ Where = 'Leniency_GroupingRejectsScatteredDigits'; Kind = 'Find'; Region = 'US'; Text = 'Call 65 02 53 00 00 now'; Leniency = 'EXACT_GROUPING'; Expected = '' }
    @{ Where = 'Leniency_ValidRejectsAnInvalidCarrierCodeX'; Kind = 'Find'; Region = 'US'; Text = '6502530000x12'; Leniency = 'VALID'; Expected = '0|6502530000x12|+16502530000' }
    @{ Where = 'Leniency_ValidRejectsAnInvalidCarrierCodeX (extension)'; Kind = 'Find'; Region = 'US'; Text = '6502530000x12'; Extension = $true; Expected = '0|6502530000x12|+16502530000|12' }
    @{ Where = 'Leniency_ValidRejectsAnInvalidCarrierCodeX'; Kind = 'Find'; Region = 'US'; Text = '6502530000xx12'; Leniency = 'POSSIBLE'; Expected = '0|6502530000xx12|+16502530000' }
    @{ Where = 'Leniency_ValidRejectsAnInvalidCarrierCodeX'; Kind = 'Find'; Region = 'US'; Text = '6502530000xx12'; Leniency = 'VALID'; Expected = '' }
    @{ Where = 'Leniency_ValidRejectsAnInvalidCarrierCodeX'; Kind = 'Find'; Region = 'US'; Text = '6502530000xx12'; Leniency = 'STRICT_GROUPING'; Expected = '' }
    @{ Where = 'Leniency_ValidRejectsAnInvalidCarrierCodeX'; Kind = 'Find'; Region = 'US'; Text = '6502530000xx12'; Leniency = 'EXACT_GROUPING'; Expected = '' }
    @{ Where = 'Leniency_ValidRejectsAnInvalidCarrierCodeX'; Kind = 'Find'; Region = 'BR'; Text = '(0xx11) 2345-6789'; Leniency = 'VALID'; Expected = '0|(0xx11) 2345-6789|+551123456789' }
    @{ Where = 'Leniency_ValidRejectsAnInvalidCarrierCodeX'; Kind = 'Find'; Region = 'BR'; Text = '(0xx11) 2345-6789'; Leniency = 'EXACT_GROUPING'; Expected = '0|(0xx11) 2345-6789|+551123456789' }
    @{ Where = 'Leniency_SlashRightAfterTheCountryCodeIsAllowed'; Kind = 'Find'; Region = 'GB'; Text = '0121/234 5678'; Leniency = 'VALID'; Expected = '0|0121/234 5678|+441212345678' }
    @{ Where = 'Leniency_SlashRightAfterTheCountryCodeIsAllowed'; Kind = 'Find'; Region = 'GB'; Text = '0121/234 5678'; Leniency = 'STRICT_GROUPING'; Expected = '0|0121/234 5678|+441212345678' }
    @{ Where = 'Leniency_SlashRightAfterTheCountryCodeIsAllowed'; Kind = 'Find'; Region = 'GB'; Text = '+44/121/234 5678'; Leniency = 'POSSIBLE'; Expected = '0|+44/121/234 5678|+441212345678' }
    @{ Where = 'Leniency_SlashRightAfterTheCountryCodeIsAllowed'; Kind = 'Find'; Region = 'GB'; Text = '+44/121/234 5678'; Leniency = 'VALID'; Expected = '0|+44/121/234 5678|+441212345678' }
    @{ Where = 'Leniency_SlashRightAfterTheCountryCodeIsAllowed'; Kind = 'Find'; Region = 'GB'; Text = '+44/121/234 5678'; Leniency = 'STRICT_GROUPING'; Expected = '0|+44/121/234 5678|+441212345678' }
    @{ Where = 'Leniency_SlashRightAfterTheCountryCodeIsAllowed'; Kind = 'Find'; Region = 'GB'; Text = '+44/121/234 5678'; Leniency = 'EXACT_GROUPING'; Expected = '0|+44/121/234 5678|+441212345678' }
    @{ Where = 'Leniency_SlashRightAfterTheCountryCodeIsAllowed'; Kind = 'Find'; Region = 'GB'; Text = '+44/121/234/5678'; Leniency = 'VALID'; Expected = '0|+44/121/234/5678|+441212345678' }
    @{ Where = 'Leniency_SlashRightAfterTheCountryCodeIsAllowed'; Kind = 'Find'; Region = 'GB'; Text = '+44/121/234/5678'; Leniency = 'STRICT_GROUPING'; Expected = '' }
    @{ Where = 'Leniency_SlashRightAfterTheCountryCodeIsAllowed'; Kind = 'Find'; Region = 'GB'; Text = '+44/121/234/5678'; Leniency = 'EXACT_GROUPING'; Expected = '' }
    @{ Where = 'Leniency_NationalPrefixIsRequiredWhenTheFormatSaysSo'; Kind = 'Find'; Region = 'DE'; Text = '30 123456'; Leniency = 'POSSIBLE'; Expected = '0|30 123456|+4930123456' }
    @{ Where = 'Leniency_NationalPrefixIsRequiredWhenTheFormatSaysSo'; Kind = 'Find'; Region = 'DE'; Text = '30 123456'; Leniency = 'VALID'; Expected = '' }
    @{ Where = 'Leniency_NationalPrefixIsRequiredWhenTheFormatSaysSo'; Kind = 'Find'; Region = 'DE'; Text = '89 12345678'; Leniency = 'POSSIBLE'; Expected = '0|89 12345678|+498912345678' }
    @{ Where = 'Leniency_NationalPrefixIsRequiredWhenTheFormatSaysSo'; Kind = 'Find'; Region = 'DE'; Text = '89 12345678'; Leniency = 'VALID'; Expected = '' }
    @{ Where = 'Leniency_NationalPrefixIsRequiredWhenTheFormatSaysSo'; Kind = 'Find'; Region = 'DE'; Text = '030 123456'; Expected = '0|030 123456|+4930123456' }
    @{ Where = 'Leniency_NationalPrefixIsRequiredWhenTheFormatSaysSo'; Kind = 'Find'; Region = 'DE'; Text = '089 12345678'; Expected = '0|089 12345678|+498912345678' }
    @{ Where = 'Leniency_NationalPrefixIsRequiredWhenTheFormatSaysSo'; Kind = 'Find'; Region = 'GB'; Text = '121/234/5678'; Leniency = 'POSSIBLE'; Expected = '0|121/234/5678|+441212345678' }
    @{ Where = 'Leniency_NationalPrefixIsRequiredWhenTheFormatSaysSo'; Kind = 'Find'; Region = 'GB'; Text = '121/234/5678'; Leniency = 'VALID'; Expected = '' }
    @{ Where = 'Leniency_NationalPrefixIsRequiredWhenTheFormatSaysSo'; Kind = 'Find'; Region = 'DE'; Text = '+49 30 123456'; Expected = '0|+49 30 123456|+4930123456' }
    @{ Where = 'Leniency_ExactGroupingSkipsTheExtensionGroup'; Kind = 'Find'; Region = 'US'; Text = '650 253 0000 ext. 1234'; Leniency = 'STRICT_GROUPING'; Expected = '0|650 253 0000 ext. 1234|+16502530000' }
    @{ Where = 'Leniency_ExactGroupingSkipsTheExtensionGroup'; Kind = 'Find'; Region = 'US'; Text = '650 253 0000 ext. 1234'; Leniency = 'EXACT_GROUPING'; Expected = '0|650 253 0000 ext. 1234|+16502530000' }
    @{ Where = 'Leniency_ExactGroupingSkipsTheExtensionGroup'; Kind = 'Find'; Region = 'US'; Text = '6502530000 ext. 1234'; Leniency = 'EXACT_GROUPING'; Expected = '0|6502530000 ext. 1234|+16502530000' }
    @{ Where = 'Leniency_ExactGroupingSkipsTheExtensionGroup'; Kind = 'Find'; Region = 'US'; Text = '650 2530000 ext. 1234'; Leniency = 'STRICT_GROUPING'; Expected = '0|650 2530000 ext. 1234|+16502530000' }
    @{ Where = 'Leniency_ExactGroupingSkipsTheExtensionGroup'; Kind = 'Find'; Region = 'US'; Text = '650 2530000 ext. 1234'; Leniency = 'EXACT_GROUPING'; Expected = '' }
    @{ Where = 'Leniency_GroupingSkipsTheCountryCodeInTheCandidate'; Kind = 'Find'; Region = 'US'; Text = '+1 1 650 253 0000'; Leniency = 'VALID'; Expected = '0|+1 1 650 253 0000|+16502530000' }
    @{ Where = 'Leniency_GroupingSkipsTheCountryCodeInTheCandidate'; Kind = 'Find'; Region = 'US'; Text = '+1 1 650 253 0000'; Leniency = 'STRICT_GROUPING'; Expected = '0|+1 1 650 253 0000|+16502530000' }
    @{ Where = 'Leniency_GroupingSkipsTheCountryCodeInTheCandidate'; Kind = 'Find'; Region = 'US'; Text = '+1 1 650 253 0000'; Leniency = 'EXACT_GROUPING'; Expected = '0|+1 1 650 253 0000|+16502530000' }
    @{ Where = 'Leniency_GroupingSkipsTheCountryCodeInTheCandidate'; Kind = 'Find'; Region = 'DE'; Text = '+49 4921 12345'; Leniency = 'VALID'; Expected = '0|+49 4921 12345|+49492112345' }
    @{ Where = 'Leniency_GroupingSkipsTheCountryCodeInTheCandidate'; Kind = 'Find'; Region = 'DE'; Text = '+49 4921 12345'; Leniency = 'STRICT_GROUPING'; Expected = '0|+49 4921 12345|+49492112345' }
    @{ Where = 'Leniency_GroupingSkipsTheCountryCodeInTheCandidate'; Kind = 'Find'; Region = 'DE'; Text = '+49 4921 12345'; Leniency = 'EXACT_GROUPING'; Expected = '0|+49 4921 12345|+49492112345' }
    @{ Where = 'Leniency_GroupingSkipsTheCountryCodeInTheCandidate'; Kind = 'Find'; Region = 'DE'; Text = '+4949211 2345'; Leniency = 'VALID'; Expected = '0|+4949211 2345|+49492112345' }
    @{ Where = 'Leniency_GroupingSkipsTheCountryCodeInTheCandidate'; Kind = 'Find'; Region = 'DE'; Text = '+4949211 2345'; Leniency = 'STRICT_GROUPING'; Expected = '' }
    @{ Where = 'Leniency_GroupingSkipsTheCountryCodeInTheCandidate'; Kind = 'Find'; Region = 'DE'; Text = '+4949211 2345'; Leniency = 'EXACT_GROUPING'; Expected = '' }

    # --- extensions ------------------------------------------------------------
    @{ Where = 'Extensions_ArePartOfTheMatch'; Kind = 'Find'; Region = 'US'; Text = 'Call 650-253-4561 x 1234'; Expected = '5|650-253-4561 x 1234|+16502534561' }
    @{ Where = 'Extensions_ArePartOfTheMatch'; Kind = 'Find'; Region = 'US'; Text = 'Tel: 650-253-0000 ext. 1234'; Expected = '5|650-253-0000 ext. 1234|+16502530000' }
    @{ Where = 'Extensions_ArePartOfTheMatch'; Kind = 'Find'; Region = 'NZ'; Text = '03 331 6005 ext 3456'; Expected = '0|03 331 6005 ext 3456|+6433316005' }
    @{ Where = 'Extensions_ArePartOfTheMatch (extension)'; Kind = 'Find'; Region = 'US'; Text = 'Tel: 650-253-0000 ext. 1234'; Extension = $true; Expected = '5|650-253-0000 ext. 1234|+16502530000|1234' }
    @{ Where = 'ExtnPatternsForMatching_HasNoAutoDiallingAlternatives (parse)'; Kind = 'PhoneNumberUtil'; Method = 'ParseAndKeepRawInput'; Args = @('650-253-0000;1234', 'US'); Fields = @('ext'); Expected = 'ext=1234' }
    @{ Where = 'ExtnPatternsForMatching_HasNoAutoDiallingAlternatives'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000;1234'; Extension = $true; Expected = '0|650-253-0000|+16502530000|' }
    @{ Where = 'ExtnPatternsForMatching_HasNoAutoDiallingAlternatives (parse)'; Kind = 'PhoneNumberUtil'; Method = 'ParseAndKeepRawInput'; Args = @('650-253-0000,,1234', 'US'); Fields = @('ext'); Expected = 'ext=1234' }
    @{ Where = 'ExtnPatternsForMatching_HasNoAutoDiallingAlternatives'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000,,1234'; Extension = $true; Expected = '0|650-253-0000|+16502530000|' }
    @{ Where = 'ExtnPatternsForMatching_HasNoAutoDiallingAlternatives (parse)'; Kind = 'PhoneNumberUtil'; Method = 'ParseAndKeepRawInput'; Args = @('650-253-0000,1234', 'US'); Fields = @('ext'); Expected = 'ext=1234' }
    @{ Where = 'ExtnPatternsForMatching_HasNoAutoDiallingAlternatives'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000,1234'; Extension = $true; Expected = '0|650-253-0000|+16502530000|' }
    @{ Where = 'ExtnPatternsForMatching_HasNoAutoDiallingAlternatives'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000;ext=1234'; Extension = $true; Expected = '0|650-253-0000;ext=1234|+16502530000|1234' }
    @{ Where = 'ExtnPatternsForMatching_HasNoAutoDiallingAlternatives'; Kind = 'Find'; Region = 'US'; Text = '(800) 901-3355 ,x 7246433'; Extension = $true; Expected = '0|(800) 901-3355 ,x 7246433|+18009013355|7246433' }
    @{ Where = 'ExtnPatternsForMatching_HasNoAutoDiallingAlternatives'; Kind = 'Find'; Region = 'US'; Text = '(800) 901-3355 , ext 7246433'; Extension = $true; Expected = '0|(800) 901-3355 , ext 7246433|+18009013355|7246433' }

    # --- inner matches ---------------------------------------------------------
    @{ Where = 'InnerMatch_SpacedHyphenSplitsTheCandidate'; Kind = 'Find'; Region = 'US'; Text = '12345 - 650-253-0000 is my number.'; Expected = '8|650-253-0000|+16502530000' }
    @{ Where = 'InnerMatch_FullStopSplitsTheCandidate'; Kind = 'Find'; Region = 'US'; Text = '12345. 650-253-0000 is my number.'; Expected = '7|650-253-0000|+16502530000' }
    @{ Where = 'InnerMatch_SpaceSplitsTheCandidate'; Kind = 'Find'; Region = 'US'; Text = '3324451234 8002341234'; Expected = '0|3324451234|+13324451234 ; 11|8002341234|+18002341234' }
    @{ Where = 'InnerMatch_SpacedHyphenAlsoReleasesTheSecondNumber'; Kind = 'Find'; Region = 'US'; Text = 'Call 650-253-4561 -- 415-666-7777'; Expected = '5|650-253-4561|+16502534561 ; 21|415-666-7777|+14156667777' }
    @{ Where = 'InnerMatch_SeparatorRunInFrontOfTheGroupIsConsumed'; Kind = 'Find'; Region = 'US'; Text = '12345 - 650-253-0000'; Expected = '8|650-253-0000|+16502530000' }
    @{ Where = 'InnerMatch_SeparatorRunInFrontOfTheGroupIsConsumed'; Kind = 'Find'; Region = 'US'; Text = '12345 -  650-253-0000'; Expected = '9|650-253-0000|+16502530000' }
    @{ Where = 'InnerMatch_NoWhiteSpaceBetweenNumbersFindsNothing'; Kind = 'Find'; Region = 'US'; Text = 'Call 650-253-4561--415-666-7777'; Expected = '' }
    @{ Where = 'InnerMatch_NoWhiteSpaceBetweenNumbersFindsNothing'; Kind = 'Find'; Region = 'US'; Text = 'Call 650-253-4561--455-234-3451'; Expected = '' }

    # --- maxTries and the iterator ---------------------------------------------
    @{ Where = 'MaxTries_LimitsTheNumberOfCandidates'; Kind = 'Find'; Region = 'US'; MaxTries = 1
       Text = 'Call me at 510-748-8230 if it''s before 9:30, or on 703-4800500 after 10am.'; Expected = '11|510-748-8230|+15107488230' }
    @{ Where = 'MaxTries_LimitsTheNumberOfCandidates'; Kind = 'Find'; Region = 'US'; MaxTries = 2
       Text = 'Call me at 510-748-8230 if it''s before 9:30, or on 703-4800500 after 10am.'; Expected = '11|510-748-8230|+15107488230' }
    @{ Where = 'MaxTries_LimitsTheNumberOfCandidates'; Kind = 'Find'; Region = 'US'; MaxTries = 3
       Text = 'Call me at 510-748-8230 if it''s before 9:30, or on 703-4800500 after 10am.'
       Expected = '11|510-748-8230|+15107488230 ; 51|703-4800500|+17034800500' }
    @{ Where = 'MaxTries_ZeroFindsNothing'; Kind = 'Find'; Region = 'US'; MaxTries = 0; Text = 'Call me at 510-748-8230.'; Expected = '' }
    # The iterator tests: the cases are the matches the iteration yields. That
    # HasNext can be asked twice and that Next raises after the last match is
    # the Java Iterator contract, no oracle answer.
    @{ Where = 'Iterator_HasNextIsIdempotentAndNextAdvances'; Kind = 'Find'; Region = 'US'
       Text = 'My number is 650-253-0000 and my fax is 650-253-0001.'
       Expected = '13|650-253-0000|+16502530000 ; 40|650-253-0001|+16502530001' }
    @{ Where = 'Iterator_NextRaisesAtTheEnd'; Kind = 'Find'; Region = 'US'; Text = 'no numbers here'; Expected = '' }
    @{ Where = 'Constructor_RejectsNegativeMaxTries'; Kind = 'PhoneNumberUtil'; Method = 'FindNumbers'; Args = @('x', 'US', 'VALID', -1)
       JavaNote = 'Java throws IllegalArgumentException, the port raises EPhoneNumberMatcher'; Oracle = 'exception=ArgumentOutOfRangeException' }

    # --- mass smoke: ExampleNumbersInASentence_AreFoundInBothFormats ------------
    # The three columns of the test (international, national, E164) are the
    # FIXED_LINE example number of the region formatted; then both numbers of
    # the sentence "Call me at <INTERNATIONAL> or <NATIONAL>." are found.
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats US'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('US', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+1 201-555-0123 NATIONAL=(201) 555-0123 E164=+12015550123' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats US'; Kind = 'Find'; Region = 'US'; Text = 'Call me at +1 201-555-0123 or (201) 555-0123.'; Expected = '11|+1 201-555-0123|+12015550123 ; 30|(201) 555-0123|+12015550123' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats DE'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('DE', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+49 30 123456 NATIONAL=030 123456 E164=+4930123456' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats DE'; Kind = 'Find'; Region = 'DE'; Text = 'Call me at +49 30 123456 or 030 123456.'; Expected = '11|+49 30 123456|+4930123456 ; 28|030 123456|+4930123456' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats GB'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('GB', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+44 121 234 5678 NATIONAL=0121 234 5678 E164=+441212345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats GB'; Kind = 'Find'; Region = 'GB'; Text = 'Call me at +44 121 234 5678 or 0121 234 5678.'; Expected = '11|+44 121 234 5678|+441212345678 ; 31|0121 234 5678|+441212345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats FR'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('FR', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+33 1 23 45 67 89 NATIONAL=01 23 45 67 89 E164=+33123456789' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats FR'; Kind = 'Find'; Region = 'FR'; Text = 'Call me at +33 1 23 45 67 89 or 01 23 45 67 89.'; Expected = '11|+33 1 23 45 67 89|+33123456789 ; 32|01 23 45 67 89|+33123456789' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats IT'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('IT', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+39 02 1234 5678 NATIONAL=02 1234 5678 E164=+390212345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats IT'; Kind = 'Find'; Region = 'IT'; Text = 'Call me at +39 02 1234 5678 or 02 1234 5678.'; Expected = '11|+39 02 1234 5678|+390212345678 ; 31|02 1234 5678|+390212345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats ES'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('ES', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+34 810 12 34 56 NATIONAL=810 12 34 56 E164=+34810123456' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats ES'; Kind = 'Find'; Region = 'ES'; Text = 'Call me at +34 810 12 34 56 or 810 12 34 56.'; Expected = '11|+34 810 12 34 56|+34810123456 ; 31|810 12 34 56|+34810123456' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats NL'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('NL', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+31 10 123 4567 NATIONAL=010 123 4567 E164=+31101234567' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats NL'; Kind = 'Find'; Region = 'NL'; Text = 'Call me at +31 10 123 4567 or 010 123 4567.'; Expected = '11|+31 10 123 4567|+31101234567 ; 30|010 123 4567|+31101234567' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats CH'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('CH', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+41 21 234 56 78 NATIONAL=021 234 56 78 E164=+41212345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats CH'; Kind = 'Find'; Region = 'CH'; Text = 'Call me at +41 21 234 56 78 or 021 234 56 78.'; Expected = '11|+41 21 234 56 78|+41212345678 ; 31|021 234 56 78|+41212345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats AT'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('AT', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+43 1 234567890 NATIONAL=01 234567890 E164=+431234567890' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats AT'; Kind = 'Find'; Region = 'AT'; Text = 'Call me at +43 1 234567890 or 01 234567890.'; Expected = '11|+43 1 234567890|+431234567890 ; 30|01 234567890|+431234567890' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats SE'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('SE', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+46 8 12 34 56 NATIONAL=08-12 34 56 E164=+468123456' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats SE'; Kind = 'Find'; Region = 'SE'; Text = 'Call me at +46 8 12 34 56 or 08-12 34 56.'; Expected = '11|+46 8 12 34 56|+468123456 ; 29|08-12 34 56|+468123456' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats PL'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('PL', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+48 12 345 67 89 NATIONAL=12 345 67 89 E164=+48123456789' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats PL'; Kind = 'Find'; Region = 'PL'; Text = 'Call me at +48 12 345 67 89 or 12 345 67 89.'; Expected = '11|+48 12 345 67 89|+48123456789 ; 31|12 345 67 89|+48123456789' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats BR'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('BR', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+55 11 2345-6789 NATIONAL=(11) 2345-6789 E164=+551123456789' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats BR'; Kind = 'Find'; Region = 'BR'; Text = 'Call me at +55 11 2345-6789 or (11) 2345-6789.'; Expected = '11|+55 11 2345-6789|+551123456789 ; 31|(11) 2345-6789|+551123456789' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats AU'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('AU', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+61 2 1234 5678 NATIONAL=(02) 1234 5678 E164=+61212345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats AU'; Kind = 'Find'; Region = 'AU'; Text = 'Call me at +61 2 1234 5678 or (02) 1234 5678.'; Expected = '11|+61 2 1234 5678|+61212345678 ; 30|(02) 1234 5678|+61212345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats JP'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('JP', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+81 3-1234-5678 NATIONAL=03-1234-5678 E164=+81312345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats JP'; Kind = 'Find'; Region = 'JP'; Text = 'Call me at +81 3-1234-5678 or 03-1234-5678.'; Expected = '11|+81 3-1234-5678|+81312345678 ; 30|03-1234-5678|+81312345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats CA'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('CA', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+1 506-234-5678 NATIONAL=(506) 234-5678 E164=+15062345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats CA'; Kind = 'Find'; Region = 'CA'; Text = 'Call me at +1 506-234-5678 or (506) 234-5678.'; Expected = '11|+1 506-234-5678|+15062345678 ; 30|(506) 234-5678|+15062345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats MX'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('MX', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+52 200 123 4567 NATIONAL=200 123 4567 E164=+522001234567' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats MX'; Kind = 'Find'; Region = 'MX'; Text = 'Call me at +52 200 123 4567 or 200 123 4567.'; Expected = '11|+52 200 123 4567|+522001234567 ; 31|200 123 4567|+522001234567' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats IN'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('IN', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+91 74104 10123 NATIONAL=074104 10123 E164=+917410410123' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats IN'; Kind = 'Find'; Region = 'IN'; Text = 'Call me at +91 74104 10123 or 074104 10123.'; Expected = '11|+91 74104 10123|+917410410123 ; 30|074104 10123|+917410410123' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats ZA'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('ZA', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+27 10 123 4567 NATIONAL=010 123 4567 E164=+27101234567' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats ZA'; Kind = 'Find'; Region = 'ZA'; Text = 'Call me at +27 10 123 4567 or 010 123 4567.'; Expected = '11|+27 10 123 4567|+27101234567 ; 30|010 123 4567|+27101234567' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats NZ'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('NZ', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+64 3 234 5678 NATIONAL=03 234 5678 E164=+6432345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats NZ'; Kind = 'Find'; Region = 'NZ'; Text = 'Call me at +64 3 234 5678 or 03 234 5678.'; Expected = '11|+64 3 234 5678|+6432345678 ; 29|03 234 5678|+6432345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats BE'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('BE', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+32 12 34 56 78 NATIONAL=012 34 56 78 E164=+3212345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats BE'; Kind = 'Find'; Region = 'BE'; Text = 'Call me at +32 12 34 56 78 or 012 34 56 78.'; Expected = '11|+32 12 34 56 78|+3212345678 ; 30|012 34 56 78|+3212345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats DK'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('DK', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+45 32 12 34 56 NATIONAL=32 12 34 56 E164=+4532123456' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats DK'; Kind = 'Find'; Region = 'DK'; Text = 'Call me at +45 32 12 34 56 or 32 12 34 56.'; Expected = '11|+45 32 12 34 56|+4532123456 ; 30|32 12 34 56|+4532123456' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats NO'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('NO', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+47 21 23 45 67 NATIONAL=21 23 45 67 E164=+4721234567' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats NO'; Kind = 'Find'; Region = 'NO'; Text = 'Call me at +47 21 23 45 67 or 21 23 45 67.'; Expected = '11|+47 21 23 45 67|+4721234567 ; 30|21 23 45 67|+4721234567' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats FI'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('FI', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+358 13 1234567 NATIONAL=013 1234567 E164=+358131234567' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats FI'; Kind = 'Find'; Region = 'FI'; Text = 'Call me at +358 13 1234567 or 013 1234567.'; Expected = '11|+358 13 1234567|+358131234567 ; 30|013 1234567|+358131234567' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats PT'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('PT', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+351 21 234 5678 NATIONAL=21 234 5678 E164=+351212345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats PT'; Kind = 'Find'; Region = 'PT'; Text = 'Call me at +351 21 234 5678 or 21 234 5678.'; Expected = '11|+351 21 234 5678|+351212345678 ; 31|21 234 5678|+351212345678' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats IE'; Kind = 'PhoneNumberUtil'; Method = 'GetExampleNumberForType'; Args = @('IE', 'FIXED_LINE'); Fields = @('INTERNATIONAL', 'NATIONAL', 'E164'); Expected = 'INTERNATIONAL=+353 22 12345 NATIONAL=(022) 12345 E164=+3532212345' }
    @{ Where = 'ExampleNumbersInASentence_AreFoundInBothFormats IE'; Kind = 'Find'; Region = 'IE'; Text = 'Call me at +353 22 12345 or (022) 12345.'; Expected = '11|+353 22 12345|+3532212345 ; 28|(022) 12345|+3532212345' }

    # --- inner matches, formerly pinned divergences (agree since 9.0.43) --------
    @{ Where = 'InnerMatch_FindIsRepeatedOnTheSameCandidate'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '12345 99999 650-253-0000'; Expected = '12|650-253-0000|+16502530000' }
    @{ Where = 'InnerMatch_MaxTriesIsSpentInsideTheInnerExtraction'; Kind = 'Find'; Region = 'US'; Text = '12345 99999 650-253-0000'; MaxTries = 1; Expected = '' }
    @{ Where = 'InnerMatch_MaxTriesIsSpentInsideTheInnerExtraction'; Kind = 'Find'; Region = 'US'; Text = '12345 99999 650-253-0000'; MaxTries = 2; Expected = '' }
    @{ Where = 'InnerMatch_MaxTriesIsSpentInsideTheInnerExtraction'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '12345 99999 650-253-0000'; MaxTries = 3; Expected = '12|650-253-0000|+16502530000' }
    @{ Where = 'InnerMatch_SlashReleasesTheNumbersOnBothSides'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '651-234-2345/332-445-1234'; Expected = '0|651-234-2345|+16512342345 ; 13|332-445-1234|+13324451234' }
    @{ Where = 'InnerMatch_BracketGroupsAreFoundOneByOne'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '(650) 223 3345 (754) 223 3321'; Expected = '0|(650) 223 3345|+16502233345 ; 15|(754) 223 3321|+17542233321' }
    @{ Where = 'InnerMatch_DoubledOpeningBracketFallsBackToTheBracketGroup'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '((650) 253-0000'; Leniency = 'VALID'; Expected = '1|(650) 253-0000|+16502530000' }
    @{ Where = 'InnerMatch_DoubledOpeningBracketFallsBackToTheBracketGroup'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '((650) 253-0000'; Leniency = 'POSSIBLE'; Expected = '1|(650) 253-0000|+16502530000' }
    @{ Where = 'InnerMatch_WideHyphensSplitTheCandidate'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000<U+2012>415-666-7777'; Leniency = 'VALID'; Expected = '0|650-253-0000|+16502530000 ; 13|415-666-7777|+14156667777' }
    @{ Where = 'InnerMatch_WideHyphensSplitTheCandidate'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000<U+2013>415-666-7777'; Leniency = 'VALID'; Expected = '0|650-253-0000|+16502530000 ; 13|415-666-7777|+14156667777' }
    @{ Where = 'InnerMatch_WideHyphensSplitTheCandidate'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000<U+2015>415-666-7777'; Leniency = 'VALID'; Expected = '0|650-253-0000|+16502530000 ; 13|415-666-7777|+14156667777' }
    @{ Where = 'InnerMatch_WideHyphensSplitTheCandidate'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000<U+FF0D>415-666-7777'; Leniency = 'VALID'; Expected = '0|650-253-0000|+16502530000 ; 13|415-666-7777|+14156667777' }
    @{ Where = 'InnerMatch_WideHyphensSplitTheCandidate'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000<U+2012>415-666-7777'; Leniency = 'POSSIBLE'; Expected = '0|650-253-0000|+16502530000 ; 13|415-666-7777|+14156667777' }
    @{ Where = 'InnerMatch_WideHyphensSplitTheCandidate'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000<U+2013>415-666-7777'; Leniency = 'POSSIBLE'; Expected = '0|650-253-0000|+16502530000 ; 13|415-666-7777|+14156667777' }
    @{ Where = 'InnerMatch_WideHyphensSplitTheCandidate'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000<U+2015>415-666-7777'; Leniency = 'POSSIBLE'; Expected = '0|650-253-0000|+16502530000 ; 13|415-666-7777|+14156667777' }
    @{ Where = 'InnerMatch_WideHyphensSplitTheCandidate'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000<U+FF0D>415-666-7777'; Leniency = 'POSSIBLE'; Expected = '0|650-253-0000|+16502530000 ; 13|415-666-7777|+14156667777' }
    @{ Where = 'InnerMatch_SlashRunIsConsumedAsAWhole'; Since = '9.0.43'; Kind = 'Find'; Region = 'US'; Text = '650-253-0000//415-666-7777'; Expected = '0|650-253-0000|+16502530000 ; 14|415-666-7777|+14156667777' }

    # --- PINNED JAVA VERSUS ORACLE DIVERGENCES ----------------------------------
    # Expected = the Java value (the test's expectation), Oracle = the recorded
    # oracle answer.
    @{ Where = 'TimeStamps_SeveralSpacesBeforeTheHour'; Kind = 'Find'; Region = 'US'; Text = '2012-01-02  08:00'; Leniency = 'VALID'; Expected = ''; Oracle = '0|2012-01-02  08|+12012010208' }
    @{ Where = 'TimeStamps_SeveralSpacesBeforeTheHour'; Kind = 'Find'; Region = 'US'; Text = '2012-01-02  08:00'; Leniency = 'POSSIBLE'; Expected = ''; Oracle = '0|2012-01-02  08|+12012010208' }
    @{ Where = 'TimeStamps_SeveralSpacesBeforeTheHour (one space)'; Kind = 'Find'; Region = 'US'; Text = '2012-01-02 08:00'; Leniency = 'VALID'; Expected = '' }
    @{ Where = 'TimeStamps_SeveralSpacesBeforeTheHour (one space)'; Kind = 'Find'; Region = 'US'; Text = '2012-01-02 08:00'; Leniency = 'POSSIBLE'; Expected = '' }
    @{ Where = 'MatchingBrackets_ClosingBracketDirectlyBeforeAnOpeningOne'; Kind = 'Find'; Region = 'US'; Text = '(650)(253)0000'; Leniency = 'VALID'; Expected = ''; Oracle = '0|(650)(253)0000|+16502530000' }
    @{ Where = 'MatchingBrackets_ClosingBracketDirectlyBeforeAnOpeningOne'; Kind = 'Find'; Region = 'US'; Text = '(650)(253)0000'; Leniency = 'POSSIBLE'; Expected = '5|(253)0000|+12530000'; Oracle = '0|(650)(253)0000|+16502530000' }
    @{ Where = 'MatchingBrackets_ClosingBracketEndsTheCandidate'; Kind = 'Find'; Region = 'US'; Text = '(6502530000)/x3'; Leniency = 'VALID'; Expected = '0|(6502530000|+16502530000'; Oracle = '0|(6502530000)|+16502530000' }
    @{ Where = 'MatchingBrackets_ClosingBracketEndsTheCandidate'; Kind = 'Find'; Region = 'US'; Text = '(6502530000)/x3'; Leniency = 'POSSIBLE'; Expected = '0|(6502530000|+16502530000'; Oracle = '0|(6502530000)|+16502530000' }
    @{ Where = 'SupplementaryDigit_IsPartOfTheCandidate'; Kind = 'Find'; Region = 'US'; Text = '65025<U+1D7CF>30000'; Leniency = 'VALID'; Expected = '0|65025<U+D835><U+DFCF>30000|+16502530000'; Oracle = '' }
    @{ Where = 'SupplementaryDigit_IsPartOfTheCandidate'; Kind = 'Find'; Region = 'US'; Text = '65025<U+1D7CF>30000'; Leniency = 'POSSIBLE'; Expected = '0|65025<U+D835><U+DFCF>30000|+16502530000'; Oracle = '' }

    # --- the alternate format metadata -----------------------------------------
    @{ Where = 'AlternateFormatsAreConsultedByTheGroupingCheck'; Kind = 'Find'; Region = 'DE'; Text = '+49 49 21 12345'; Leniency = 'VALID'; Expected = '0|+49 49 21 12345|+49492112345' }
    @{ Where = 'AlternateFormatsAreConsultedByTheGroupingCheck'; Kind = 'Find'; Region = 'DE'; Text = '+49 49 21 12345'; Leniency = 'STRICT_GROUPING'; Expected = '0|+49 49 21 12345|+49492112345' }
    @{ Where = 'AlternateFormatsAreConsultedByTheGroupingCheck'; Kind = 'Find'; Region = 'DE'; Text = '+49 49 21 12345'; Leniency = 'EXACT_GROUPING'; Expected = '' }
  )
}
