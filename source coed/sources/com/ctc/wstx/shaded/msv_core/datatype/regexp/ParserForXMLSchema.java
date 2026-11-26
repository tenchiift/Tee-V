package com.ctc.wstx.shaded.msv_core.datatype.regexp;

import java.util.Hashtable;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
class ParserForXMLSchema extends RegexParser {
    private static final String DIGITS = "09٠٩۰۹०९০৯੦੯૦૯୦୯௧௯౦౯೦೯൦൯๐๙໐໙༠༩";
    private static final String LETTERS = "AZazÀÖØöøıĴľŁňŊžƀǃǍǰǴǵǺȗɐʨʻˁΆΆΈΊΌΌΎΡΣώϐϖϚϚϜϜϞϞϠϠϢϳЁЌЎяёќўҁҐӄӇӈӋӌӐӫӮӵӸӹԱՖՙՙաֆאתװײءغفيٱڷںھۀێېۓەەۥۦअहऽऽक़ॡঅঌএঐওনপরললশহড়ঢ়য়ৡৰৱਅਊਏਐਓਨਪਰਲਲ਼ਵਸ਼ਸਹਖ਼ੜਫ਼ਫ਼ੲੴઅઋઍઍએઑઓનપરલળવહઽઽૠૠଅଌଏଐଓନପରଲଳଶହଽଽଡ଼ଢ଼ୟୡஅஊஎஐஒகஙசஜஜஞடணதநபமவஷஹఅఌఎఐఒనపళవహౠౡಅಌಎಐಒನಪಳವಹೞೞೠೡഅഌഎഐഒനപഹൠൡกฮะะาำเๅກຂຄຄງຈຊຊຍຍດທນຟມຣລລວວສຫອຮະະາຳຽຽເໄཀཇཉཀྵႠჅაჶᄀᄀᄂᄃᄅᄇᄉᄉᄋᄌᄎᄒᄼᄼᄾᄾᅀᅀᅌᅌᅎᅎᅐᅐᅔᅕᅙᅙᅟᅡᅣᅣᅥᅥᅧᅧᅩᅩᅭᅮᅲᅳᅵᅵᆞᆞᆨᆨᆫᆫᆮᆯᆷᆸᆺᆺᆼᇂᇫᇫᇰᇰᇹᇹḀẛẠỹἀἕἘἝἠὅὈὍὐὗὙὙὛὛὝὝὟώᾀᾴᾶᾼιιῂῄῆῌῐΐῖΊῠῬῲῴῶῼΩΩKÅ℮℮ↀↂ〇〇〡〩ぁゔァヺㄅㄬ一龥가힣";
    private static final String NAMECHARS = "-.0:AZ__az··ÀÖØöøıĴľŁňŊžƀǃǍǰǴǵǺȗɐʨʻˁːˑ̀͠͡ͅΆΊΌΌΎΡΣώϐϖϚϚϜϜϞϞϠϠϢϳЁЌЎяёќўҁ҃҆ҐӄӇӈӋӌӐӫӮӵӸӹԱՖՙՙաֆֹֻֽֿֿׁׂ֑֣֡ׄׄאתװײءغـْ٠٩ٰڷںھۀێېۓە۪ۭۨ۰۹ँःअह़्॑॔क़ॣ०९ঁঃঅঌএঐওনপরললশহ়়াৄেৈো্ৗৗড়ঢ়য়ৣ০ৱਂਂਅਊਏਐਓਨਪਰਲਲ਼ਵਸ਼ਸਹ਼਼ਾੂੇੈੋ੍ਖ਼ੜਫ਼ਫ਼੦ੴઁઃઅઋઍઍએઑઓનપરલળવહ઼ૅેૉો્ૠૠ૦૯ଁଃଅଌଏଐଓନପରଲଳଶହ଼ୃେୈୋ୍ୖୗଡ଼ଢ଼ୟୡ୦୯ஂஃஅஊஎஐஒகஙசஜஜஞடணதநபமவஷஹாூெைொ்ௗௗ௧௯ఁఃఅఌఎఐఒనపళవహాౄెైొ్ౕౖౠౡ౦౯ಂಃಅಌಎಐಒನಪಳವಹಾೄೆೈೊ್ೕೖೞೞೠೡ೦೯ംഃഅഌഎഐഒനപഹാൃെൈൊ്ൗൗൠൡ൦൯กฮะฺเ๎๐๙ກຂຄຄງຈຊຊຍຍດທນຟມຣລລວວສຫອຮະູົຽເໄໆໆ່ໍ໐໙༘༙༠༩༹༹༵༵༷༷༾ཇཉཀྵ྄ཱ྆ྋྐྕྗྗྙྭྱྷྐྵྐྵႠჅაჶᄀᄀᄂᄃᄅᄇᄉᄉᄋᄌᄎᄒᄼᄼᄾᄾᅀᅀᅌᅌᅎᅎᅐᅐᅔᅕᅙᅙᅟᅡᅣᅣᅥᅥᅧᅧᅩᅩᅭᅮᅲᅳᅵᅵᆞᆞᆨᆨᆫᆫᆮᆯᆷᆸᆺᆺᆼᇂᇫᇫᇰᇰᇹᇹḀẛẠỹἀἕἘἝἠὅὈὍὐὗὙὙὛὛὝὝὟώᾀᾴᾶᾼιιῂῄῆῌῐΐῖΊῠῬῲῴῶῼ⃐⃜⃡⃡ΩΩKÅ℮℮ↀↂ々々〇〇〡〯〱〵ぁゔ゙゚ゝゞァヺーヾㄅㄬ一龥가힣";
    private static final String SPACES = "\t\n\r\r  ";
    private static Hashtable ranges;
    private static Hashtable ranges2;

    public ParserForXMLSchema() {
    }

    public ParserForXMLSchema(Locale locale) {
    }

    public static synchronized RangeToken getRange(String str, boolean z10) {
        try {
            if (ranges == null) {
                ranges = new Hashtable();
                ranges2 = new Hashtable();
                RangeToken rangeTokenCreateRange = Token.createRange();
                setupRange(rangeTokenCreateRange, SPACES);
                ranges.put("xml:isSpace", rangeTokenCreateRange);
                ranges2.put("xml:isSpace", Token.complementRanges(rangeTokenCreateRange));
                RangeToken rangeTokenCreateRange2 = Token.createRange();
                setupRange(rangeTokenCreateRange2, DIGITS);
                ranges.put("xml:isDigit", rangeTokenCreateRange2);
                ranges2.put("xml:isDigit", Token.complementRanges(rangeTokenCreateRange2));
                RangeToken rangeTokenCreateRange3 = Token.createRange();
                setupRange(rangeTokenCreateRange3, DIGITS);
                ranges.put("xml:isDigit", rangeTokenCreateRange3);
                ranges2.put("xml:isDigit", Token.complementRanges(rangeTokenCreateRange3));
                RangeToken rangeTokenCreateRange4 = Token.createRange();
                setupRange(rangeTokenCreateRange4, LETTERS);
                rangeTokenCreateRange4.mergeRanges((Token) ranges.get("xml:isDigit"));
                ranges.put("xml:isWord", rangeTokenCreateRange4);
                ranges2.put("xml:isWord", Token.complementRanges(rangeTokenCreateRange4));
                RangeToken rangeTokenCreateRange5 = Token.createRange();
                setupRange(rangeTokenCreateRange5, NAMECHARS);
                ranges.put("xml:isNameChar", rangeTokenCreateRange5);
                ranges2.put("xml:isNameChar", Token.complementRanges(rangeTokenCreateRange5));
                RangeToken rangeTokenCreateRange6 = Token.createRange();
                setupRange(rangeTokenCreateRange6, LETTERS);
                rangeTokenCreateRange6.addRange(95, 95);
                rangeTokenCreateRange6.addRange(58, 58);
                ranges.put("xml:isInitialNameChar", rangeTokenCreateRange6);
                ranges2.put("xml:isInitialNameChar", Token.complementRanges(rangeTokenCreateRange6));
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return z10 ? (RangeToken) ranges.get(str) : (RangeToken) ranges2.get(str);
    }

    public static void setupRange(Token token, String str) {
        int length = str.length();
        for (int i10 = 0; i10 < length; i10 += 2) {
            token.addRange(str.charAt(i10), str.charAt(i10 + 1));
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public boolean checkQuestion(int i10) {
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:26:0x003d A[FALL_THROUGH, RETURN] */
    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public int decodeEscaped() throws ParseException {
        if (read() != 10) {
            throw ex("parser.next.1", this.offset - 1);
        }
        int i10 = this.chardata;
        if (i10 != 45 && i10 != 46 && i10 != 63) {
            if (i10 == 110) {
                return 10;
            }
            if (i10 == 114) {
                return 13;
            }
            if (i10 == 116) {
                return 9;
            }
            switch (i10) {
                default:
                    switch (i10) {
                        default:
                            switch (i10) {
                                case 123:
                                case 124:
                                case 125:
                                    break;
                                default:
                                    throw ex("parser.process.1", this.offset - 2);
                            }
                        case 91:
                        case 92:
                        case 93:
                        case 94:
                            return i10;
                    }
                case 40:
                case 41:
                case 42:
                case 43:
                    return i10;
            }
        }
        return i10;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token getTokenForShorthand(int i10) {
        if (i10 == 67) {
            return getRange("xml:isNameChar", false);
        }
        if (i10 == 68) {
            return getRange("xml:isDigit", false);
        }
        if (i10 == 73) {
            return getRange("xml:isInitialNameChar", false);
        }
        if (i10 == 83) {
            return getRange("xml:isSpace", false);
        }
        if (i10 == 87) {
            return getRange("xml:isWord", false);
        }
        if (i10 == 105) {
            return getRange("xml:isInitialNameChar", true);
        }
        if (i10 == 115) {
            return getRange("xml:isSpace", true);
        }
        if (i10 == 119) {
            return getRange("xml:isWord", true);
        }
        if (i10 == 99) {
            return getRange("xml:isNameChar", true);
        }
        if (i10 == 100) {
            return getRange("xml:isDigit", true);
        }
        throw new RuntimeException("Internal Error: shorthands: \\u" + Integer.toString(i10, 16));
    }

    /* JADX WARN: Code duplicated, block: B:116:0x016c  */
    /* JADX WARN: Code duplicated, block: B:129:0x00fb A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:130:0x00f2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:131:0x00e9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:140:0x016f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:53:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:70:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:72:0x00e2 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:73:0x00e4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:74:0x00e6 A[DONT_INVERT] */
    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public RangeToken parseCharacterClass(boolean z10) throws ParseException {
        RangeToken rangeTokenCreateRange;
        RangeToken rangeTokenCreateRange2;
        boolean z11;
        boolean z12;
        setContext(1);
        next();
        boolean z13 = false;
        if (read() == 0 && this.chardata == 94) {
            next();
            rangeTokenCreateRange2 = Token.createRange();
            rangeTokenCreateRange2.addRange(0, 1114111);
            rangeTokenCreateRange = Token.createRange();
            z11 = true;
        } else {
            rangeTokenCreateRange = Token.createRange();
            rangeTokenCreateRange2 = null;
            z11 = false;
        }
        boolean z14 = true;
        while (true) {
            int i10 = read();
            if (i10 != 1) {
                if (i10 != 0 || this.chardata != 93 || z14) {
                    int iProcessCIinCharacterClass = this.chardata;
                    if (i10 != 10) {
                        if (i10 == 24 && !z14) {
                            if (z11) {
                                rangeTokenCreateRange2.subtractRanges(rangeTokenCreateRange);
                            } else {
                                rangeTokenCreateRange2 = rangeTokenCreateRange;
                            }
                            rangeTokenCreateRange2.subtractRanges(parseCharacterClass(z13));
                            if (read() == 0 && this.chardata == 93) {
                                break;
                            }
                            throw ex("parser.cc.5", this.offset);
                        }
                    } else {
                        if (iProcessCIinCharacterClass == 67) {
                            iProcessCIinCharacterClass = processCIinCharacterClass(rangeTokenCreateRange, iProcessCIinCharacterClass);
                            z12 = iProcessCIinCharacterClass < 0;
                        } else {
                            if (iProcessCIinCharacterClass == 68) {
                                rangeTokenCreateRange.mergeRanges(getTokenForShorthand(iProcessCIinCharacterClass));
                            } else if (iProcessCIinCharacterClass == 73) {
                                iProcessCIinCharacterClass = processCIinCharacterClass(rangeTokenCreateRange, iProcessCIinCharacterClass);
                                if (iProcessCIinCharacterClass < 0) {
                                }
                            } else {
                                if (iProcessCIinCharacterClass != 80) {
                                    if (iProcessCIinCharacterClass != 83 && iProcessCIinCharacterClass != 87) {
                                        if (iProcessCIinCharacterClass == 105) {
                                            iProcessCIinCharacterClass = processCIinCharacterClass(rangeTokenCreateRange, iProcessCIinCharacterClass);
                                            if (iProcessCIinCharacterClass < 0) {
                                            }
                                        } else if (iProcessCIinCharacterClass != 112) {
                                            if (iProcessCIinCharacterClass != 115 && iProcessCIinCharacterClass != 119) {
                                                if (iProcessCIinCharacterClass == 99) {
                                                    iProcessCIinCharacterClass = processCIinCharacterClass(rangeTokenCreateRange, iProcessCIinCharacterClass);
                                                    if (iProcessCIinCharacterClass < 0) {
                                                    }
                                                } else if (iProcessCIinCharacterClass != 100) {
                                                    iProcessCIinCharacterClass = decodeEscaped();
                                                }
                                            }
                                        }
                                    }
                                    rangeTokenCreateRange.mergeRanges(getTokenForShorthand(iProcessCIinCharacterClass));
                                }
                                int i11 = this.offset;
                                RangeToken rangeTokenProcessBacksolidus_pP = processBacksolidus_pP(iProcessCIinCharacterClass);
                                if (rangeTokenProcessBacksolidus_pP == null) {
                                    throw ex("parser.atom.5", i11);
                                }
                                rangeTokenCreateRange.mergeRanges(rangeTokenProcessBacksolidus_pP);
                            }
                        }
                        next();
                        if (z12) {
                            if (i10 == 0) {
                                if (iProcessCIinCharacterClass != 91) {
                                    throw ex("parser.cc.6", this.offset - 2);
                                }
                                if (iProcessCIinCharacterClass != 93) {
                                    throw ex("parser.cc.7", this.offset - 2);
                                }
                                if (iProcessCIinCharacterClass == 45) {
                                    throw ex("parser.cc.8", this.offset - 2);
                                }
                            }
                            if (read() == 0 || this.chardata != 45) {
                                rangeTokenCreateRange.addRange(iProcessCIinCharacterClass, iProcessCIinCharacterClass);
                            } else {
                                next();
                                int i12 = read();
                                if (i12 == 1) {
                                    throw ex("parser.cc.2", this.offset);
                                }
                                if ((i12 == 0 && this.chardata == 93) || i12 == 24) {
                                    throw ex("parser.cc.8", this.offset - 1);
                                }
                                int iDecodeEscaped = this.chardata;
                                if (i12 == 0) {
                                    if (iDecodeEscaped == 91) {
                                        throw ex("parser.cc.6", this.offset - 1);
                                    }
                                    if (iDecodeEscaped == 93) {
                                        throw ex("parser.cc.7", this.offset - 1);
                                    }
                                    if (iDecodeEscaped == 45) {
                                        throw ex("parser.cc.8", this.offset - 2);
                                    }
                                } else if (i12 == 10) {
                                    iDecodeEscaped = decodeEscaped();
                                }
                                next();
                                if (iProcessCIinCharacterClass > iDecodeEscaped) {
                                    throw ex("parser.ope.3", this.offset - 1);
                                }
                                rangeTokenCreateRange.addRange(iProcessCIinCharacterClass, iDecodeEscaped);
                            }
                        }
                        z13 = false;
                        z14 = false;
                    }
                    next();
                    if (z12) {
                        if (i10 == 0) {
                            if (iProcessCIinCharacterClass != 91) {
                                throw ex("parser.cc.6", this.offset - 2);
                            }
                            if (iProcessCIinCharacterClass != 93) {
                                throw ex("parser.cc.7", this.offset - 2);
                            }
                            if (iProcessCIinCharacterClass == 45) {
                                throw ex("parser.cc.8", this.offset - 2);
                            }
                        }
                        if (read() == 0) {
                            rangeTokenCreateRange.addRange(iProcessCIinCharacterClass, iProcessCIinCharacterClass);
                        } else {
                            rangeTokenCreateRange.addRange(iProcessCIinCharacterClass, iProcessCIinCharacterClass);
                        }
                    }
                    z13 = false;
                    z14 = false;
                } else if (z11) {
                    rangeTokenCreateRange2.subtractRanges(rangeTokenCreateRange);
                    break;
                }
            }
            rangeTokenCreateRange2 = rangeTokenCreateRange;
            break;
        }
        if (read() == 1) {
            throw ex("parser.cc.2", this.offset);
        }
        rangeTokenCreateRange2.sortRanges();
        rangeTokenCreateRange2.compactRanges();
        setContext(0);
        next();
        return rangeTokenCreateRange2;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public RangeToken parseSetOperations() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBackreference() throws ParseException {
        throw ex("parser.process.1", this.offset - 4);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBacksolidus_A() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBacksolidus_B() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBacksolidus_C() throws ParseException {
        next();
        return getTokenForShorthand(67);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBacksolidus_I() throws ParseException {
        next();
        return getTokenForShorthand(73);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBacksolidus_X() throws ParseException {
        throw ex("parser.process.1", this.offset - 2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBacksolidus_Z() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBacksolidus_b() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBacksolidus_c() throws ParseException {
        next();
        return getTokenForShorthand(99);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBacksolidus_g() throws ParseException {
        throw ex("parser.process.1", this.offset - 2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBacksolidus_gt() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBacksolidus_i() throws ParseException {
        next();
        return getTokenForShorthand(105);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBacksolidus_lt() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processBacksolidus_z() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public int processCIinCharacterClass(RangeToken rangeToken, int i10) {
        rangeToken.mergeRanges(getTokenForShorthand(i10));
        return -1;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processCaret() throws ParseException {
        next();
        return Token.createChar(94);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processCondition() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processDollar() throws ParseException {
        next();
        return Token.createChar(36);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processIndependent() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processLookahead() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processLookbehind() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processModifiers() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processNegativelookahead() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processNegativelookbehind() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processParen() throws ParseException {
        next();
        Token.ParenToken parenTokenCreateParen = Token.createParen(parseRegex(), 0);
        if (read() != 7) {
            throw ex("parser.factor.1", this.offset - 1);
        }
        next();
        return parenTokenCreateParen;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processParen2() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processPlus(Token token) throws ParseException {
        next();
        return Token.createConcat(token, Token.createClosure(token));
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processQuestion(Token token) throws ParseException {
        next();
        Token.UnionToken unionTokenCreateUnion = Token.createUnion();
        unionTokenCreateUnion.addChild(token);
        unionTokenCreateUnion.addChild(Token.createEmpty());
        return unionTokenCreateUnion;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser
    public Token processStar(Token token) throws ParseException {
        next();
        return Token.createClosure(token);
    }
}
