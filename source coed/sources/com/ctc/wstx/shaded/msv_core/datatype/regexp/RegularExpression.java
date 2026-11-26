package com.ctc.wstx.shaded.msv_core.datatype.regexp;

import androidx.appcompat.view.menu.r;
import java.io.Serializable;
import java.text.CharacterIterator;

/* JADX INFO: loaded from: classes.dex */
class RegularExpression implements Serializable {
    static final int CARRIAGE_RETURN = 13;
    static final boolean DEBUG = false;
    static final int EXTENDED_COMMENT = 16;
    static final int IGNORE_CASE = 2;
    static final int LINE_FEED = 10;
    static final int LINE_SEPARATOR = 8232;
    static final int MULTIPLE_LINES = 8;
    static final int PARAGRAPH_SEPARATOR = 8233;
    static final int PROHIBIT_FIXED_STRING_OPTIMIZATION = 256;
    static final int PROHIBIT_HEAD_CHARACTER_OPTIMIZATION = 128;
    static final int SINGLE_LINE = 4;
    static final int SPECIAL_COMMA = 1024;
    static final int UNICODE_WORD_BOUNDARY = 64;
    static final int USE_UNICODE_CATEGORY = 32;
    private static final int WT_IGNORE = 0;
    private static final int WT_LETTER = 1;
    private static final int WT_OTHER = 2;
    static final int XMLSCHEMA_MODE = 512;
    transient Context context;
    transient RangeToken firstChar;
    transient String fixedString;
    transient boolean fixedStringOnly;
    transient int fixedStringOptions;
    transient BMPattern fixedStringTable;
    boolean hasBackReferences;
    transient int minlength;
    int nofparen;
    transient int numberOfClosures;
    transient Op operations;
    int options;
    String regex;
    Token tokentree;

    public static final class Context {
        char[] charTarget;
        CharacterIterator ciTarget;
        boolean inuse = false;
        int length;
        int limit;
        Match match;
        int[] offsets;
        int start;
        String strTarget;

        private void resetCommon(int i10) {
            this.length = this.limit - this.start;
            this.inuse = true;
            this.match = null;
            int[] iArr = this.offsets;
            if (iArr == null || iArr.length != i10) {
                this.offsets = new int[i10];
            }
            for (int i11 = 0; i11 < i10; i11++) {
                this.offsets[i11] = -1;
            }
        }

        public void reset(String str, int i10, int i11, int i12) {
            this.strTarget = str;
            this.start = i10;
            this.limit = i11;
            resetCommon(i12);
        }

        public void reset(CharacterIterator characterIterator, int i10, int i11, int i12) {
            this.ciTarget = characterIterator;
            this.start = i10;
            this.limit = i11;
            resetCommon(i12);
        }

        public void reset(char[] cArr, int i10, int i11, int i12) {
            this.charTarget = cArr;
            this.start = i10;
            this.limit = i11;
            resetCommon(i12);
        }
    }

    public RegularExpression(String str) throws ParseException {
        this.hasBackReferences = false;
        this.operations = null;
        this.context = null;
        this.firstChar = null;
        this.fixedString = null;
        this.fixedStringTable = null;
        this.fixedStringOnly = false;
        setPattern(str, (String) null);
    }

    public RegularExpression(String str, Token token, int i10, boolean z10, int i11) {
        this.operations = null;
        this.context = null;
        this.firstChar = null;
        this.fixedString = null;
        this.fixedStringTable = null;
        this.fixedStringOnly = false;
        this.regex = str;
        this.tokentree = token;
        this.nofparen = i10;
        this.options = i11;
        this.hasBackReferences = z10;
    }

    public RegularExpression(String str, String str2) throws ParseException {
        this.hasBackReferences = false;
        this.operations = null;
        this.context = null;
        this.firstChar = null;
        this.fixedString = null;
        this.fixedStringTable = null;
        this.fixedStringOnly = false;
        setPattern(str, str2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v0, types: [com.ctc.wstx.shaded.msv_core.datatype.regexp.Op, com.ctc.wstx.shaded.msv_core.datatype.regexp.Op$ChildOp] */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v2, types: [com.ctc.wstx.shaded.msv_core.datatype.regexp.Op] */
    /* JADX WARN: Type inference failed for: r7v3, types: [com.ctc.wstx.shaded.msv_core.datatype.regexp.Op] */
    /* JADX WARN: Type inference failed for: r7v4, types: [com.ctc.wstx.shaded.msv_core.datatype.regexp.Op] */
    /* JADX WARN: Type inference failed for: r7v5 */
    /* JADX WARN: Type inference failed for: r7v6, types: [com.ctc.wstx.shaded.msv_core.datatype.regexp.Op] */
    /* JADX WARN: Type inference failed for: r7v8 */
    /* JADX WARN: Type inference failed for: r9v0, types: [com.ctc.wstx.shaded.msv_core.datatype.regexp.RegularExpression] */
    private Op compile(Token token, Op op, boolean z10) {
        Op.ChildOp childOpCreateClosure;
        ?? Compile;
        int i10 = token.type;
        int i11 = 0;
        switch (i10) {
            case 0:
                Op.CharOp charOpCreateChar = Op.createChar(token.getChar());
                charOpCreateChar.next = op;
                return charOpCreateChar;
            case 1:
                if (z10) {
                    while (i11 < token.size()) {
                        op = compile(token.getChild(i11), op, true);
                        i11++;
                    }
                    return op;
                }
                for (int size = token.size() - 1; size >= 0; size--) {
                    op = compile(token.getChild(size), op, false);
                }
                return op;
            case 2:
                Op.UnionOp unionOpCreateUnion = Op.createUnion(token.size());
                while (i11 < token.size()) {
                    unionOpCreateUnion.addElement(compile(token.getChild(i11), op, z10));
                    i11++;
                }
                return unionOpCreateUnion;
            case 3:
            case 9:
                Token child = token.getChild(0);
                int min = token.getMin();
                int max = token.getMax();
                if (min >= 0 && min == max) {
                    while (i11 < min) {
                        op = compile(child, op, z10);
                        i11++;
                    }
                    return op;
                }
                if (min > 0 && max > 0) {
                    max -= min;
                }
                if (max > 0) {
                    Compile = op;
                    int i12 = 0;
                    while (i12 < max) {
                        Op.ChildOp childOpCreateQuestion = Op.createQuestion(token.type == 9);
                        childOpCreateQuestion.next = op;
                        childOpCreateQuestion.setChild(compile(child, Compile, z10));
                        i12++;
                        Compile = childOpCreateQuestion;
                    }
                } else {
                    if (token.type == 9) {
                        childOpCreateClosure = Op.createNonGreedyClosure();
                    } else if (child.getMinLength() == 0) {
                        int i13 = this.numberOfClosures;
                        this.numberOfClosures = i13 + 1;
                        childOpCreateClosure = Op.createClosure(i13);
                    } else {
                        childOpCreateClosure = Op.createClosure(-1);
                    }
                    Compile = childOpCreateClosure;
                    Compile.next = op;
                    Compile.setChild(compile(child, Compile, z10));
                }
                if (min > 0) {
                    while (i11 < min) {
                        Compile = compile(child, Compile, z10);
                        i11++;
                    }
                }
                return Compile;
            case 4:
            case 5:
                Op.RangeOp rangeOpCreateRange = Op.createRange(token);
                rangeOpCreateRange.next = op;
                return rangeOpCreateRange;
            case 6:
                if (token.getParenNumber() == 0) {
                    return compile(token.getChild(0), op, z10);
                }
                if (z10) {
                    return Op.createCapture(-token.getParenNumber(), compile(token.getChild(0), Op.createCapture(token.getParenNumber(), op), z10));
                }
                return Op.createCapture(token.getParenNumber(), compile(token.getChild(0), Op.createCapture(-token.getParenNumber(), op), z10));
            case 7:
                return op;
            case 8:
                Op.CharOp charOpCreateAnchor = Op.createAnchor(token.getChar());
                charOpCreateAnchor.next = op;
                return charOpCreateAnchor;
            case 10:
                Op.StringOp stringOpCreateString = Op.createString(token.getString());
                stringOpCreateString.next = op;
                return stringOpCreateString;
            case 11:
                Op opCreateDot = Op.createDot();
                opCreateDot.next = op;
                return opCreateDot;
            case 12:
                Op.CharOp charOpCreateBackReference = Op.createBackReference(token.getReferenceNumber());
                charOpCreateBackReference.next = op;
                return charOpCreateBackReference;
            default:
                switch (i10) {
                    case 20:
                        return Op.createLook(20, op, compile(token.getChild(0), null, false));
                    case 21:
                        return Op.createLook(21, op, compile(token.getChild(0), null, false));
                    case 22:
                        return Op.createLook(22, op, compile(token.getChild(0), null, true));
                    case 23:
                        return Op.createLook(23, op, compile(token.getChild(0), null, true));
                    case 24:
                        return Op.createIndependent(op, compile(token.getChild(0), null, z10));
                    case 25:
                        Op opCompile = compile(token.getChild(0), null, z10);
                        Token.ModifierToken modifierToken = (Token.ModifierToken) token;
                        return Op.createModifier(op, opCompile, modifierToken.getOptions(), modifierToken.getOptionsMask());
                    case 26:
                        Token.ConditionToken conditionToken = (Token.ConditionToken) token;
                        int i14 = conditionToken.refNumber;
                        Token token2 = conditionToken.condition;
                        Op opCompile2 = token2 == null ? null : compile(token2, null, z10);
                        Op opCompile3 = compile(conditionToken.yes, op, z10);
                        Token token3 = conditionToken.no;
                        return Op.createCondition(op, i14, opCompile2, opCompile3, token3 != null ? compile(token3, op, z10) : null);
                    default:
                        throw new RuntimeException("Unknown token type: " + token.type);
                }
        }
    }

    private synchronized void compile(Token token) {
        if (this.operations != null) {
            return;
        }
        this.numberOfClosures = 0;
        this.operations = compile(token, null, false);
    }

    private static final int getPreviousWordType(String str, int i10, int i11, int i12, int i13) {
        int i14 = i12 - 1;
        int wordType = getWordType(str, i10, i11, i14, i13);
        while (wordType == 0) {
            i14--;
            wordType = getWordType(str, i10, i11, i14, i13);
        }
        return wordType;
    }

    private static final int getPreviousWordType(CharacterIterator characterIterator, int i10, int i11, int i12, int i13) {
        int i14 = i12 - 1;
        int wordType = getWordType(characterIterator, i10, i11, i14, i13);
        while (wordType == 0) {
            i14--;
            wordType = getWordType(characterIterator, i10, i11, i14, i13);
        }
        return wordType;
    }

    private static final int getPreviousWordType(char[] cArr, int i10, int i11, int i12, int i13) {
        int i14 = i12 - 1;
        int wordType = getWordType(cArr, i10, i11, i14, i13);
        while (wordType == 0) {
            i14--;
            wordType = getWordType(cArr, i10, i11, i14, i13);
        }
        return wordType;
    }

    private static final int getWordType(String str, int i10, int i11, int i12, int i13) {
        if (i12 < i10 || i12 >= i11) {
            return 2;
        }
        return getWordType0(str.charAt(i12), i13);
    }

    private static final int getWordType(CharacterIterator characterIterator, int i10, int i11, int i12, int i13) {
        if (i12 < i10 || i12 >= i11) {
            return 2;
        }
        return getWordType0(characterIterator.setIndex(i12), i13);
    }

    private static final int getWordType(char[] cArr, int i10, int i11, int i12, int i13) {
        if (i12 < i10 || i12 >= i11) {
            return 2;
        }
        return getWordType0(cArr[i12], i13);
    }

    private static final int getWordType0(char c10, int i10) {
        if (!isSet(i10, 64)) {
            if (isSet(i10, 32)) {
                return Token.getRange("IsWord", true).match(c10) ? 1 : 2;
            }
            return isWordChar(c10) ? 1 : 2;
        }
        int type = Character.getType(c10);
        if (type == 15) {
            switch (c10) {
                case '\t':
                case '\n':
                case 11:
                case '\f':
                case '\r':
                    return 2;
                default:
                    return 0;
            }
        }
        if (type != 16) {
            switch (type) {
                case 1:
                case 2:
                case 3:
                case 4:
                case 5:
                case 8:
                case 9:
                case 10:
                case 11:
                    return 1;
                case 6:
                case 7:
                    break;
                default:
                    return 2;
            }
        }
        return 0;
    }

    private static final boolean isEOLChar(int i10) {
        return i10 == 10 || i10 == 13 || i10 == LINE_SEPARATOR || i10 == PARAGRAPH_SEPARATOR;
    }

    private static final boolean isSet(int i10, int i11) {
        return (i10 & i11) == i11;
    }

    private static final boolean isWordChar(int i10) {
        if (i10 == 95) {
            return true;
        }
        if (i10 < 48 || i10 > 122) {
            return false;
        }
        if (i10 <= 57) {
            return true;
        }
        if (i10 < 65) {
            return false;
        }
        return i10 <= 90 || i10 >= 97;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:47:0x009a  */
    private int matchCharArray(Context context, Op op, int i10, int i11, int i12) {
        Context context2;
        int i13;
        int i14;
        int iComposeFromSurrogates;
        int iComposeFromSurrogates2;
        int i15;
        int i16;
        Context context3;
        int i17;
        int i18;
        Context context4;
        int i19;
        int i20;
        Op op2;
        int iComposeFromSurrogates3;
        int iComposeFromSurrogates4;
        int i21;
        int i22;
        int i23;
        int i24;
        int i25;
        int wordType;
        int wordType2;
        int i26;
        char[] cArr = context.charTarget;
        int iMatchCharArray = i10;
        while (op != null) {
            int i27 = context.limit;
            if (iMatchCharArray <= i27 && iMatchCharArray >= context.start) {
                int i28 = op.type;
                if (i28 == 0) {
                    context2 = context;
                    i13 = i11;
                    i14 = i12;
                    if (i13 <= 0) {
                        int i29 = iMatchCharArray - 1;
                        if (i29 < i27 && i29 >= 0) {
                            char c10 = cArr[i29];
                            if (!isSet(i14, 4)) {
                                if (REUtil.isLowSurrogate(c10) && iMatchCharArray - 2 >= 0) {
                                    iComposeFromSurrogates = c10;
                                    iComposeFromSurrogates = c10;
                                    i29 = iMatchCharArray - 2;
                                    iComposeFromSurrogates = REUtil.composeFromSurrogates(cArr[i29], c10);
                                }
                                iComposeFromSurrogates = c10;
                                iComposeFromSurrogates = c10;
                                iComposeFromSurrogates = c10;
                                if (!isEOLChar(iComposeFromSurrogates)) {
                                    return -1;
                                }
                            } else if (REUtil.isLowSurrogate(c10) && iMatchCharArray - 2 >= 0) {
                                i29 = iMatchCharArray - 2;
                            }
                            iMatchCharArray = i29;
                        }
                    } else {
                        if (iMatchCharArray >= i27) {
                            return -1;
                        }
                        char c11 = cArr[iMatchCharArray];
                        if (!isSet(i14, 4)) {
                            if (REUtil.isHighSurrogate(c11) && (i15 = iMatchCharArray + 1) < context2.limit) {
                                iComposeFromSurrogates2 = c11;
                                iComposeFromSurrogates2 = c11;
                                iMatchCharArray = i15;
                                iComposeFromSurrogates2 = REUtil.composeFromSurrogates(c11, cArr[i15]);
                            }
                            iComposeFromSurrogates2 = c11;
                            iComposeFromSurrogates2 = c11;
                            iComposeFromSurrogates2 = c11;
                            if (isEOLChar(iComposeFromSurrogates2)) {
                                return -1;
                            }
                        } else if (REUtil.isHighSurrogate(c11) && (i16 = iMatchCharArray + 1) < context2.limit) {
                            iMatchCharArray = i16;
                        }
                        iMatchCharArray++;
                    }
                    op = op.next;
                } else if (i28 == 1) {
                    context2 = context;
                    i13 = i11;
                    i14 = i12;
                    if (isSet(i14, 2)) {
                        int data = op.getData();
                        if (i13 > 0) {
                            if (iMatchCharArray >= context2.limit || !matchIgnoreCase(data, cArr[iMatchCharArray])) {
                                return -1;
                            }
                            iMatchCharArray++;
                        } else {
                            iMatchCharArray--;
                            if (iMatchCharArray >= context2.limit || iMatchCharArray < 0 || !matchIgnoreCase(data, cArr[iMatchCharArray])) {
                                return -1;
                            }
                        }
                    } else {
                        int data2 = op.getData();
                        if (i13 > 0) {
                            if (iMatchCharArray >= context2.limit || data2 != cArr[iMatchCharArray]) {
                                return -1;
                            }
                            iMatchCharArray++;
                        } else {
                            iMatchCharArray--;
                            if (iMatchCharArray >= context2.limit || iMatchCharArray < 0 || data2 != cArr[iMatchCharArray]) {
                                return -1;
                            }
                        }
                    }
                    op = op.next;
                } else if (i28 != 15) {
                    if (i28 != 16) {
                        switch (i28) {
                            case 3:
                            case 4:
                                context3 = context;
                                i17 = i11;
                                i18 = i12;
                                if (i17 <= 0) {
                                    int i30 = iMatchCharArray - 1;
                                    if (i30 >= i27 || i30 < 0) {
                                        return -1;
                                    }
                                    char c12 = cArr[i30];
                                    if (REUtil.isLowSurrogate(c12) && iMatchCharArray - 2 >= 0) {
                                        iComposeFromSurrogates3 = c12;
                                        iComposeFromSurrogates3 = c12;
                                        i30 = iMatchCharArray - 2;
                                        iComposeFromSurrogates3 = REUtil.composeFromSurrogates(cArr[i30], c12);
                                    }
                                    iComposeFromSurrogates3 = c12;
                                    iComposeFromSurrogates3 = c12;
                                    iComposeFromSurrogates3 = c12;
                                    RangeToken token = op.getToken();
                                    if (isSet(i18, 2)) {
                                        RangeToken caseInsensitiveToken = token.getCaseInsensitiveToken();
                                        if (!caseInsensitiveToken.match(iComposeFromSurrogates3)) {
                                            if (iComposeFromSurrogates3 >= 65536) {
                                                return -1;
                                            }
                                            char upperCase = Character.toUpperCase((char) iComposeFromSurrogates3);
                                            if (!caseInsensitiveToken.match(upperCase) && !caseInsensitiveToken.match(Character.toLowerCase(upperCase))) {
                                                return -1;
                                            }
                                        }
                                    } else if (!token.match(iComposeFromSurrogates3)) {
                                        return -1;
                                    }
                                    iMatchCharArray = i30;
                                } else {
                                    if (iMatchCharArray >= i27) {
                                        return -1;
                                    }
                                    char c13 = cArr[iMatchCharArray];
                                    if (REUtil.isHighSurrogate(c13) && (i21 = iMatchCharArray + 1) < context3.limit) {
                                        iComposeFromSurrogates4 = c13;
                                        iComposeFromSurrogates4 = c13;
                                        iMatchCharArray = i21;
                                        iComposeFromSurrogates4 = REUtil.composeFromSurrogates(c13, cArr[i21]);
                                    }
                                    iComposeFromSurrogates4 = c13;
                                    iComposeFromSurrogates4 = c13;
                                    iComposeFromSurrogates4 = c13;
                                    RangeToken token2 = op.getToken();
                                    if (isSet(i18, 2)) {
                                        RangeToken caseInsensitiveToken2 = token2.getCaseInsensitiveToken();
                                        if (!caseInsensitiveToken2.match(iComposeFromSurrogates4)) {
                                            if (iComposeFromSurrogates4 >= 65536) {
                                                return -1;
                                            }
                                            char upperCase2 = Character.toUpperCase((char) iComposeFromSurrogates4);
                                            if (!caseInsensitiveToken2.match(upperCase2) && !caseInsensitiveToken2.match(Character.toLowerCase(upperCase2))) {
                                                return -1;
                                            }
                                        }
                                    } else if (!token2.match(iComposeFromSurrogates4)) {
                                        return -1;
                                    }
                                    iMatchCharArray++;
                                }
                                op = op.next;
                                break;
                            case 5:
                                context3 = context;
                                i17 = i11;
                                i18 = i12;
                                int data3 = op.getData();
                                if (data3 != 36) {
                                    if (data3 != 60) {
                                        if (data3 != 62) {
                                            if (data3 == 90) {
                                                int i31 = context3.limit;
                                                if (iMatchCharArray != i31 && (((i25 = iMatchCharArray + 1) != i31 || !isEOLChar(cArr[iMatchCharArray])) && (iMatchCharArray + 2 != context3.limit || cArr[iMatchCharArray] != '\r' || cArr[i25] != '\n'))) {
                                                    return -1;
                                                }
                                            } else if (data3 != 94) {
                                                if (data3 != 98) {
                                                    if (data3 != 122) {
                                                        switch (data3) {
                                                            case 64:
                                                                int i32 = context3.start;
                                                                if (iMatchCharArray != i32 && (iMatchCharArray <= i32 || !isEOLChar(cArr[iMatchCharArray - 1]))) {
                                                                    return -1;
                                                                }
                                                                break;
                                                            case 65:
                                                                if (iMatchCharArray != context3.start) {
                                                                    return -1;
                                                                }
                                                                break;
                                                            case 66:
                                                                if (context3.length != 0 && (wordType2 = getWordType(cArr, context3.start, context3.limit, iMatchCharArray, i18)) != 0 && wordType2 != getPreviousWordType(cArr, context3.start, context3.limit, iMatchCharArray, i18)) {
                                                                    return -1;
                                                                }
                                                                break;
                                                        }
                                                    } else if (iMatchCharArray != context3.limit) {
                                                        return -1;
                                                    }
                                                } else if (context3.length == 0 || (wordType = getWordType(cArr, context3.start, context3.limit, iMatchCharArray, i18)) == 0 || wordType == getPreviousWordType(cArr, context3.start, context3.limit, iMatchCharArray, i18)) {
                                                    return -1;
                                                }
                                            } else if (isSet(i18, 8)) {
                                                int i33 = context3.start;
                                                if (iMatchCharArray != i33 && (iMatchCharArray <= i33 || !isEOLChar(cArr[iMatchCharArray - 1]))) {
                                                    return -1;
                                                }
                                            } else if (iMatchCharArray != context3.start) {
                                                return -1;
                                            }
                                        } else if (context3.length == 0 || iMatchCharArray == (i24 = context3.start) || getWordType(cArr, i24, context3.limit, iMatchCharArray, i18) != 2 || getPreviousWordType(cArr, context3.start, context3.limit, iMatchCharArray, i18) != 1) {
                                            return -1;
                                        }
                                    } else if (context3.length == 0 || iMatchCharArray == (i23 = context3.limit) || getWordType(cArr, context3.start, i23, iMatchCharArray, i18) != 1 || getPreviousWordType(cArr, context3.start, context3.limit, iMatchCharArray, i18) != 2) {
                                        return -1;
                                    }
                                } else if (isSet(i18, 8)) {
                                    int i34 = context3.limit;
                                    if (iMatchCharArray != i34 && (iMatchCharArray >= i34 || !isEOLChar(cArr[iMatchCharArray]))) {
                                        return -1;
                                    }
                                } else {
                                    int i35 = context3.limit;
                                    if (iMatchCharArray != i35 && (((i22 = iMatchCharArray + 1) != i35 || !isEOLChar(cArr[iMatchCharArray])) && (iMatchCharArray + 2 != context3.limit || cArr[iMatchCharArray] != '\r' || cArr[i22] != '\n'))) {
                                        return -1;
                                    }
                                }
                                op = op.next;
                                break;
                            case 6:
                                context3 = context;
                                i17 = i11;
                                i18 = i12;
                                String string = op.getString();
                                int length = string.length();
                                if (isSet(i18, 2)) {
                                    if (i17 > 0) {
                                        if (!regionMatchesIgnoreCase(cArr, iMatchCharArray, context3.limit, string, length)) {
                                            return -1;
                                        }
                                        iMatchCharArray += length;
                                    } else {
                                        iMatchCharArray -= length;
                                        if (!regionMatchesIgnoreCase(cArr, iMatchCharArray, context3.limit, string, length)) {
                                            return -1;
                                        }
                                    }
                                } else if (i17 > 0) {
                                    if (!regionMatches(cArr, iMatchCharArray, context3.limit, string, length)) {
                                        return -1;
                                    }
                                    iMatchCharArray += length;
                                } else {
                                    iMatchCharArray -= length;
                                    if (!regionMatches(cArr, iMatchCharArray, context3.limit, string, length)) {
                                        return -1;
                                    }
                                }
                                op = op.next;
                                break;
                            case 7:
                                context3 = context;
                                i26 = i11;
                                i14 = i12;
                                int data4 = op.getData();
                                if (data4 >= 0) {
                                    int[] iArr = context3.offsets;
                                    int i36 = iArr[data4];
                                    if (i36 >= 0 && i36 == iMatchCharArray) {
                                        iArr[data4] = -1;
                                        op = op.next;
                                        context = context3;
                                        i11 = i26;
                                        i12 = i14;
                                    } else {
                                        iArr[data4] = iMatchCharArray;
                                    }
                                    break;
                                }
                                int iMatchCharArray2 = matchCharArray(context3, op.getChild(), iMatchCharArray, i26, i14);
                                i18 = i14;
                                i17 = i26;
                                if (data4 >= 0) {
                                    context3.offsets[data4] = -1;
                                }
                                if (iMatchCharArray2 >= 0) {
                                    return iMatchCharArray2;
                                }
                                op = op.next;
                                break;
                            case 8:
                            case 10:
                                context3 = context;
                                i26 = i11;
                                i14 = i12;
                                int iMatchCharArray3 = matchCharArray(context3, op.next, iMatchCharArray, i26, i14);
                                if (iMatchCharArray3 >= 0) {
                                    return iMatchCharArray3;
                                }
                                op = op.getChild();
                                context = context3;
                                i11 = i26;
                                i12 = i14;
                                break;
                            case 9:
                                context3 = context;
                                i26 = i11;
                                i14 = i12;
                                int iMatchCharArray4 = matchCharArray(context3, op.getChild(), iMatchCharArray, i26, i14);
                                if (iMatchCharArray4 >= 0) {
                                    return iMatchCharArray4;
                                }
                                op = op.next;
                                context = context3;
                                i11 = i26;
                                i12 = i14;
                                break;
                            case 11:
                                Context context5 = context;
                                int i37 = i11;
                                int i38 = i12;
                                int i39 = 0;
                                while (true) {
                                    if (i39 >= op.size()) {
                                        return -1;
                                    }
                                    int i40 = i37;
                                    int iMatchCharArray5 = matchCharArray(context5, op.elementAt(i39), iMatchCharArray, i40, i38);
                                    if (iMatchCharArray5 >= 0) {
                                        return iMatchCharArray5;
                                    }
                                    i39++;
                                    i37 = i40;
                                }
                                break;
                            default:
                                switch (i28) {
                                    case 20:
                                        context2 = context;
                                        i13 = i11;
                                        i14 = i12;
                                        if (matchCharArray(context2, op.getChild(), iMatchCharArray, 1, i14) < 0) {
                                            return -1;
                                        }
                                        op = op.next;
                                        break;
                                    case 21:
                                        context2 = context;
                                        i13 = i11;
                                        i14 = i12;
                                        if (matchCharArray(context2, op.getChild(), iMatchCharArray, 1, i14) >= 0) {
                                            return -1;
                                        }
                                        op = op.next;
                                        break;
                                    case 22:
                                        context2 = context;
                                        i13 = i11;
                                        i14 = i12;
                                        if (matchCharArray(context2, op.getChild(), iMatchCharArray, -1, i14) < 0) {
                                            return -1;
                                        }
                                        op = op.next;
                                        break;
                                    case 23:
                                        context2 = context;
                                        i13 = i11;
                                        i14 = i12;
                                        if (matchCharArray(context2, op.getChild(), iMatchCharArray, -1, i14) >= 0) {
                                            return -1;
                                        }
                                        op = op.next;
                                        break;
                                    case 24:
                                        context2 = context;
                                        int i41 = i11;
                                        i14 = i12;
                                        iMatchCharArray = matchCharArray(context2, op.getChild(), iMatchCharArray, i41, i14);
                                        i13 = i41;
                                        if (iMatchCharArray < 0) {
                                            return iMatchCharArray;
                                        }
                                        op = op.next;
                                        break;
                                    case 25:
                                        context4 = context;
                                        i19 = i11;
                                        i20 = i12;
                                        iMatchCharArray = matchCharArray(context4, op.getChild(), iMatchCharArray, i19, (op.getData() | i20) & (~op.getData2()));
                                        if (iMatchCharArray < 0) {
                                            return iMatchCharArray;
                                        }
                                        op = op.next;
                                        i12 = i20;
                                        context = context4;
                                        i11 = i19;
                                        break;
                                    case 26:
                                        Op.ConditionOp conditionOp = (Op.ConditionOp) op;
                                        int i42 = conditionOp.refNumber;
                                        if (i42 <= 0) {
                                            context4 = context;
                                            i19 = i11;
                                            int i43 = i12;
                                            i20 = i43;
                                            if (matchCharArray(context4, conditionOp.condition, iMatchCharArray, i19, i43) >= 0) {
                                                op2 = conditionOp.yes;
                                            } else {
                                                op2 = conditionOp.no;
                                                if (op2 == null) {
                                                    op2 = conditionOp.next;
                                                }
                                            }
                                        } else {
                                            if (i42 >= this.nofparen) {
                                                throw new RuntimeException("Internal Error: Reference number must be more than zero: " + conditionOp.refNumber);
                                            }
                                            if (context.match.getBeginning(i42) < 0 || context.match.getEnd(conditionOp.refNumber) < 0) {
                                                context4 = context;
                                                i19 = i11;
                                                i20 = i12;
                                                op2 = conditionOp.no;
                                                if (op2 == null) {
                                                    op2 = conditionOp.next;
                                                }
                                            } else {
                                                context4 = context;
                                                i19 = i11;
                                                i20 = i12;
                                                op2 = conditionOp.yes;
                                            }
                                        }
                                        op = op2;
                                        i12 = i20;
                                        context = context4;
                                        i11 = i19;
                                        break;
                                    default:
                                        throw new RuntimeException("Unknown operation type: " + op.type);
                                }
                                break;
                        }
                    } else {
                        context3 = context;
                        i17 = i11;
                        i18 = i12;
                        int data5 = op.getData();
                        if (data5 <= 0 || data5 >= this.nofparen) {
                            throw new RuntimeException(r.f(data5, "Internal Error: Reference number must be more than zero: "));
                        }
                        if (context3.match.getBeginning(data5) < 0 || context3.match.getEnd(data5) < 0) {
                            return -1;
                        }
                        int beginning = context3.match.getBeginning(data5);
                        int end = context3.match.getEnd(data5) - beginning;
                        if (isSet(i18, 2)) {
                            if (i17 > 0) {
                                if (!regionMatchesIgnoreCase(cArr, iMatchCharArray, context3.limit, beginning, end)) {
                                    return -1;
                                }
                                iMatchCharArray += end;
                            } else {
                                iMatchCharArray -= end;
                                if (!regionMatchesIgnoreCase(cArr, iMatchCharArray, context3.limit, beginning, end)) {
                                    return -1;
                                }
                            }
                        } else if (i17 > 0) {
                            if (!regionMatches(cArr, iMatchCharArray, context3.limit, beginning, end)) {
                                return -1;
                            }
                            iMatchCharArray += end;
                        } else {
                            iMatchCharArray -= end;
                            if (!regionMatches(cArr, iMatchCharArray, context3.limit, beginning, end)) {
                                return -1;
                            }
                        }
                        op = op.next;
                    }
                    context = context3;
                    i11 = i17;
                    i12 = i18;
                } else {
                    context2 = context;
                    int i44 = i11;
                    int i45 = i12;
                    int data6 = op.getData();
                    Match match = context2.match;
                    if (match != null && data6 > 0) {
                        int beginning2 = match.getBeginning(data6);
                        context2.match.setBeginning(data6, iMatchCharArray);
                        int iMatchCharArray6 = matchCharArray(context2, op.next, iMatchCharArray, i44, i45);
                        if (iMatchCharArray6 < 0) {
                            context2.match.setBeginning(data6, beginning2);
                        }
                        return iMatchCharArray6;
                    }
                    i14 = i45;
                    if (match != null && data6 < 0) {
                        int i46 = -data6;
                        int end2 = match.getEnd(i46);
                        context2.match.setEnd(i46, iMatchCharArray);
                        int iMatchCharArray7 = matchCharArray(context2, op.next, iMatchCharArray, i44, i14);
                        if (iMatchCharArray7 < 0) {
                            context2.match.setEnd(i46, end2);
                        }
                        return iMatchCharArray7;
                    }
                    i13 = i44;
                    op = op.next;
                }
                i11 = i13;
                context = context2;
                i12 = i14;
            }
            return -1;
        }
        if (!isSet(i12, 512) || iMatchCharArray == context.limit) {
            return iMatchCharArray;
        }
        return -1;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:47:0x009a  */
    private int matchCharacterIterator(Context context, Op op, int i10, int i11, int i12) {
        Context context2;
        int i13;
        int i14;
        int i15;
        int i16;
        Context context3;
        int i17;
        int i18;
        Context context4;
        int i19;
        int i20;
        Op op2;
        int i21;
        int i22;
        int i23;
        int i24;
        int i25;
        int wordType;
        int wordType2;
        int i26;
        CharacterIterator characterIterator = context.ciTarget;
        int iMatchCharacterIterator = i10;
        while (op != null) {
            int i27 = context.limit;
            if (iMatchCharacterIterator <= i27 && iMatchCharacterIterator >= context.start) {
                int i28 = op.type;
                if (i28 == 0) {
                    context2 = context;
                    i13 = i11;
                    i14 = i12;
                    if (i13 <= 0) {
                        int i29 = iMatchCharacterIterator - 1;
                        if (i29 < i27 && i29 >= 0) {
                            int index = characterIterator.setIndex(i29);
                            if (!isSet(i14, 4)) {
                                if (REUtil.isLowSurrogate(index) && iMatchCharacterIterator - 2 >= 0) {
                                    i29 = iMatchCharacterIterator - 2;
                                    index = REUtil.composeFromSurrogates(characterIterator.setIndex(i29), index);
                                }
                                if (!isEOLChar(index)) {
                                    return -1;
                                }
                            } else if (REUtil.isLowSurrogate(index) && iMatchCharacterIterator - 2 >= 0) {
                                i29 = iMatchCharacterIterator - 2;
                            }
                            iMatchCharacterIterator = i29;
                        }
                    } else {
                        if (iMatchCharacterIterator >= i27) {
                            return -1;
                        }
                        int index2 = characterIterator.setIndex(iMatchCharacterIterator);
                        if (!isSet(i14, 4)) {
                            if (REUtil.isHighSurrogate(index2) && (i15 = iMatchCharacterIterator + 1) < context2.limit) {
                                index2 = REUtil.composeFromSurrogates(index2, characterIterator.setIndex(i15));
                                iMatchCharacterIterator = i15;
                            }
                            if (isEOLChar(index2)) {
                                return -1;
                            }
                        } else if (REUtil.isHighSurrogate(index2) && (i16 = iMatchCharacterIterator + 1) < context2.limit) {
                            iMatchCharacterIterator = i16;
                        }
                        iMatchCharacterIterator++;
                    }
                    op = op.next;
                } else if (i28 == 1) {
                    context2 = context;
                    i13 = i11;
                    i14 = i12;
                    if (isSet(i14, 2)) {
                        int data = op.getData();
                        if (i13 > 0) {
                            if (iMatchCharacterIterator >= context2.limit || !matchIgnoreCase(data, characterIterator.setIndex(iMatchCharacterIterator))) {
                                return -1;
                            }
                            iMatchCharacterIterator++;
                        } else {
                            iMatchCharacterIterator--;
                            if (iMatchCharacterIterator >= context2.limit || iMatchCharacterIterator < 0 || !matchIgnoreCase(data, characterIterator.setIndex(iMatchCharacterIterator))) {
                                return -1;
                            }
                        }
                    } else {
                        int data2 = op.getData();
                        if (i13 > 0) {
                            if (iMatchCharacterIterator >= context2.limit || data2 != characterIterator.setIndex(iMatchCharacterIterator)) {
                                return -1;
                            }
                            iMatchCharacterIterator++;
                        } else {
                            iMatchCharacterIterator--;
                            if (iMatchCharacterIterator >= context2.limit || iMatchCharacterIterator < 0 || data2 != characterIterator.setIndex(iMatchCharacterIterator)) {
                                return -1;
                            }
                        }
                    }
                    op = op.next;
                } else if (i28 != 15) {
                    if (i28 != 16) {
                        switch (i28) {
                            case 3:
                            case 4:
                                context3 = context;
                                i17 = i11;
                                i18 = i12;
                                if (i17 <= 0) {
                                    int i30 = iMatchCharacterIterator - 1;
                                    if (i30 >= i27 || i30 < 0) {
                                        return -1;
                                    }
                                    int index3 = characterIterator.setIndex(i30);
                                    if (REUtil.isLowSurrogate(index3) && iMatchCharacterIterator - 2 >= 0) {
                                        i30 = iMatchCharacterIterator - 2;
                                        index3 = REUtil.composeFromSurrogates(characterIterator.setIndex(i30), index3);
                                    }
                                    RangeToken token = op.getToken();
                                    if (isSet(i18, 2)) {
                                        RangeToken caseInsensitiveToken = token.getCaseInsensitiveToken();
                                        if (!caseInsensitiveToken.match(index3)) {
                                            if (index3 >= 65536) {
                                                return -1;
                                            }
                                            char upperCase = Character.toUpperCase((char) index3);
                                            if (!caseInsensitiveToken.match(upperCase) && !caseInsensitiveToken.match(Character.toLowerCase(upperCase))) {
                                                return -1;
                                            }
                                        }
                                    } else if (!token.match(index3)) {
                                        return -1;
                                    }
                                    iMatchCharacterIterator = i30;
                                } else {
                                    if (iMatchCharacterIterator >= i27) {
                                        return -1;
                                    }
                                    int index4 = characterIterator.setIndex(iMatchCharacterIterator);
                                    if (REUtil.isHighSurrogate(index4) && (i21 = iMatchCharacterIterator + 1) < context3.limit) {
                                        index4 = REUtil.composeFromSurrogates(index4, characterIterator.setIndex(i21));
                                        iMatchCharacterIterator = i21;
                                    }
                                    RangeToken token2 = op.getToken();
                                    if (isSet(i18, 2)) {
                                        RangeToken caseInsensitiveToken2 = token2.getCaseInsensitiveToken();
                                        if (!caseInsensitiveToken2.match(index4)) {
                                            if (index4 >= 65536) {
                                                return -1;
                                            }
                                            char upperCase2 = Character.toUpperCase((char) index4);
                                            if (!caseInsensitiveToken2.match(upperCase2) && !caseInsensitiveToken2.match(Character.toLowerCase(upperCase2))) {
                                                return -1;
                                            }
                                        }
                                    } else if (!token2.match(index4)) {
                                        return -1;
                                    }
                                    iMatchCharacterIterator++;
                                }
                                op = op.next;
                                break;
                            case 5:
                                context3 = context;
                                i17 = i11;
                                i18 = i12;
                                int data3 = op.getData();
                                if (data3 != 36) {
                                    if (data3 != 60) {
                                        if (data3 != 62) {
                                            if (data3 == 90) {
                                                int i31 = context3.limit;
                                                if (iMatchCharacterIterator != i31 && (((i25 = iMatchCharacterIterator + 1) != i31 || !isEOLChar(characterIterator.setIndex(iMatchCharacterIterator))) && (iMatchCharacterIterator + 2 != context3.limit || characterIterator.setIndex(iMatchCharacterIterator) != '\r' || characterIterator.setIndex(i25) != '\n'))) {
                                                    return -1;
                                                }
                                            } else if (data3 != 94) {
                                                if (data3 != 98) {
                                                    if (data3 != 122) {
                                                        switch (data3) {
                                                            case 64:
                                                                int i32 = context3.start;
                                                                if (iMatchCharacterIterator != i32 && (iMatchCharacterIterator <= i32 || !isEOLChar(characterIterator.setIndex(iMatchCharacterIterator - 1)))) {
                                                                    return -1;
                                                                }
                                                                break;
                                                            case 65:
                                                                if (iMatchCharacterIterator != context3.start) {
                                                                    return -1;
                                                                }
                                                                break;
                                                            case 66:
                                                                if (context3.length != 0 && (wordType2 = getWordType(characterIterator, context3.start, context3.limit, iMatchCharacterIterator, i18)) != 0 && wordType2 != getPreviousWordType(characterIterator, context3.start, context3.limit, iMatchCharacterIterator, i18)) {
                                                                    return -1;
                                                                }
                                                                break;
                                                        }
                                                    } else if (iMatchCharacterIterator != context3.limit) {
                                                        return -1;
                                                    }
                                                } else if (context3.length == 0 || (wordType = getWordType(characterIterator, context3.start, context3.limit, iMatchCharacterIterator, i18)) == 0 || wordType == getPreviousWordType(characterIterator, context3.start, context3.limit, iMatchCharacterIterator, i18)) {
                                                    return -1;
                                                }
                                            } else if (isSet(i18, 8)) {
                                                int i33 = context3.start;
                                                if (iMatchCharacterIterator != i33 && (iMatchCharacterIterator <= i33 || !isEOLChar(characterIterator.setIndex(iMatchCharacterIterator - 1)))) {
                                                    return -1;
                                                }
                                            } else if (iMatchCharacterIterator != context3.start) {
                                                return -1;
                                            }
                                        } else if (context3.length == 0 || iMatchCharacterIterator == (i24 = context3.start) || getWordType(characterIterator, i24, context3.limit, iMatchCharacterIterator, i18) != 2 || getPreviousWordType(characterIterator, context3.start, context3.limit, iMatchCharacterIterator, i18) != 1) {
                                            return -1;
                                        }
                                    } else if (context3.length == 0 || iMatchCharacterIterator == (i23 = context3.limit) || getWordType(characterIterator, context3.start, i23, iMatchCharacterIterator, i18) != 1 || getPreviousWordType(characterIterator, context3.start, context3.limit, iMatchCharacterIterator, i18) != 2) {
                                        return -1;
                                    }
                                } else if (isSet(i18, 8)) {
                                    int i34 = context3.limit;
                                    if (iMatchCharacterIterator != i34 && (iMatchCharacterIterator >= i34 || !isEOLChar(characterIterator.setIndex(iMatchCharacterIterator)))) {
                                        return -1;
                                    }
                                } else {
                                    int i35 = context3.limit;
                                    if (iMatchCharacterIterator != i35 && (((i22 = iMatchCharacterIterator + 1) != i35 || !isEOLChar(characterIterator.setIndex(iMatchCharacterIterator))) && (iMatchCharacterIterator + 2 != context3.limit || characterIterator.setIndex(iMatchCharacterIterator) != '\r' || characterIterator.setIndex(i22) != '\n'))) {
                                        return -1;
                                    }
                                }
                                op = op.next;
                                break;
                            case 6:
                                context3 = context;
                                i17 = i11;
                                i18 = i12;
                                String string = op.getString();
                                int length = string.length();
                                if (isSet(i18, 2)) {
                                    if (i17 > 0) {
                                        if (!regionMatchesIgnoreCase(characterIterator, iMatchCharacterIterator, context3.limit, string, length)) {
                                            return -1;
                                        }
                                        iMatchCharacterIterator += length;
                                    } else {
                                        iMatchCharacterIterator -= length;
                                        if (!regionMatchesIgnoreCase(characterIterator, iMatchCharacterIterator, context3.limit, string, length)) {
                                            return -1;
                                        }
                                    }
                                } else if (i17 > 0) {
                                    if (!regionMatches(characterIterator, iMatchCharacterIterator, context3.limit, string, length)) {
                                        return -1;
                                    }
                                    iMatchCharacterIterator += length;
                                } else {
                                    iMatchCharacterIterator -= length;
                                    if (!regionMatches(characterIterator, iMatchCharacterIterator, context3.limit, string, length)) {
                                        return -1;
                                    }
                                }
                                op = op.next;
                                break;
                            case 7:
                                context3 = context;
                                i26 = i11;
                                i14 = i12;
                                int data4 = op.getData();
                                if (data4 >= 0) {
                                    int[] iArr = context3.offsets;
                                    int i36 = iArr[data4];
                                    if (i36 >= 0 && i36 == iMatchCharacterIterator) {
                                        iArr[data4] = -1;
                                        op = op.next;
                                        context = context3;
                                        i11 = i26;
                                        i12 = i14;
                                    } else {
                                        iArr[data4] = iMatchCharacterIterator;
                                    }
                                    break;
                                }
                                int iMatchCharacterIterator2 = matchCharacterIterator(context3, op.getChild(), iMatchCharacterIterator, i26, i14);
                                i18 = i14;
                                i17 = i26;
                                if (data4 >= 0) {
                                    context3.offsets[data4] = -1;
                                }
                                if (iMatchCharacterIterator2 >= 0) {
                                    return iMatchCharacterIterator2;
                                }
                                op = op.next;
                                break;
                            case 8:
                            case 10:
                                context3 = context;
                                i26 = i11;
                                i14 = i12;
                                int iMatchCharacterIterator3 = matchCharacterIterator(context3, op.next, iMatchCharacterIterator, i26, i14);
                                if (iMatchCharacterIterator3 >= 0) {
                                    return iMatchCharacterIterator3;
                                }
                                op = op.getChild();
                                context = context3;
                                i11 = i26;
                                i12 = i14;
                                break;
                            case 9:
                                context3 = context;
                                i26 = i11;
                                i14 = i12;
                                int iMatchCharacterIterator4 = matchCharacterIterator(context3, op.getChild(), iMatchCharacterIterator, i26, i14);
                                if (iMatchCharacterIterator4 >= 0) {
                                    return iMatchCharacterIterator4;
                                }
                                op = op.next;
                                context = context3;
                                i11 = i26;
                                i12 = i14;
                                break;
                            case 11:
                                Context context5 = context;
                                int i37 = i11;
                                int i38 = i12;
                                int i39 = 0;
                                while (true) {
                                    if (i39 >= op.size()) {
                                        return -1;
                                    }
                                    int i40 = i37;
                                    int iMatchCharacterIterator5 = matchCharacterIterator(context5, op.elementAt(i39), iMatchCharacterIterator, i40, i38);
                                    if (iMatchCharacterIterator5 >= 0) {
                                        return iMatchCharacterIterator5;
                                    }
                                    i39++;
                                    i37 = i40;
                                }
                                break;
                            default:
                                switch (i28) {
                                    case 20:
                                        context2 = context;
                                        i13 = i11;
                                        i14 = i12;
                                        if (matchCharacterIterator(context2, op.getChild(), iMatchCharacterIterator, 1, i14) < 0) {
                                            return -1;
                                        }
                                        op = op.next;
                                        break;
                                    case 21:
                                        context2 = context;
                                        i13 = i11;
                                        i14 = i12;
                                        if (matchCharacterIterator(context2, op.getChild(), iMatchCharacterIterator, 1, i14) >= 0) {
                                            return -1;
                                        }
                                        op = op.next;
                                        break;
                                    case 22:
                                        context2 = context;
                                        i13 = i11;
                                        i14 = i12;
                                        if (matchCharacterIterator(context2, op.getChild(), iMatchCharacterIterator, -1, i14) < 0) {
                                            return -1;
                                        }
                                        op = op.next;
                                        break;
                                    case 23:
                                        context2 = context;
                                        i13 = i11;
                                        i14 = i12;
                                        if (matchCharacterIterator(context2, op.getChild(), iMatchCharacterIterator, -1, i14) >= 0) {
                                            return -1;
                                        }
                                        op = op.next;
                                        break;
                                    case 24:
                                        context2 = context;
                                        int i41 = i11;
                                        i14 = i12;
                                        iMatchCharacterIterator = matchCharacterIterator(context2, op.getChild(), iMatchCharacterIterator, i41, i14);
                                        i13 = i41;
                                        if (iMatchCharacterIterator < 0) {
                                            return iMatchCharacterIterator;
                                        }
                                        op = op.next;
                                        break;
                                    case 25:
                                        context4 = context;
                                        i19 = i11;
                                        i20 = i12;
                                        iMatchCharacterIterator = matchCharacterIterator(context4, op.getChild(), iMatchCharacterIterator, i19, (op.getData() | i20) & (~op.getData2()));
                                        if (iMatchCharacterIterator < 0) {
                                            return iMatchCharacterIterator;
                                        }
                                        op = op.next;
                                        i12 = i20;
                                        context = context4;
                                        i11 = i19;
                                        break;
                                    case 26:
                                        Op.ConditionOp conditionOp = (Op.ConditionOp) op;
                                        int i42 = conditionOp.refNumber;
                                        if (i42 <= 0) {
                                            context4 = context;
                                            i19 = i11;
                                            int i43 = i12;
                                            i20 = i43;
                                            if (matchCharacterIterator(context4, conditionOp.condition, iMatchCharacterIterator, i19, i43) >= 0) {
                                                op2 = conditionOp.yes;
                                            } else {
                                                op2 = conditionOp.no;
                                                if (op2 == null) {
                                                    op2 = conditionOp.next;
                                                }
                                            }
                                        } else {
                                            if (i42 >= this.nofparen) {
                                                throw new RuntimeException("Internal Error: Reference number must be more than zero: " + conditionOp.refNumber);
                                            }
                                            if (context.match.getBeginning(i42) < 0 || context.match.getEnd(conditionOp.refNumber) < 0) {
                                                context4 = context;
                                                i19 = i11;
                                                i20 = i12;
                                                op2 = conditionOp.no;
                                                if (op2 == null) {
                                                    op2 = conditionOp.next;
                                                }
                                            } else {
                                                context4 = context;
                                                i19 = i11;
                                                i20 = i12;
                                                op2 = conditionOp.yes;
                                            }
                                        }
                                        op = op2;
                                        i12 = i20;
                                        context = context4;
                                        i11 = i19;
                                        break;
                                    default:
                                        throw new RuntimeException("Unknown operation type: " + op.type);
                                }
                                break;
                        }
                    } else {
                        context3 = context;
                        i17 = i11;
                        i18 = i12;
                        int data5 = op.getData();
                        if (data5 <= 0 || data5 >= this.nofparen) {
                            throw new RuntimeException(r.f(data5, "Internal Error: Reference number must be more than zero: "));
                        }
                        if (context3.match.getBeginning(data5) < 0 || context3.match.getEnd(data5) < 0) {
                            return -1;
                        }
                        int beginning = context3.match.getBeginning(data5);
                        int end = context3.match.getEnd(data5) - beginning;
                        if (isSet(i18, 2)) {
                            if (i17 > 0) {
                                if (!regionMatchesIgnoreCase(characterIterator, iMatchCharacterIterator, context3.limit, beginning, end)) {
                                    return -1;
                                }
                                iMatchCharacterIterator += end;
                            } else {
                                iMatchCharacterIterator -= end;
                                if (!regionMatchesIgnoreCase(characterIterator, iMatchCharacterIterator, context3.limit, beginning, end)) {
                                    return -1;
                                }
                            }
                        } else if (i17 > 0) {
                            if (!regionMatches(characterIterator, iMatchCharacterIterator, context3.limit, beginning, end)) {
                                return -1;
                            }
                            iMatchCharacterIterator += end;
                        } else {
                            iMatchCharacterIterator -= end;
                            if (!regionMatches(characterIterator, iMatchCharacterIterator, context3.limit, beginning, end)) {
                                return -1;
                            }
                        }
                        op = op.next;
                    }
                    context = context3;
                    i11 = i17;
                    i12 = i18;
                } else {
                    context2 = context;
                    int i44 = i11;
                    int i45 = i12;
                    int data6 = op.getData();
                    Match match = context2.match;
                    if (match != null && data6 > 0) {
                        int beginning2 = match.getBeginning(data6);
                        context2.match.setBeginning(data6, iMatchCharacterIterator);
                        int iMatchCharacterIterator6 = matchCharacterIterator(context2, op.next, iMatchCharacterIterator, i44, i45);
                        if (iMatchCharacterIterator6 < 0) {
                            context2.match.setBeginning(data6, beginning2);
                        }
                        return iMatchCharacterIterator6;
                    }
                    i14 = i45;
                    if (match != null && data6 < 0) {
                        int i46 = -data6;
                        int end2 = match.getEnd(i46);
                        context2.match.setEnd(i46, iMatchCharacterIterator);
                        int iMatchCharacterIterator7 = matchCharacterIterator(context2, op.next, iMatchCharacterIterator, i44, i14);
                        if (iMatchCharacterIterator7 < 0) {
                            context2.match.setEnd(i46, end2);
                        }
                        return iMatchCharacterIterator7;
                    }
                    i13 = i44;
                    op = op.next;
                }
                i11 = i13;
                context = context2;
                i12 = i14;
            }
            return -1;
        }
        if (!isSet(i12, 512) || iMatchCharacterIterator == context.limit) {
            return iMatchCharacterIterator;
        }
        return -1;
    }

    private static final boolean matchIgnoreCase(int i10, int i11) {
        char upperCase;
        char upperCase2;
        if (i10 == i11) {
            return true;
        }
        return i10 <= 65535 && i11 <= 65535 && ((upperCase = Character.toUpperCase((char) i10)) == (upperCase2 = Character.toUpperCase((char) i11)) || Character.toLowerCase(upperCase) == Character.toLowerCase(upperCase2));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:47:0x009a  */
    private int matchString(Context context, Op op, int i10, int i11, int i12) {
        Context context2;
        int i13;
        int i14;
        int i15;
        int i16;
        Context context3;
        int i17;
        int i18;
        Context context4;
        int i19;
        int i20;
        Op op2;
        int i21;
        int i22;
        int i23;
        int i24;
        int i25;
        int wordType;
        int wordType2;
        int i26;
        String str = context.strTarget;
        int iMatchString = i10;
        while (op != null) {
            int i27 = context.limit;
            if (iMatchString <= i27 && iMatchString >= context.start) {
                int i28 = op.type;
                if (i28 == 0) {
                    context2 = context;
                    i13 = i11;
                    i14 = i12;
                    if (i13 <= 0) {
                        int i29 = iMatchString - 1;
                        if (i29 < i27 && i29 >= 0) {
                            int iCharAt = str.charAt(i29);
                            if (!isSet(i14, 4)) {
                                if (REUtil.isLowSurrogate(iCharAt) && iMatchString - 2 >= 0) {
                                    i29 = iMatchString - 2;
                                    iCharAt = REUtil.composeFromSurrogates(str.charAt(i29), iCharAt);
                                }
                                if (!isEOLChar(iCharAt)) {
                                    return -1;
                                }
                            } else if (REUtil.isLowSurrogate(iCharAt) && iMatchString - 2 >= 0) {
                                i29 = iMatchString - 2;
                            }
                            iMatchString = i29;
                        }
                    } else {
                        if (iMatchString >= i27) {
                            return -1;
                        }
                        int iCharAt2 = str.charAt(iMatchString);
                        if (!isSet(i14, 4)) {
                            if (REUtil.isHighSurrogate(iCharAt2) && (i15 = iMatchString + 1) < context2.limit) {
                                iCharAt2 = REUtil.composeFromSurrogates(iCharAt2, str.charAt(i15));
                                iMatchString = i15;
                            }
                            if (isEOLChar(iCharAt2)) {
                                return -1;
                            }
                        } else if (REUtil.isHighSurrogate(iCharAt2) && (i16 = iMatchString + 1) < context2.limit) {
                            iMatchString = i16;
                        }
                        iMatchString++;
                    }
                    op = op.next;
                } else if (i28 == 1) {
                    context2 = context;
                    i13 = i11;
                    i14 = i12;
                    if (isSet(i14, 2)) {
                        int data = op.getData();
                        if (i13 > 0) {
                            if (iMatchString >= context2.limit || !matchIgnoreCase(data, str.charAt(iMatchString))) {
                                return -1;
                            }
                            iMatchString++;
                        } else {
                            iMatchString--;
                            if (iMatchString >= context2.limit || iMatchString < 0 || !matchIgnoreCase(data, str.charAt(iMatchString))) {
                                return -1;
                            }
                        }
                    } else {
                        int data2 = op.getData();
                        if (i13 > 0) {
                            if (iMatchString >= context2.limit || data2 != str.charAt(iMatchString)) {
                                return -1;
                            }
                            iMatchString++;
                        } else {
                            iMatchString--;
                            if (iMatchString >= context2.limit || iMatchString < 0 || data2 != str.charAt(iMatchString)) {
                                return -1;
                            }
                        }
                    }
                    op = op.next;
                } else if (i28 != 15) {
                    if (i28 != 16) {
                        switch (i28) {
                            case 3:
                            case 4:
                                context3 = context;
                                i17 = i11;
                                i18 = i12;
                                if (i17 <= 0) {
                                    int i30 = iMatchString - 1;
                                    if (i30 >= i27 || i30 < 0) {
                                        return -1;
                                    }
                                    int iCharAt3 = str.charAt(i30);
                                    if (REUtil.isLowSurrogate(iCharAt3) && iMatchString - 2 >= 0) {
                                        i30 = iMatchString - 2;
                                        iCharAt3 = REUtil.composeFromSurrogates(str.charAt(i30), iCharAt3);
                                    }
                                    RangeToken token = op.getToken();
                                    if (isSet(i18, 2)) {
                                        RangeToken caseInsensitiveToken = token.getCaseInsensitiveToken();
                                        if (!caseInsensitiveToken.match(iCharAt3)) {
                                            if (iCharAt3 >= 65536) {
                                                return -1;
                                            }
                                            char upperCase = Character.toUpperCase((char) iCharAt3);
                                            if (!caseInsensitiveToken.match(upperCase) && !caseInsensitiveToken.match(Character.toLowerCase(upperCase))) {
                                                return -1;
                                            }
                                        }
                                    } else if (!token.match(iCharAt3)) {
                                        return -1;
                                    }
                                    iMatchString = i30;
                                } else {
                                    if (iMatchString >= i27) {
                                        return -1;
                                    }
                                    int iCharAt4 = str.charAt(iMatchString);
                                    if (REUtil.isHighSurrogate(iCharAt4) && (i21 = iMatchString + 1) < context3.limit) {
                                        iCharAt4 = REUtil.composeFromSurrogates(iCharAt4, str.charAt(i21));
                                        iMatchString = i21;
                                    }
                                    RangeToken token2 = op.getToken();
                                    if (isSet(i18, 2)) {
                                        RangeToken caseInsensitiveToken2 = token2.getCaseInsensitiveToken();
                                        if (!caseInsensitiveToken2.match(iCharAt4)) {
                                            if (iCharAt4 >= 65536) {
                                                return -1;
                                            }
                                            char upperCase2 = Character.toUpperCase((char) iCharAt4);
                                            if (!caseInsensitiveToken2.match(upperCase2) && !caseInsensitiveToken2.match(Character.toLowerCase(upperCase2))) {
                                                return -1;
                                            }
                                        }
                                    } else if (!token2.match(iCharAt4)) {
                                        return -1;
                                    }
                                    iMatchString++;
                                }
                                op = op.next;
                                break;
                            case 5:
                                context3 = context;
                                i17 = i11;
                                i18 = i12;
                                int data3 = op.getData();
                                if (data3 != 36) {
                                    if (data3 != 60) {
                                        if (data3 != 62) {
                                            if (data3 == 90) {
                                                int i31 = context3.limit;
                                                if (iMatchString != i31 && (((i25 = iMatchString + 1) != i31 || !isEOLChar(str.charAt(iMatchString))) && (iMatchString + 2 != context3.limit || str.charAt(iMatchString) != '\r' || str.charAt(i25) != '\n'))) {
                                                    return -1;
                                                }
                                            } else if (data3 != 94) {
                                                if (data3 != 98) {
                                                    if (data3 != 122) {
                                                        switch (data3) {
                                                            case 64:
                                                                int i32 = context3.start;
                                                                if (iMatchString != i32 && (iMatchString <= i32 || !isEOLChar(str.charAt(iMatchString - 1)))) {
                                                                    return -1;
                                                                }
                                                                break;
                                                            case 65:
                                                                if (iMatchString != context3.start) {
                                                                    return -1;
                                                                }
                                                                break;
                                                            case 66:
                                                                if (context3.length != 0 && (wordType2 = getWordType(str, context3.start, context3.limit, iMatchString, i18)) != 0 && wordType2 != getPreviousWordType(str, context3.start, context3.limit, iMatchString, i18)) {
                                                                    return -1;
                                                                }
                                                                break;
                                                        }
                                                    } else if (iMatchString != context3.limit) {
                                                        return -1;
                                                    }
                                                } else if (context3.length == 0 || (wordType = getWordType(str, context3.start, context3.limit, iMatchString, i18)) == 0 || wordType == getPreviousWordType(str, context3.start, context3.limit, iMatchString, i18)) {
                                                    return -1;
                                                }
                                            } else if (isSet(i18, 8)) {
                                                int i33 = context3.start;
                                                if (iMatchString != i33 && (iMatchString <= i33 || !isEOLChar(str.charAt(iMatchString - 1)))) {
                                                    return -1;
                                                }
                                            } else if (iMatchString != context3.start) {
                                                return -1;
                                            }
                                        } else if (context3.length == 0 || iMatchString == (i24 = context3.start) || getWordType(str, i24, context3.limit, iMatchString, i18) != 2 || getPreviousWordType(str, context3.start, context3.limit, iMatchString, i18) != 1) {
                                            return -1;
                                        }
                                    } else if (context3.length == 0 || iMatchString == (i23 = context3.limit) || getWordType(str, context3.start, i23, iMatchString, i18) != 1 || getPreviousWordType(str, context3.start, context3.limit, iMatchString, i18) != 2) {
                                        return -1;
                                    }
                                } else if (isSet(i18, 8)) {
                                    int i34 = context3.limit;
                                    if (iMatchString != i34 && (iMatchString >= i34 || !isEOLChar(str.charAt(iMatchString)))) {
                                        return -1;
                                    }
                                } else {
                                    int i35 = context3.limit;
                                    if (iMatchString != i35 && (((i22 = iMatchString + 1) != i35 || !isEOLChar(str.charAt(iMatchString))) && (iMatchString + 2 != context3.limit || str.charAt(iMatchString) != '\r' || str.charAt(i22) != '\n'))) {
                                        return -1;
                                    }
                                }
                                op = op.next;
                                break;
                            case 6:
                                context3 = context;
                                i17 = i11;
                                i18 = i12;
                                String string = op.getString();
                                int length = string.length();
                                if (isSet(i18, 2)) {
                                    if (i17 > 0) {
                                        if (!regionMatchesIgnoreCase(str, iMatchString, context3.limit, string, length)) {
                                            return -1;
                                        }
                                        iMatchString += length;
                                    } else {
                                        iMatchString -= length;
                                        if (!regionMatchesIgnoreCase(str, iMatchString, context3.limit, string, length)) {
                                            return -1;
                                        }
                                    }
                                } else if (i17 > 0) {
                                    if (!regionMatches(str, iMatchString, context3.limit, string, length)) {
                                        return -1;
                                    }
                                    iMatchString += length;
                                } else {
                                    iMatchString -= length;
                                    if (!regionMatches(str, iMatchString, context3.limit, string, length)) {
                                        return -1;
                                    }
                                }
                                op = op.next;
                                break;
                            case 7:
                                context3 = context;
                                i26 = i11;
                                i14 = i12;
                                int data4 = op.getData();
                                if (data4 >= 0) {
                                    int[] iArr = context3.offsets;
                                    int i36 = iArr[data4];
                                    if (i36 >= 0 && i36 == iMatchString) {
                                        iArr[data4] = -1;
                                        op = op.next;
                                        context = context3;
                                        i11 = i26;
                                        i12 = i14;
                                    } else {
                                        iArr[data4] = iMatchString;
                                    }
                                    break;
                                }
                                int iMatchString2 = matchString(context3, op.getChild(), iMatchString, i26, i14);
                                i18 = i14;
                                i17 = i26;
                                if (data4 >= 0) {
                                    context3.offsets[data4] = -1;
                                }
                                if (iMatchString2 >= 0) {
                                    return iMatchString2;
                                }
                                op = op.next;
                                break;
                            case 8:
                            case 10:
                                context3 = context;
                                i26 = i11;
                                i14 = i12;
                                int iMatchString3 = matchString(context3, op.next, iMatchString, i26, i14);
                                if (iMatchString3 >= 0) {
                                    return iMatchString3;
                                }
                                op = op.getChild();
                                context = context3;
                                i11 = i26;
                                i12 = i14;
                                break;
                            case 9:
                                context3 = context;
                                i26 = i11;
                                i14 = i12;
                                int iMatchString4 = matchString(context3, op.getChild(), iMatchString, i26, i14);
                                if (iMatchString4 >= 0) {
                                    return iMatchString4;
                                }
                                op = op.next;
                                context = context3;
                                i11 = i26;
                                i12 = i14;
                                break;
                            case 11:
                                Context context5 = context;
                                int i37 = i11;
                                int i38 = i12;
                                int i39 = 0;
                                while (true) {
                                    if (i39 >= op.size()) {
                                        return -1;
                                    }
                                    int i40 = i37;
                                    int iMatchString5 = matchString(context5, op.elementAt(i39), iMatchString, i40, i38);
                                    if (iMatchString5 >= 0) {
                                        return iMatchString5;
                                    }
                                    i39++;
                                    i37 = i40;
                                }
                                break;
                            default:
                                switch (i28) {
                                    case 20:
                                        context2 = context;
                                        i13 = i11;
                                        i14 = i12;
                                        if (matchString(context2, op.getChild(), iMatchString, 1, i14) < 0) {
                                            return -1;
                                        }
                                        op = op.next;
                                        break;
                                    case 21:
                                        context2 = context;
                                        i13 = i11;
                                        i14 = i12;
                                        if (matchString(context2, op.getChild(), iMatchString, 1, i14) >= 0) {
                                            return -1;
                                        }
                                        op = op.next;
                                        break;
                                    case 22:
                                        context2 = context;
                                        i13 = i11;
                                        i14 = i12;
                                        if (matchString(context2, op.getChild(), iMatchString, -1, i14) < 0) {
                                            return -1;
                                        }
                                        op = op.next;
                                        break;
                                    case 23:
                                        context2 = context;
                                        i13 = i11;
                                        i14 = i12;
                                        if (matchString(context2, op.getChild(), iMatchString, -1, i14) >= 0) {
                                            return -1;
                                        }
                                        op = op.next;
                                        break;
                                    case 24:
                                        context2 = context;
                                        int i41 = i11;
                                        i14 = i12;
                                        iMatchString = matchString(context2, op.getChild(), iMatchString, i41, i14);
                                        i13 = i41;
                                        if (iMatchString < 0) {
                                            return iMatchString;
                                        }
                                        op = op.next;
                                        break;
                                    case 25:
                                        context4 = context;
                                        i19 = i11;
                                        i20 = i12;
                                        iMatchString = matchString(context4, op.getChild(), iMatchString, i19, (op.getData() | i20) & (~op.getData2()));
                                        if (iMatchString < 0) {
                                            return iMatchString;
                                        }
                                        op = op.next;
                                        i12 = i20;
                                        context = context4;
                                        i11 = i19;
                                        break;
                                    case 26:
                                        Op.ConditionOp conditionOp = (Op.ConditionOp) op;
                                        int i42 = conditionOp.refNumber;
                                        if (i42 <= 0) {
                                            context4 = context;
                                            i19 = i11;
                                            int i43 = i12;
                                            i20 = i43;
                                            if (matchString(context4, conditionOp.condition, iMatchString, i19, i43) >= 0) {
                                                op2 = conditionOp.yes;
                                            } else {
                                                op2 = conditionOp.no;
                                                if (op2 == null) {
                                                    op2 = conditionOp.next;
                                                }
                                            }
                                        } else {
                                            if (i42 >= this.nofparen) {
                                                throw new RuntimeException("Internal Error: Reference number must be more than zero: " + conditionOp.refNumber);
                                            }
                                            if (context.match.getBeginning(i42) < 0 || context.match.getEnd(conditionOp.refNumber) < 0) {
                                                context4 = context;
                                                i19 = i11;
                                                i20 = i12;
                                                op2 = conditionOp.no;
                                                if (op2 == null) {
                                                    op2 = conditionOp.next;
                                                }
                                            } else {
                                                context4 = context;
                                                i19 = i11;
                                                i20 = i12;
                                                op2 = conditionOp.yes;
                                            }
                                        }
                                        op = op2;
                                        i12 = i20;
                                        context = context4;
                                        i11 = i19;
                                        break;
                                    default:
                                        throw new RuntimeException("Unknown operation type: " + op.type);
                                }
                                break;
                        }
                    } else {
                        context3 = context;
                        i17 = i11;
                        i18 = i12;
                        int data5 = op.getData();
                        if (data5 <= 0 || data5 >= this.nofparen) {
                            throw new RuntimeException(r.f(data5, "Internal Error: Reference number must be more than zero: "));
                        }
                        if (context3.match.getBeginning(data5) < 0 || context3.match.getEnd(data5) < 0) {
                            return -1;
                        }
                        int beginning = context3.match.getBeginning(data5);
                        int end = context3.match.getEnd(data5) - beginning;
                        if (isSet(i18, 2)) {
                            if (i17 > 0) {
                                if (!regionMatchesIgnoreCase(str, iMatchString, context3.limit, beginning, end)) {
                                    return -1;
                                }
                                iMatchString += end;
                            } else {
                                iMatchString -= end;
                                if (!regionMatchesIgnoreCase(str, iMatchString, context3.limit, beginning, end)) {
                                    return -1;
                                }
                            }
                        } else if (i17 > 0) {
                            if (!regionMatches(str, iMatchString, context3.limit, beginning, end)) {
                                return -1;
                            }
                            iMatchString += end;
                        } else {
                            iMatchString -= end;
                            if (!regionMatches(str, iMatchString, context3.limit, beginning, end)) {
                                return -1;
                            }
                        }
                        op = op.next;
                    }
                    context = context3;
                    i11 = i17;
                    i12 = i18;
                } else {
                    context2 = context;
                    int i44 = i11;
                    int i45 = i12;
                    int data6 = op.getData();
                    Match match = context2.match;
                    if (match != null && data6 > 0) {
                        int beginning2 = match.getBeginning(data6);
                        context2.match.setBeginning(data6, iMatchString);
                        int iMatchString6 = matchString(context2, op.next, iMatchString, i44, i45);
                        if (iMatchString6 < 0) {
                            context2.match.setBeginning(data6, beginning2);
                        }
                        return iMatchString6;
                    }
                    i14 = i45;
                    if (match != null && data6 < 0) {
                        int i46 = -data6;
                        int end2 = match.getEnd(i46);
                        context2.match.setEnd(i46, iMatchString);
                        int iMatchString7 = matchString(context2, op.next, iMatchString, i44, i14);
                        if (iMatchString7 < 0) {
                            context2.match.setEnd(i46, end2);
                        }
                        return iMatchString7;
                    }
                    i13 = i44;
                    op = op.next;
                }
                i11 = i13;
                context = context2;
                i12 = i14;
            }
            return -1;
        }
        if (!isSet(i12, 512) || iMatchString == context.limit) {
            return iMatchString;
        }
        return -1;
    }

    private static final boolean regionMatches(String str, int i10, int i11, int i12, int i13) {
        if (i11 - i10 < i13) {
            return false;
        }
        return str.regionMatches(i10, str, i12, i13);
    }

    private static final boolean regionMatches(String str, int i10, int i11, String str2, int i12) {
        if (i11 - i10 < i12) {
            return false;
        }
        return str.regionMatches(i10, str2, 0, i12);
    }

    private static final boolean regionMatches(CharacterIterator characterIterator, int i10, int i11, int i12, int i13) {
        if (i10 < 0 || i11 - i10 < i13) {
            return false;
        }
        while (true) {
            int i14 = i13 - 1;
            if (i13 <= 0) {
                return true;
            }
            int i15 = i10 + 1;
            int i16 = i12 + 1;
            if (characterIterator.setIndex(i10) != characterIterator.setIndex(i12)) {
                return false;
            }
            i10 = i15;
            i12 = i16;
            i13 = i14;
        }
    }

    private static final boolean regionMatches(CharacterIterator characterIterator, int i10, int i11, String str, int i12) {
        if (i10 < 0 || i11 - i10 < i12) {
            return false;
        }
        int i13 = 0;
        while (true) {
            int i14 = i12 - 1;
            if (i12 <= 0) {
                return true;
            }
            int i15 = i10 + 1;
            int i16 = i13 + 1;
            if (characterIterator.setIndex(i10) != str.charAt(i13)) {
                return false;
            }
            i10 = i15;
            i12 = i14;
            i13 = i16;
        }
    }

    private static final boolean regionMatches(char[] cArr, int i10, int i11, int i12, int i13) {
        if (i10 < 0 || i11 - i10 < i13) {
            return false;
        }
        while (true) {
            int i14 = i13 - 1;
            if (i13 <= 0) {
                return true;
            }
            int i15 = i10 + 1;
            int i16 = i12 + 1;
            if (cArr[i10] != cArr[i12]) {
                return false;
            }
            i10 = i15;
            i12 = i16;
            i13 = i14;
        }
    }

    private static final boolean regionMatches(char[] cArr, int i10, int i11, String str, int i12) {
        if (i10 < 0 || i11 - i10 < i12) {
            return false;
        }
        int i13 = 0;
        while (true) {
            int i14 = i12 - 1;
            if (i12 <= 0) {
                return true;
            }
            int i15 = i10 + 1;
            int i16 = i13 + 1;
            if (cArr[i10] != str.charAt(i13)) {
                return false;
            }
            i10 = i15;
            i12 = i14;
            i13 = i16;
        }
    }

    private static final boolean regionMatchesIgnoreCase(String str, int i10, int i11, int i12, int i13) {
        if (i11 - i10 < i13) {
            return false;
        }
        return str.regionMatches(true, i10, str, i12, i13);
    }

    private static final boolean regionMatchesIgnoreCase(String str, int i10, int i11, String str2, int i12) {
        return str.regionMatches(true, i10, str2, 0, i12);
    }

    private static final boolean regionMatchesIgnoreCase(CharacterIterator characterIterator, int i10, int i11, int i12, int i13) {
        char upperCase;
        char upperCase2;
        if (i10 < 0 || i11 - i10 < i13) {
            return false;
        }
        while (true) {
            int i14 = i13 - 1;
            if (i13 <= 0) {
                return true;
            }
            int i15 = i10 + 1;
            char index = characterIterator.setIndex(i10);
            int i16 = i12 + 1;
            char index2 = characterIterator.setIndex(i12);
            if (index != index2 && (upperCase = Character.toUpperCase(index)) != (upperCase2 = Character.toUpperCase(index2)) && Character.toLowerCase(upperCase) != Character.toLowerCase(upperCase2)) {
                return false;
            }
            i10 = i15;
            i12 = i16;
            i13 = i14;
        }
    }

    private static final boolean regionMatchesIgnoreCase(CharacterIterator characterIterator, int i10, int i11, String str, int i12) {
        char upperCase;
        char upperCase2;
        if (i10 < 0 || i11 - i10 < i12) {
            return false;
        }
        int i13 = 0;
        while (true) {
            int i14 = i12 - 1;
            if (i12 <= 0) {
                return true;
            }
            int i15 = i10 + 1;
            char index = characterIterator.setIndex(i10);
            int i16 = i13 + 1;
            char cCharAt = str.charAt(i13);
            if (index != cCharAt && (upperCase = Character.toUpperCase(index)) != (upperCase2 = Character.toUpperCase(cCharAt)) && Character.toLowerCase(upperCase) != Character.toLowerCase(upperCase2)) {
                return false;
            }
            i10 = i15;
            i12 = i14;
            i13 = i16;
        }
    }

    private static final boolean regionMatchesIgnoreCase(char[] cArr, int i10, int i11, int i12, int i13) {
        char upperCase;
        char upperCase2;
        if (i10 < 0 || i11 - i10 < i13) {
            return false;
        }
        while (true) {
            int i14 = i13 - 1;
            if (i13 <= 0) {
                return true;
            }
            int i15 = i10 + 1;
            char c10 = cArr[i10];
            int i16 = i12 + 1;
            char c11 = cArr[i12];
            if (c10 != c11 && (upperCase = Character.toUpperCase(c10)) != (upperCase2 = Character.toUpperCase(c11)) && Character.toLowerCase(upperCase) != Character.toLowerCase(upperCase2)) {
                return false;
            }
            i10 = i15;
            i12 = i16;
            i13 = i14;
        }
    }

    private static final boolean regionMatchesIgnoreCase(char[] cArr, int i10, int i11, String str, int i12) {
        char upperCase;
        char upperCase2;
        if (i10 < 0 || i11 - i10 < i12) {
            return false;
        }
        int i13 = 0;
        while (true) {
            int i14 = i12 - 1;
            if (i12 <= 0) {
                return true;
            }
            int i15 = i10 + 1;
            char c10 = cArr[i10];
            int i16 = i13 + 1;
            char cCharAt = str.charAt(i13);
            if (c10 != cCharAt && (upperCase = Character.toUpperCase(c10)) != (upperCase2 = Character.toUpperCase(cCharAt)) && Character.toLowerCase(upperCase) != Character.toLowerCase(upperCase2)) {
                return false;
            }
            i10 = i15;
            i12 = i14;
            i13 = i16;
        }
    }

    private void setPattern(String str, int i10) throws ParseException {
        this.regex = str;
        this.options = i10;
        RegexParser parserForXMLSchema = isSet(i10, 512) ? new ParserForXMLSchema() : new RegexParser();
        this.tokentree = parserForXMLSchema.parse(this.regex, this.options);
        this.nofparen = parserForXMLSchema.parennumber;
        this.hasBackReferences = parserForXMLSchema.hasBackReferences;
        this.operations = null;
        this.context = null;
    }

    public boolean equals(Object obj) {
        if (obj == null || !(obj instanceof RegularExpression)) {
            return false;
        }
        RegularExpression regularExpression = (RegularExpression) obj;
        return this.regex.equals(regularExpression.regex) && this.options == regularExpression.options;
    }

    public boolean equals(String str, int i10) {
        return this.regex.equals(str) && this.options == i10;
    }

    public int getNumberOfGroups() {
        return this.nofparen;
    }

    public String getOptions() {
        return REUtil.createOptionString(this.options);
    }

    public String getPattern() {
        return this.regex;
    }

    public int hashCode() {
        return (this.regex + "/" + getOptions()).hashCode();
    }

    public boolean matches(String str) {
        return matches(str, 0, str.length(), (Match) null);
    }

    public boolean matches(String str, int i10, int i11) {
        return matches(str, i10, i11, (Match) null);
    }

    /* JADX WARN: Code duplicated, block: B:120:0x01b9  */
    /* JADX WARN: Code duplicated, block: B:122:0x01bd  */
    /* JADX WARN: Code duplicated, block: B:125:0x01c8  */
    /* JADX WARN: Code duplicated, block: B:159:0x01b2 A[EDGE_INSN: B:159:0x01b2->B:117:0x01b2 BREAK  A[LOOP:1: B:80:0x0123->B:98:0x016c], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:161:0x016c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:95:0x0160  */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't find top splitter block for handler:B:132:0x01d0
        	at jadx.core.utils.BlockUtils.getTopSplitterForHandler(BlockUtils.java:1478)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.collectHandlerRegions(ExcHandlersRegionMaker.java:53)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.process(ExcHandlersRegionMaker.java:38)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:27)
        */
    public boolean matches(java.lang.String r9, int r10, int r11, com.ctc.wstx.shaded.msv_core.datatype.regexp.Match r12) {
        /*
            Method dump skipped, instruction units count: 473
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ctc.wstx.shaded.msv_core.datatype.regexp.RegularExpression.matches(java.lang.String, int, int, com.ctc.wstx.shaded.msv_core.datatype.regexp.Match):boolean");
    }

    public boolean matches(String str, Match match) {
        return matches(str, 0, str.length(), match);
    }

    public boolean matches(CharacterIterator characterIterator) {
        return matches(characterIterator, (Match) null);
    }

    /* JADX WARN: Code duplicated, block: B:121:0x01bf  */
    /* JADX WARN: Code duplicated, block: B:123:0x01c3  */
    /* JADX WARN: Code duplicated, block: B:126:0x01ce  */
    /* JADX WARN: Code duplicated, block: B:160:0x01b8 A[EDGE_INSN: B:160:0x01b8->B:118:0x01b8 BREAK  A[LOOP:1: B:81:0x012a->B:99:0x0173], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:162:0x0173 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:96:0x0167  */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't find top splitter block for handler:B:133:0x01d6
        	at jadx.core.utils.BlockUtils.getTopSplitterForHandler(BlockUtils.java:1478)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.collectHandlerRegions(ExcHandlersRegionMaker.java:53)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.process(ExcHandlersRegionMaker.java:38)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:27)
        */
    public boolean matches(java.text.CharacterIterator r11, com.ctc.wstx.shaded.msv_core.datatype.regexp.Match r12) {
        /*
            Method dump skipped, instruction units count: 479
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ctc.wstx.shaded.msv_core.datatype.regexp.RegularExpression.matches(java.text.CharacterIterator, com.ctc.wstx.shaded.msv_core.datatype.regexp.Match):boolean");
    }

    public boolean matches(char[] cArr) {
        return matches(cArr, 0, cArr.length, (Match) null);
    }

    public boolean matches(char[] cArr, int i10, int i11) {
        return matches(cArr, i10, i11, (Match) null);
    }

    /* JADX WARN: Code duplicated, block: B:120:0x01af  */
    /* JADX WARN: Code duplicated, block: B:122:0x01b3  */
    /* JADX WARN: Code duplicated, block: B:125:0x01be  */
    /* JADX WARN: Code duplicated, block: B:159:0x01a8 A[EDGE_INSN: B:159:0x01a8->B:117:0x01a8 BREAK  A[LOOP:1: B:80:0x0121->B:98:0x0166], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:161:0x0166 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:95:0x015a  */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't find top splitter block for handler:B:132:0x01c6
        	at jadx.core.utils.BlockUtils.getTopSplitterForHandler(BlockUtils.java:1478)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.collectHandlerRegions(ExcHandlersRegionMaker.java:53)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.process(ExcHandlersRegionMaker.java:38)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:27)
        */
    public boolean matches(char[] r9, int r10, int r11, com.ctc.wstx.shaded.msv_core.datatype.regexp.Match r12) {
        /*
            Method dump skipped, instruction units count: 463
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ctc.wstx.shaded.msv_core.datatype.regexp.RegularExpression.matches(char[], int, int, com.ctc.wstx.shaded.msv_core.datatype.regexp.Match):boolean");
    }

    public boolean matches(char[] cArr, Match match) {
        return matches(cArr, 0, cArr.length, match);
    }

    public void prepare() {
        int i10;
        compile(this.tokentree);
        this.minlength = this.tokentree.getMinLength();
        this.firstChar = null;
        if (!isSet(this.options, 128) && !isSet(this.options, 512)) {
            RangeToken rangeTokenCreateRange = Token.createRange();
            if (this.tokentree.analyzeFirstCharacter(rangeTokenCreateRange, this.options) == 1) {
                rangeTokenCreateRange.compactRanges();
                this.firstChar = rangeTokenCreateRange;
            }
        }
        Op op = this.operations;
        if (op != null && (((i10 = op.type) == 6 || i10 == 1) && op.next == null)) {
            this.fixedStringOnly = true;
            if (i10 == 6) {
                this.fixedString = op.getString();
            } else if (op.getData() >= 65536) {
                this.fixedString = REUtil.decomposeToSurrogates(this.operations.getData());
            } else {
                this.fixedString = new String(new char[]{(char) this.operations.getData()});
            }
            int i11 = this.options;
            this.fixedStringOptions = i11;
            this.fixedStringTable = new BMPattern(this.fixedString, 256, isSet(i11, 2));
            return;
        }
        if (isSet(this.options, 256) || isSet(this.options, 512)) {
            return;
        }
        Token.FixedStringContainer fixedStringContainer = new Token.FixedStringContainer();
        this.tokentree.findFixedString(fixedStringContainer, this.options);
        Token token = fixedStringContainer.token;
        String string = token == null ? null : token.getString();
        this.fixedString = string;
        this.fixedStringOptions = fixedStringContainer.options;
        if (string != null && string.length() < 2) {
            this.fixedString = null;
        }
        String str = this.fixedString;
        if (str != null) {
            this.fixedStringTable = new BMPattern(str, 256, isSet(this.fixedStringOptions, 2));
        }
    }

    public void setPattern(String str) throws ParseException {
        setPattern(str, this.options);
    }

    public void setPattern(String str, String str2) throws ParseException {
        setPattern(str, REUtil.parseOptions(str2));
    }

    public String toString() {
        return this.tokentree.toString(this.options);
    }
}
