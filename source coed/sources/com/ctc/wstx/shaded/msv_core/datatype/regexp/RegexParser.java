package com.ctc.wstx.shaded.msv_core.datatype.regexp;

import java.util.Locale;
import java.util.MissingResourceException;
import java.util.ResourceBundle;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
class RegexParser {
    protected static final int S_INBRACKETS = 1;
    protected static final int S_INXBRACKETS = 2;
    protected static final int S_NORMAL = 0;
    static final int T_BACKSOLIDUS = 10;
    static final int T_CARET = 11;
    static final int T_CHAR = 0;
    static final int T_COMMENT = 21;
    static final int T_CONDITION = 23;
    static final int T_DOLLAR = 12;
    static final int T_DOT = 8;
    static final int T_EOF = 1;
    static final int T_INDEPENDENT = 18;
    static final int T_LBRACKET = 9;
    static final int T_LOOKAHEAD = 14;
    static final int T_LOOKBEHIND = 16;
    static final int T_LPAREN = 6;
    static final int T_LPAREN2 = 13;
    static final int T_MODIFIERS = 22;
    static final int T_NEGATIVELOOKAHEAD = 15;
    static final int T_NEGATIVELOOKBEHIND = 17;
    static final int T_OR = 2;
    static final int T_PLUS = 4;
    static final int T_POSIX_CHARCLASS_START = 20;
    static final int T_QUESTION = 5;
    static final int T_RPAREN = 7;
    static final int T_SET_OPERATIONS = 19;
    static final int T_STAR = 3;
    static final int T_XMLSCHEMA_CC_SUBTRACTION = 24;
    int chardata;
    boolean hasBackReferences;
    int nexttoken;
    int offset;
    int options;
    String regex;
    int regexlen;
    ResourceBundle resources;
    int context = 0;
    int parennumber = 1;
    Vector references = null;

    public static class ReferencePosition {
        int position;
        int refNumber;

        public ReferencePosition(int i10, int i11) {
            this.refNumber = i10;
            this.position = i11;
        }
    }

    public RegexParser() {
        setLocale(Locale.getDefault());
    }

    public RegexParser(Locale locale) {
        setLocale(locale);
    }

    private static final int hexChar(int i10) {
        if (i10 < 48 || i10 > 102) {
            return -1;
        }
        if (i10 <= 57) {
            return i10 - 48;
        }
        if (i10 < 65) {
            return -1;
        }
        if (i10 <= 70) {
            return i10 - 55;
        }
        if (i10 < 97) {
            return -1;
        }
        return i10 - 87;
    }

    private final boolean isSet(int i10) {
        return (this.options & i10) == i10;
    }

    public boolean checkQuestion(int i10) {
        return i10 < this.regexlen && this.regex.charAt(i10) == '?';
    }

    public int decodeEscaped() throws ParseException {
        int iHexChar;
        int iHexChar2;
        int iHexChar3;
        int iHexChar4;
        int iHexChar5;
        int iHexChar6;
        int iHexChar7;
        int iHexChar8;
        int iHexChar9;
        int iHexChar10;
        int iHexChar11;
        if (read() != 10) {
            throw ex("parser.next.1", this.offset - 1);
        }
        int i10 = this.chardata;
        if (i10 != 65 && i10 != 90) {
            if (i10 == 110) {
                return 10;
            }
            if (i10 == 114) {
                return 13;
            }
            if (i10 == 120) {
                next();
                if (read() != 0) {
                    throw ex("parser.descape.1", this.offset - 1);
                }
                if (this.chardata == 123) {
                    int i11 = 0;
                    while (true) {
                        next();
                        if (read() != 0) {
                            throw ex("parser.descape.1", this.offset - 1);
                        }
                        int iHexChar12 = hexChar(this.chardata);
                        if (iHexChar12 < 0) {
                            if (this.chardata != 125) {
                                throw ex("parser.descape.3", this.offset - 1);
                            }
                            if (i11 <= 1114111) {
                                return i11;
                            }
                            throw ex("parser.descape.4", this.offset - 1);
                        }
                        int i12 = i11 * 16;
                        if (i11 > i12) {
                            throw ex("parser.descape.2", this.offset - 1);
                        }
                        i11 = i12 + iHexChar12;
                    }
                } else {
                    if (read() != 0 || (iHexChar = hexChar(this.chardata)) < 0) {
                        throw ex("parser.descape.1", this.offset - 1);
                    }
                    next();
                    if (read() != 0 || (iHexChar2 = hexChar(this.chardata)) < 0) {
                        throw ex("parser.descape.1", this.offset - 1);
                    }
                }
            } else if (i10 != 122) {
                if (i10 == 101) {
                    return 27;
                }
                if (i10 == 102) {
                    return 12;
                }
                switch (i10) {
                    case 116:
                        return 9;
                    case 117:
                        next();
                        if (read() != 0 || (iHexChar3 = hexChar(this.chardata)) < 0) {
                            throw ex("parser.descape.1", this.offset - 1);
                        }
                        next();
                        if (read() != 0 || (iHexChar4 = hexChar(this.chardata)) < 0) {
                            throw ex("parser.descape.1", this.offset - 1);
                        }
                        int i13 = (iHexChar3 * 16) + iHexChar4;
                        next();
                        if (read() != 0 || (iHexChar5 = hexChar(this.chardata)) < 0) {
                            throw ex("parser.descape.1", this.offset - 1);
                        }
                        iHexChar = (i13 * 16) + iHexChar5;
                        next();
                        if (read() != 0 || (iHexChar2 = hexChar(this.chardata)) < 0) {
                            throw ex("parser.descape.1", this.offset - 1);
                        }
                        break;
                    case 118:
                        next();
                        if (read() != 0 || (iHexChar6 = hexChar(this.chardata)) < 0) {
                            throw ex("parser.descape.1", this.offset - 1);
                        }
                        next();
                        if (read() != 0 || (iHexChar7 = hexChar(this.chardata)) < 0) {
                            throw ex("parser.descape.1", this.offset - 1);
                        }
                        int i14 = (iHexChar6 * 16) + iHexChar7;
                        next();
                        if (read() != 0 || (iHexChar8 = hexChar(this.chardata)) < 0) {
                            throw ex("parser.descape.1", this.offset - 1);
                        }
                        int i15 = (i14 * 16) + iHexChar8;
                        next();
                        if (read() != 0 || (iHexChar9 = hexChar(this.chardata)) < 0) {
                            throw ex("parser.descape.1", this.offset - 1);
                        }
                        int i16 = (i15 * 16) + iHexChar9;
                        next();
                        if (read() != 0 || (iHexChar10 = hexChar(this.chardata)) < 0) {
                            throw ex("parser.descape.1", this.offset - 1);
                        }
                        int i17 = (i16 * 16) + iHexChar10;
                        next();
                        if (read() != 0 || (iHexChar11 = hexChar(this.chardata)) < 0) {
                            throw ex("parser.descape.1", this.offset - 1);
                        }
                        int i18 = (i17 * 16) + iHexChar11;
                        if (i18 <= 1114111) {
                            return i18;
                        }
                        throw ex("parser.descappe.4", this.offset - 1);
                    default:
                        return i10;
                }
            }
            return (iHexChar * 16) + iHexChar2;
        }
        throw ex("parser.descape.5", this.offset - 2);
    }

    public final ParseException ex(String str, int i10) {
        return new ParseException(this.resources.getString(str), i10);
    }

    public Token getTokenForShorthand(int i10) {
        if (i10 == 68) {
            return isSet(32) ? Token.getRange("Nd", false) : Token.token_not_0to9;
        }
        if (i10 == 83) {
            return isSet(32) ? Token.getRange("IsSpace", false) : Token.token_not_spaces;
        }
        if (i10 == 87) {
            return isSet(32) ? Token.getRange("IsWord", false) : Token.token_not_wordchars;
        }
        if (i10 == 100) {
            return isSet(32) ? Token.getRange("Nd", true) : Token.token_0to9;
        }
        if (i10 == 115) {
            return isSet(32) ? Token.getRange("IsSpace", true) : Token.token_spaces;
        }
        if (i10 == 119) {
            return isSet(32) ? Token.getRange("IsWord", true) : Token.token_wordchars;
        }
        throw new RuntimeException("Internal Error: shorthands: \\u" + Integer.toString(i10, 16));
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0068  */
    /* JADX WARN: Code duplicated, block: B:31:0x0080  */
    public final void next() {
        int i10;
        int i11;
        int i12;
        char cCharAt;
        int i13 = this.offset;
        if (i13 >= this.regexlen) {
            this.chardata = -1;
            this.nexttoken = 1;
            return;
        }
        String str = this.regex;
        this.offset = i13 + 1;
        char cCharAt2 = str.charAt(i13);
        this.chardata = cCharAt2;
        int i14 = 10;
        if (this.context == 1) {
            if (cCharAt2 != '-') {
                if (cCharAt2 != '[') {
                    if (cCharAt2 != '\\') {
                        if (REUtil.isHighSurrogate(cCharAt2) && (i12 = this.offset) < this.regexlen) {
                            cCharAt = this.regex.charAt(i12);
                            if (REUtil.isLowSurrogate(cCharAt)) {
                                this.chardata = REUtil.composeFromSurrogates(cCharAt2, cCharAt);
                                this.offset++;
                            }
                        }
                        i14 = 0;
                    } else {
                        int i15 = this.offset;
                        if (i15 >= this.regexlen) {
                            throw ex("parser.next.1", i15 - 1);
                        }
                        String str2 = this.regex;
                        this.offset = i15 + 1;
                        this.chardata = str2.charAt(i15);
                    }
                } else if (isSet(512) || (i11 = this.offset) >= this.regexlen || this.regex.charAt(i11) != ':') {
                    if (REUtil.isHighSurrogate(cCharAt2)) {
                        cCharAt = this.regex.charAt(i12);
                        if (REUtil.isLowSurrogate(cCharAt)) {
                            this.chardata = REUtil.composeFromSurrogates(cCharAt2, cCharAt);
                            this.offset++;
                        }
                    }
                    i14 = 0;
                } else {
                    this.offset++;
                    i14 = 20;
                }
            } else if (isSet(512) && (i10 = this.offset) < this.regexlen && this.regex.charAt(i10) == '[') {
                this.offset++;
                i14 = 24;
            } else {
                i14 = 0;
            }
            this.nexttoken = i14;
            return;
        }
        if (cCharAt2 == '.') {
            i14 = 8;
        } else if (cCharAt2 == '?') {
            i14 = 5;
        } else if (cCharAt2 == '^') {
            i14 = 11;
        } else if (cCharAt2 == '|') {
            i14 = 2;
        } else if (cCharAt2 == '[') {
            i14 = 9;
        } else if (cCharAt2 != '\\') {
            i14 = 3;
            switch (cCharAt2) {
                case '(':
                    int i16 = this.offset;
                    if (i16 < this.regexlen && this.regex.charAt(i16) == '?') {
                        int i17 = this.offset;
                        int i18 = i17 + 1;
                        this.offset = i18;
                        if (i18 >= this.regexlen) {
                            throw ex("parser.next.2", i17);
                        }
                        String str3 = this.regex;
                        this.offset = i17 + 2;
                        char cCharAt3 = str3.charAt(i18);
                        if (cCharAt3 != '!') {
                            if (cCharAt3 != '#') {
                                if (cCharAt3 != ':') {
                                    if (cCharAt3 != '[') {
                                        switch (cCharAt3) {
                                            case '<':
                                                int i19 = this.offset;
                                                if (i19 >= this.regexlen) {
                                                    throw ex("parser.next.2", i19 - 3);
                                                }
                                                String str4 = this.regex;
                                                this.offset = i19 + 1;
                                                char cCharAt4 = str4.charAt(i19);
                                                if (cCharAt4 == '=') {
                                                    i14 = 16;
                                                } else {
                                                    if (cCharAt4 != '!') {
                                                        throw ex("parser.next.3", this.offset - 3);
                                                    }
                                                    i14 = 17;
                                                }
                                                break;
                                                break;
                                            case '=':
                                                i14 = 14;
                                                break;
                                            case '>':
                                                i14 = 18;
                                                break;
                                            default:
                                                if (cCharAt3 == '-' || (('a' <= cCharAt3 && cCharAt3 <= 'z') || ('A' <= cCharAt3 && cCharAt3 <= 'Z'))) {
                                                    this.offset--;
                                                    i14 = 22;
                                                } else {
                                                    if (cCharAt3 != '(') {
                                                        throw ex("parser.next.2", this.offset - 2);
                                                    }
                                                    i14 = 23;
                                                }
                                                break;
                                        }
                                    } else {
                                        i14 = 19;
                                        break;
                                    }
                                } else {
                                    i14 = 13;
                                    break;
                                }
                            } else {
                                do {
                                    int i20 = this.offset;
                                    if (i20 >= this.regexlen) {
                                        break;
                                    }
                                    String str5 = this.regex;
                                    this.offset = i20 + 1;
                                    cCharAt3 = str5.charAt(i20);
                                } while (cCharAt3 != ')');
                                if (cCharAt3 != ')') {
                                    throw ex("parser.next.4", this.offset - 1);
                                }
                                i14 = 21;
                                break;
                            }
                        } else {
                            i14 = 15;
                            break;
                        }
                    } else {
                        i14 = 6;
                        break;
                    }
                    break;
                case ')':
                    i14 = 7;
                    break;
                case '*':
                    break;
                case '+':
                    i14 = 4;
                    break;
                default:
                    i14 = 0;
                    break;
            }
        } else {
            int i21 = this.offset;
            if (i21 >= this.regexlen) {
                throw ex("parser.next.1", i21 - 1);
            }
            String str6 = this.regex;
            this.offset = i21 + 1;
            this.chardata = str6.charAt(i21);
        }
        this.nexttoken = i14;
    }

    public synchronized Token parse(String str, int i10) throws ParseException {
        Token regex;
        try {
            this.options = i10;
            this.offset = 0;
            setContext(0);
            this.parennumber = 1;
            this.hasBackReferences = false;
            this.regex = str;
            if (isSet(16)) {
                this.regex = REUtil.stripExtendedComment(this.regex);
            }
            this.regexlen = this.regex.length();
            next();
            regex = parseRegex();
            int i11 = this.offset;
            if (i11 != this.regexlen) {
                throw ex("parser.parse.1", i11);
            }
            if (this.references != null) {
                for (int i12 = 0; i12 < this.references.size(); i12++) {
                    ReferencePosition referencePosition = (ReferencePosition) this.references.elementAt(i12);
                    if (this.parennumber <= referencePosition.refNumber) {
                        throw ex("parser.parse.2", referencePosition.position);
                    }
                }
                this.references.removeAllElements();
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return regex;
    }

    /* JADX WARN: Code duplicated, block: B:51:0x0077  */
    /* JADX WARN: Code duplicated, block: B:53:0x007f  */
    /* JADX WARN: Code duplicated, block: B:54:0x0084  */
    /* JADX WARN: Code duplicated, block: B:57:0x0092  */
    /* JADX WARN: Code duplicated, block: B:61:0x009e  */
    public Token parseAtom() throws ParseException {
        int i10;
        Token tokenProcessBacksolidus_pP;
        int iDecodeEscaped;
        int i11 = read();
        if (i11 == 0) {
            int i12 = this.chardata;
            if (i12 == 93 || i12 == 123 || i12 == 125) {
                throw ex("parser.atom.4", this.offset - 1);
            }
            Token.CharToken charTokenCreateChar = Token.createChar(i12);
            int i13 = this.chardata;
            next();
            if (!REUtil.isHighSurrogate(i13) || read() != 0 || !REUtil.isLowSurrogate(this.chardata)) {
                return charTokenCreateChar;
            }
            Token.ParenToken parenTokenCreateParen = Token.createParen(Token.createString(new String(new char[]{(char) i13, (char) this.chardata})), 0);
            next();
            return parenTokenCreateParen;
        }
        if (i11 == 6) {
            return processParen();
        }
        if (i11 == 13) {
            return processParen2();
        }
        if (i11 == 18) {
            return processIndependent();
        }
        if (i11 == 19) {
            return parseSetOperations();
        }
        if (i11 == 22) {
            return processModifiers();
        }
        if (i11 == 23) {
            return processCondition();
        }
        switch (i11) {
            case 8:
                next();
                return Token.token_dot;
            case 9:
                return parseCharacterClass(true);
            case 10:
                int i14 = this.chardata;
                if (i14 == 67) {
                    return processBacksolidus_C();
                }
                if (i14 != 68) {
                    if (i14 == 73) {
                        return processBacksolidus_I();
                    }
                    if (i14 != 80) {
                        if (i14 != 83) {
                            if (i14 == 105) {
                                return processBacksolidus_i();
                            }
                            if (i14 != 110) {
                                if (i14 != 112) {
                                    if (i14 != 87) {
                                        if (i14 == 88) {
                                            return processBacksolidus_X();
                                        }
                                        switch (i14) {
                                            case 49:
                                            case 50:
                                            case 51:
                                            case 52:
                                            case 53:
                                            case 54:
                                            case 55:
                                            case 56:
                                            case 57:
                                                return processBackreference();
                                            default:
                                                switch (i14) {
                                                    case 99:
                                                        return processBacksolidus_c();
                                                    case 100:
                                                        break;
                                                    case 101:
                                                    case 102:
                                                        iDecodeEscaped = decodeEscaped();
                                                        if (iDecodeEscaped < 65536) {
                                                            tokenProcessBacksolidus_pP = Token.createString(REUtil.decomposeToSurrogates(iDecodeEscaped));
                                                        } else {
                                                            tokenProcessBacksolidus_pP = Token.createChar(iDecodeEscaped);
                                                        }
                                                        break;
                                                    case 103:
                                                        return processBacksolidus_g();
                                                    default:
                                                        switch (i14) {
                                                            case 114:
                                                            case 116:
                                                            case 117:
                                                            case 118:
                                                            case 120:
                                                                iDecodeEscaped = decodeEscaped();
                                                                if (iDecodeEscaped < 65536) {
                                                                    tokenProcessBacksolidus_pP = Token.createString(REUtil.decomposeToSurrogates(iDecodeEscaped));
                                                                } else {
                                                                    tokenProcessBacksolidus_pP = Token.createChar(iDecodeEscaped);
                                                                }
                                                                break;
                                                            case 115:
                                                            case 119:
                                                                break;
                                                            default:
                                                                tokenProcessBacksolidus_pP = Token.createChar(i14);
                                                                break;
                                                        }
                                                        break;
                                                }
                                                break;
                                        }
                                    }
                                } else {
                                    i10 = this.offset;
                                    tokenProcessBacksolidus_pP = processBacksolidus_pP(i14);
                                    if (tokenProcessBacksolidus_pP == null) {
                                        throw ex("parser.atom.5", i10);
                                    }
                                }
                            } else {
                                iDecodeEscaped = decodeEscaped();
                                if (iDecodeEscaped < 65536) {
                                    tokenProcessBacksolidus_pP = Token.createChar(iDecodeEscaped);
                                } else {
                                    tokenProcessBacksolidus_pP = Token.createString(REUtil.decomposeToSurrogates(iDecodeEscaped));
                                }
                            }
                        }
                    } else {
                        i10 = this.offset;
                        tokenProcessBacksolidus_pP = processBacksolidus_pP(i14);
                        if (tokenProcessBacksolidus_pP == null) {
                            throw ex("parser.atom.5", i10);
                        }
                    }
                    next();
                    return tokenProcessBacksolidus_pP;
                }
                Token tokenForShorthand = getTokenForShorthand(i14);
                next();
                return tokenForShorthand;
            default:
                throw ex("parser.atom.4", this.offset - 1);
        }
    }

    /* JADX WARN: Code duplicated, block: B:48:0x0085 A[PHI: r7
      0x0085: PHI (r7v10 int) = (r7v2 int), (r7v11 int), (r7v12 int) binds: [B:60:0x00ae, B:57:0x00a9, B:47:0x0081] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:56:0x00a5  */
    public RangeToken parseCharacterClass(boolean z10) throws ParseException {
        RangeToken rangeTokenCreateRange;
        boolean z11;
        boolean z12;
        boolean z13;
        setContext(1);
        next();
        RangeToken rangeTokenCreateRange2 = null;
        if (read() == 0 && this.chardata == 94) {
            next();
            if (z10) {
                rangeTokenCreateRange = Token.createNRange();
            } else {
                rangeTokenCreateRange2 = Token.createRange();
                rangeTokenCreateRange2.addRange(0, 1114111);
                rangeTokenCreateRange = Token.createRange();
            }
            z11 = true;
        } else {
            rangeTokenCreateRange = Token.createRange();
            z11 = false;
        }
        boolean z14 = true;
        while (true) {
            int i10 = read();
            if (i10 == 1 || (i10 == 0 && this.chardata == 93 && !z14)) {
                break;
            }
            int iProcessCIinCharacterClass = this.chardata;
            if (i10 == 10) {
                if (iProcessCIinCharacterClass == 67) {
                    iProcessCIinCharacterClass = processCIinCharacterClass(rangeTokenCreateRange, iProcessCIinCharacterClass);
                    if (iProcessCIinCharacterClass < 0) {
                        z13 = true;
                    } else {
                        z13 = false;
                    }
                } else {
                    if (iProcessCIinCharacterClass == 68) {
                        rangeTokenCreateRange.mergeRanges(getTokenForShorthand(iProcessCIinCharacterClass));
                    } else if (iProcessCIinCharacterClass == 73) {
                        iProcessCIinCharacterClass = processCIinCharacterClass(rangeTokenCreateRange, iProcessCIinCharacterClass);
                        if (iProcessCIinCharacterClass < 0) {
                            z13 = false;
                        }
                    } else {
                        if (iProcessCIinCharacterClass != 80) {
                            if (iProcessCIinCharacterClass != 83 && iProcessCIinCharacterClass != 87) {
                                if (iProcessCIinCharacterClass == 105) {
                                    iProcessCIinCharacterClass = processCIinCharacterClass(rangeTokenCreateRange, iProcessCIinCharacterClass);
                                    if (iProcessCIinCharacterClass < 0) {
                                        z13 = false;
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
                                        z13 = false;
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
                    z13 = true;
                }
            } else if (i10 == 20) {
                int iIndexOf = this.regex.indexOf(58, this.offset);
                if (iIndexOf < 0) {
                    throw ex("parser.cc.1", this.offset);
                }
                if (this.regex.charAt(this.offset) == '^') {
                    this.offset++;
                    z12 = false;
                } else {
                    z12 = true;
                }
                RangeToken range = Token.getRange(this.regex.substring(this.offset, iIndexOf), z12, isSet(512));
                if (range == null) {
                    throw ex("parser.cc.3", this.offset);
                }
                rangeTokenCreateRange.mergeRanges(range);
                int i12 = iIndexOf + 1;
                if (i12 >= this.regexlen || this.regex.charAt(i12) != ']') {
                    throw ex("parser.cc.1", iIndexOf);
                }
                this.offset = iIndexOf + 2;
                z13 = true;
            } else {
                z13 = false;
            }
            next();
            if (!z13) {
                if (read() == 0 && this.chardata == 45) {
                    next();
                    int i13 = read();
                    if (i13 == 1) {
                        throw ex("parser.cc.2", this.offset);
                    }
                    if (i13 == 0 && this.chardata == 93) {
                        rangeTokenCreateRange.addRange(iProcessCIinCharacterClass, iProcessCIinCharacterClass);
                        rangeTokenCreateRange.addRange(45, 45);
                    } else {
                        int iDecodeEscaped = this.chardata;
                        if (i13 == 10) {
                            iDecodeEscaped = decodeEscaped();
                        }
                        next();
                        rangeTokenCreateRange.addRange(iProcessCIinCharacterClass, iDecodeEscaped);
                    }
                } else {
                    rangeTokenCreateRange.addRange(iProcessCIinCharacterClass, iProcessCIinCharacterClass);
                }
            }
            if (isSet(1024) && read() == 0 && this.chardata == 44) {
                next();
            }
            z14 = false;
        }
        if (read() == 1) {
            throw ex("parser.cc.2", this.offset);
        }
        if (!z10 && z11) {
            rangeTokenCreateRange2.subtractRanges(rangeTokenCreateRange);
            rangeTokenCreateRange = rangeTokenCreateRange2;
        }
        rangeTokenCreateRange.sortRanges();
        rangeTokenCreateRange.compactRanges();
        setContext(0);
        next();
        return rangeTokenCreateRange;
    }

    public Token parseFactor() throws ParseException {
        int i10;
        int i11;
        Token.ClosureToken closureTokenCreateClosure;
        switch (read()) {
            case 10:
                int i12 = this.chardata;
                if (i12 == 60) {
                    return processBacksolidus_lt();
                }
                if (i12 == 62) {
                    return processBacksolidus_gt();
                }
                if (i12 == 90) {
                    return processBacksolidus_Z();
                }
                if (i12 == 98) {
                    return processBacksolidus_b();
                }
                if (i12 == 122) {
                    return processBacksolidus_z();
                }
                if (i12 == 65) {
                    return processBacksolidus_A();
                }
                if (i12 == 66) {
                    return processBacksolidus_B();
                }
                break;
            case 11:
                return processCaret();
            case 12:
                return processDollar();
            case 14:
                return processLookahead();
            case 15:
                return processNegativelookahead();
            case 16:
                return processLookbehind();
            case 17:
                return processNegativelookbehind();
            case 21:
                next();
                return Token.createEmpty();
        }
        Token atom = parseAtom();
        int i13 = read();
        if (i13 != 0) {
            if (i13 == 3) {
                return processStar(atom);
            }
            if (i13 == 4) {
                return processPlus(atom);
            }
            if (i13 == 5) {
                return processQuestion(atom);
            }
        } else if (this.chardata == 123 && (i10 = this.offset) < this.regexlen) {
            int i14 = i10 + 1;
            char cCharAt = this.regex.charAt(i10);
            if (cCharAt < '0' || cCharAt > '9') {
                throw ex("parser.quantifier.1", this.offset);
            }
            int i15 = cCharAt - '0';
            while (i14 < this.regexlen) {
                int i16 = i14 + 1;
                cCharAt = this.regex.charAt(i14);
                if (cCharAt < '0' || cCharAt > '9') {
                    i14 = i16;
                    break;
                }
                i15 = ((i15 * 10) + cCharAt) - 48;
                if (i15 < 0) {
                    throw ex("parser.quantifier.5", this.offset);
                }
                i14 = i16;
            }
            if (cCharAt != ',') {
                i11 = i15;
            } else {
                if (i14 >= this.regexlen) {
                    throw ex("parser.quantifier.3", this.offset);
                }
                int i17 = i14 + 1;
                cCharAt = this.regex.charAt(i14);
                if (cCharAt < '0' || cCharAt > '9') {
                    i14 = i17;
                    i11 = -1;
                } else {
                    int i18 = cCharAt - '0';
                    while (i17 < this.regexlen) {
                        int i19 = i17 + 1;
                        cCharAt = this.regex.charAt(i17);
                        if (cCharAt < '0' || cCharAt > '9') {
                            i17 = i19;
                            break;
                        }
                        i18 = ((i18 * 10) + cCharAt) - 48;
                        if (i18 < 0) {
                            throw ex("parser.quantifier.5", this.offset);
                        }
                        i17 = i19;
                    }
                    if (i15 > i18) {
                        throw ex("parser.quantifier.4", this.offset);
                    }
                    i11 = i18;
                    i14 = i17;
                }
            }
            if (cCharAt != '}') {
                throw ex("parser.quantifier.2", this.offset);
            }
            if (checkQuestion(i14)) {
                closureTokenCreateClosure = Token.createNGClosure(atom);
                this.offset = i14 + 1;
            } else {
                closureTokenCreateClosure = Token.createClosure(atom);
                this.offset = i14;
            }
            closureTokenCreateClosure.setMin(i15);
            closureTokenCreateClosure.setMax(i11);
            next();
            return closureTokenCreateClosure;
        }
        return atom;
    }

    public Token parseRegex() throws ParseException {
        Token term = parseTerm();
        Token.UnionToken unionTokenCreateUnion = null;
        while (read() == 2) {
            next();
            if (unionTokenCreateUnion == null) {
                unionTokenCreateUnion = Token.createUnion();
                unionTokenCreateUnion.addChild(term);
                term = unionTokenCreateUnion;
            }
            term.addChild(parseTerm());
        }
        return term;
    }

    public RangeToken parseSetOperations() throws ParseException {
        RangeToken characterClass = parseCharacterClass(false);
        while (true) {
            int i10 = read();
            if (i10 == 7) {
                next();
                return characterClass;
            }
            int i11 = this.chardata;
            if ((i10 != 0 || (i11 != 45 && i11 != 38)) && i10 != 4) {
                throw ex("parser.ope.2", this.offset - 1);
            }
            next();
            if (read() != 9) {
                throw ex("parser.ope.1", this.offset - 1);
            }
            RangeToken characterClass2 = parseCharacterClass(false);
            if (i10 == 4) {
                characterClass.mergeRanges(characterClass2);
            } else if (i11 == 45) {
                characterClass.subtractRanges(characterClass2);
            } else {
                if (i11 != 38) {
                    throw new RuntimeException("ASSERT");
                }
                characterClass.intersectRanges(characterClass2);
            }
        }
    }

    public Token parseTerm() throws ParseException {
        int i10 = read();
        if (i10 == 2 || i10 == 7 || i10 == 1) {
            return Token.createEmpty();
        }
        Token factor = parseFactor();
        Token.UnionToken unionTokenCreateConcat = null;
        while (true) {
            int i11 = read();
            if (i11 == 2 || i11 == 7 || i11 == 1) {
                break;
            }
            if (unionTokenCreateConcat == null) {
                unionTokenCreateConcat = Token.createConcat();
                unionTokenCreateConcat.addChild(factor);
                factor = unionTokenCreateConcat;
            }
            unionTokenCreateConcat.addChild(parseFactor());
        }
        return factor;
    }

    public Token processBackreference() throws ParseException {
        int i10 = this.chardata - 48;
        Token.StringToken stringTokenCreateBackReference = Token.createBackReference(i10);
        this.hasBackReferences = true;
        if (this.references == null) {
            this.references = new Vector();
        }
        this.references.addElement(new ReferencePosition(i10, this.offset - 2));
        next();
        return stringTokenCreateBackReference;
    }

    public Token processBacksolidus_A() throws ParseException {
        next();
        return Token.token_stringbeginning;
    }

    public Token processBacksolidus_B() throws ParseException {
        next();
        return Token.token_not_wordedge;
    }

    public Token processBacksolidus_C() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    public Token processBacksolidus_I() throws ParseException {
        throw ex("parser.process.1", this.offset);
    }

    public Token processBacksolidus_X() throws ParseException {
        next();
        return Token.getCombiningCharacterSequence();
    }

    public Token processBacksolidus_Z() throws ParseException {
        next();
        return Token.token_stringend2;
    }

    public Token processBacksolidus_b() throws ParseException {
        next();
        return Token.token_wordedge;
    }

    public Token processBacksolidus_c() throws ParseException {
        int i10 = this.offset;
        if (i10 < this.regexlen) {
            String str = this.regex;
            this.offset = i10 + 1;
            char cCharAt = str.charAt(i10);
            if ((65504 & cCharAt) == 64) {
                next();
                return Token.createChar(cCharAt - '@');
            }
        }
        throw ex("parser.atom.1", this.offset - 1);
    }

    public Token processBacksolidus_g() throws ParseException {
        next();
        return Token.getGraphemePattern();
    }

    public Token processBacksolidus_gt() throws ParseException {
        next();
        return Token.token_wordend;
    }

    public Token processBacksolidus_i() throws ParseException {
        Token.CharToken charTokenCreateChar = Token.createChar(105);
        next();
        return charTokenCreateChar;
    }

    public Token processBacksolidus_lt() throws ParseException {
        next();
        return Token.token_wordbeginning;
    }

    public RangeToken processBacksolidus_pP(int i10) throws ParseException {
        next();
        if (read() != 0 || this.chardata != 123) {
            throw ex("parser.atom.2", this.offset - 1);
        }
        boolean z10 = i10 == 112;
        int i11 = this.offset;
        int iIndexOf = this.regex.indexOf(125, i11);
        if (iIndexOf < 0) {
            throw ex("parser.atom.3", this.offset);
        }
        String strSubstring = this.regex.substring(i11, iIndexOf);
        this.offset = iIndexOf + 1;
        return Token.getRange(strSubstring, z10, isSet(512));
    }

    public Token processBacksolidus_z() throws ParseException {
        next();
        return Token.token_stringend;
    }

    public int processCIinCharacterClass(RangeToken rangeToken, int i10) {
        return decodeEscaped();
    }

    public Token processCaret() throws ParseException {
        next();
        return Token.token_linebeginning;
    }

    public Token processCondition() throws ParseException {
        Token token;
        int i10;
        int i11 = this.offset;
        if (i11 + 1 >= this.regexlen) {
            throw ex("parser.factor.4", i11);
        }
        char cCharAt = this.regex.charAt(i11);
        Token child = null;
        if ('1' > cCharAt || cCharAt > '9') {
            if (cCharAt == '?') {
                this.offset--;
            }
            next();
            Token factor = parseFactor();
            int i12 = factor.type;
            if (i12 != 8) {
                switch (i12) {
                    case 20:
                    case 21:
                    case 22:
                    case 23:
                        break;
                    default:
                        throw ex("parser.factor.5", this.offset);
                }
            } else if (read() != 7) {
                throw ex("parser.factor.1", this.offset - 1);
            }
            token = factor;
            i10 = -1;
        } else {
            i10 = cCharAt - '0';
            this.hasBackReferences = true;
            if (this.references == null) {
                this.references = new Vector();
            }
            this.references.addElement(new ReferencePosition(i10, this.offset));
            int i13 = this.offset + 1;
            this.offset = i13;
            if (this.regex.charAt(i13) != ')') {
                throw ex("parser.factor.1", this.offset);
            }
            this.offset++;
            token = null;
        }
        next();
        Token regex = parseRegex();
        if (regex.type == 2) {
            if (regex.size() != 2) {
                throw ex("parser.factor.6", this.offset);
            }
            child = regex.getChild(1);
            regex = regex.getChild(0);
        }
        if (read() != 7) {
            throw ex("parser.factor.1", this.offset - 1);
        }
        next();
        return Token.createCondition(i10, token, regex, child);
    }

    public Token processDollar() throws ParseException {
        next();
        return Token.token_lineend;
    }

    public Token processIndependent() throws ParseException {
        next();
        Token.ParenToken parenTokenCreateLook = Token.createLook(24, parseRegex());
        if (read() != 7) {
            throw ex("parser.factor.1", this.offset - 1);
        }
        next();
        return parenTokenCreateLook;
    }

    public Token processLookahead() throws ParseException {
        next();
        Token.ParenToken parenTokenCreateLook = Token.createLook(20, parseRegex());
        if (read() != 7) {
            throw ex("parser.factor.1", this.offset - 1);
        }
        next();
        return parenTokenCreateLook;
    }

    public Token processLookbehind() throws ParseException {
        next();
        Token.ParenToken parenTokenCreateLook = Token.createLook(22, parseRegex());
        if (read() != 7) {
            throw ex("parser.factor.1", this.offset - 1);
        }
        next();
        return parenTokenCreateLook;
    }

    public Token processModifiers() throws ParseException {
        int optionValue;
        int optionValue2;
        int i10 = 0;
        byte bCharAt = -1;
        int i11 = 0;
        while (true) {
            int i12 = this.offset;
            if (i12 >= this.regexlen || (optionValue2 = REUtil.getOptionValue((bCharAt = this.regex.charAt(i12)))) == 0) {
                break;
            }
            i11 |= optionValue2;
            this.offset++;
        }
        int i13 = this.offset;
        if (i13 >= this.regexlen) {
            throw ex("parser.factor.2", i13 - 1);
        }
        if (bCharAt == 45) {
            this.offset = i13 + 1;
            while (true) {
                int i14 = this.offset;
                if (i14 >= this.regexlen || (optionValue = REUtil.getOptionValue((bCharAt = this.regex.charAt(i14)))) == 0) {
                    break;
                }
                i10 |= optionValue;
                this.offset++;
            }
            int i15 = this.offset;
            if (i15 >= this.regexlen) {
                throw ex("parser.factor.2", i15 - 1);
            }
        }
        if (bCharAt != 58) {
            if (bCharAt != 41) {
                throw ex("parser.factor.3", this.offset);
            }
            this.offset++;
            next();
            return Token.createModifierGroup(parseRegex(), i11, i10);
        }
        this.offset++;
        next();
        Token.ModifierToken modifierTokenCreateModifierGroup = Token.createModifierGroup(parseRegex(), i11, i10);
        if (read() != 7) {
            throw ex("parser.factor.1", this.offset - 1);
        }
        next();
        return modifierTokenCreateModifierGroup;
    }

    public Token processNegativelookahead() throws ParseException {
        next();
        Token.ParenToken parenTokenCreateLook = Token.createLook(21, parseRegex());
        if (read() != 7) {
            throw ex("parser.factor.1", this.offset - 1);
        }
        next();
        return parenTokenCreateLook;
    }

    public Token processNegativelookbehind() throws ParseException {
        next();
        Token.ParenToken parenTokenCreateLook = Token.createLook(23, parseRegex());
        if (read() != 7) {
            throw ex("parser.factor.1", this.offset - 1);
        }
        next();
        return parenTokenCreateLook;
    }

    public Token processParen() throws ParseException {
        next();
        int i10 = this.parennumber;
        this.parennumber = i10 + 1;
        Token.ParenToken parenTokenCreateParen = Token.createParen(parseRegex(), i10);
        if (read() != 7) {
            throw ex("parser.factor.1", this.offset - 1);
        }
        next();
        return parenTokenCreateParen;
    }

    public Token processParen2() throws ParseException {
        next();
        Token.ParenToken parenTokenCreateParen = Token.createParen(parseRegex(), 0);
        if (read() != 7) {
            throw ex("parser.factor.1", this.offset - 1);
        }
        next();
        return parenTokenCreateParen;
    }

    public Token processPlus(Token token) throws ParseException {
        next();
        if (read() != 5) {
            return Token.createConcat(token, Token.createClosure(token));
        }
        next();
        return Token.createConcat(token, Token.createNGClosure(token));
    }

    public Token processQuestion(Token token) throws ParseException {
        next();
        Token.UnionToken unionTokenCreateUnion = Token.createUnion();
        if (read() != 5) {
            unionTokenCreateUnion.addChild(token);
            unionTokenCreateUnion.addChild(Token.createEmpty());
            return unionTokenCreateUnion;
        }
        next();
        unionTokenCreateUnion.addChild(Token.createEmpty());
        unionTokenCreateUnion.addChild(token);
        return unionTokenCreateUnion;
    }

    public Token processStar(Token token) throws ParseException {
        next();
        if (read() != 5) {
            return Token.createClosure(token);
        }
        next();
        return Token.createNGClosure(token);
    }

    public final int read() {
        return this.nexttoken;
    }

    public final void setContext(int i10) {
        this.context = i10;
    }

    public void setLocale(Locale locale) {
        try {
            this.resources = ResourceBundle.getBundle(getClass().getPackage().getName() + ".message", locale);
        } catch (MissingResourceException e10) {
            throw new RuntimeException("Installation Problem???  Couldn't load messages: " + e10.getMessage());
        }
    }
}
