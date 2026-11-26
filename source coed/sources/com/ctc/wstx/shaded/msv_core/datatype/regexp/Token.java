package com.ctc.wstx.shaded.msv_core.datatype.regexp;

import a0.a;
import a0.g;
import androidx.appcompat.app.q;
import androidx.appcompat.view.menu.r;
import com.applovin.shadow.okio.Utf8;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.Serializable;
import java.util.Hashtable;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
class Token implements Serializable {
    static final int ANCHOR = 8;
    static final int BACKREFERENCE = 12;
    static final int CHAR = 0;
    static final int CHAR_FINAL_QUOTE = 30;
    static final int CHAR_INIT_QUOTE = 29;
    static final int CHAR_LETTER = 31;
    static final int CHAR_MARK = 32;
    static final int CHAR_NUMBER = 33;
    static final int CHAR_OTHER = 35;
    static final int CHAR_PUNCTUATION = 36;
    static final int CHAR_SEPARATOR = 34;
    static final int CHAR_SYMBOL = 37;
    static final int CLOSURE = 3;
    static final int CONCAT = 1;
    static final int CONDITION = 26;
    static final boolean COUNTTOKENS = true;
    static final int DOT = 11;
    static final int EMPTY = 7;
    static final int FC_ANY = 2;
    static final int FC_CONTINUE = 0;
    static final int FC_TERMINAL = 1;
    static final int INDEPENDENT = 24;
    static final int LOOKAHEAD = 20;
    static final int LOOKBEHIND = 22;
    static final int MODIFIERGROUP = 25;
    static final int NEGATIVELOOKAHEAD = 21;
    static final int NEGATIVELOOKBEHIND = 23;
    private static final int NONBMP_BLOCK_START = 84;
    static final int NONGREEDYCLOSURE = 9;
    static final int NRANGE = 5;
    static final int PAREN = 6;
    static final int RANGE = 4;
    static final int STRING = 10;
    static final int UNION = 2;
    static final int UTF16_MAX = 1114111;
    private static final String[] blockNames;
    static final String blockRanges = "\u0000\u007f\u0080ÿĀſƀɏɐʯʰ˿̀ͯͰϿЀӿ\u0530֏\u0590\u05ff\u0600ۿ܀ݏހ\u07bfऀॿঀ\u09ff\u0a00\u0a7f\u0a80૿\u0b00\u0b7f\u0b80\u0bffఀ౿ಀ\u0cffഀൿ\u0d80\u0dff\u0e00\u0e7f\u0e80\u0effༀ\u0fffက႟Ⴀჿᄀᇿሀ\u137fᎠ\u13ff᐀ᙿ\u1680\u169fᚠ\u16ffក\u17ff᠀\u18afḀỿἀ\u1fff\u2000\u206f⁰\u209f₠\u20cf⃐\u20ff℀⅏⅐\u218f←⇿∀⋿⌀⏿␀\u243f⑀\u245f①⓿─╿▀▟■◿☀⛿✀➿⠀⣿⺀\u2eff⼀\u2fdf⿰\u2fff\u3000〿\u3040ゟ゠ヿ\u3100ㄯ\u3130\u318f㆐㆟ㆠㆿ㈀㋿㌀㏿㐀䶵一鿿ꀀ\ua48f꒐\ua4cf가힣\ue000\uf8ff豈\ufaffﬀﭏﭐ﷿︠︯︰﹏﹐\ufe6fﹰ\ufefe\ufeff\ufeff\uff00\uffef";
    private static final Hashtable categories;
    private static final Hashtable categories2;
    private static final String[] categoryNames;
    static final int[] nonBMPBlockRanges;
    static Hashtable nonxs = null;
    static Token token_0to9 = null;
    private static Token token_ccs = null;
    private static Token token_grapheme = null;
    static Token token_not_0to9 = null;
    static Token token_not_spaces = null;
    static Token token_not_wordchars = null;
    static Token token_spaces = null;
    static Token token_wordchars = null;
    static int tokens = 0;
    static final String viramaString = "्্੍્୍்్್്ฺ྄";
    int type;
    static Token token_empty = new Token(7);
    static Token token_linebeginning = createAnchor(94);
    static Token token_linebeginning2 = createAnchor(64);
    static Token token_lineend = createAnchor(36);
    static Token token_stringbeginning = createAnchor(65);
    static Token token_stringend = createAnchor(122);
    static Token token_stringend2 = createAnchor(90);
    static Token token_wordedge = createAnchor(98);
    static Token token_not_wordedge = createAnchor(66);
    static Token token_wordbeginning = createAnchor(60);
    static Token token_wordend = createAnchor(62);
    static Token token_dot = new Token(11);

    public static class CharToken extends Token implements Serializable {
        int chardata;

        public CharToken(int i10, int i11) {
            super(i10);
            this.chardata = i11;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public int getChar() {
            return this.chardata;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public boolean match(int i10) {
            if (this.type == 0) {
                return i10 == this.chardata;
            }
            throw new RuntimeException("NFAArrow#match(): Internal error: " + this.type);
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public String toString(int i10) {
            int i11 = this.type;
            if (i11 != 0) {
                if (i11 != 8) {
                    return null;
                }
                if (this == Token.token_linebeginning || this == Token.token_lineend) {
                    return "" + ((char) this.chardata);
                }
                return "\\" + ((char) this.chardata);
            }
            int i12 = this.chardata;
            if (i12 == 9) {
                return "\\t";
            }
            if (i12 == 10) {
                return "\\n";
            }
            if (i12 == 12) {
                return "\\f";
            }
            if (i12 == 13) {
                return "\\r";
            }
            if (i12 == 27) {
                return "\\e";
            }
            if (i12 != 46 && i12 != 63 && i12 != 91 && i12 != 92 && i12 != 123 && i12 != 124) {
                switch (i12) {
                    case 40:
                    case 41:
                    case 42:
                    case 43:
                        break;
                    default:
                        if (i12 < 65536) {
                            return "" + ((char) this.chardata);
                        }
                        String str = "0" + Integer.toHexString(this.chardata);
                        return "\\v" + str.substring(str.length() - 6, str.length());
                }
            }
            return "\\" + ((char) this.chardata);
        }
    }

    public static class ClosureToken extends Token implements Serializable {
        Token child;
        int max;
        int min;

        public ClosureToken(int i10, Token token) {
            super(i10);
            this.child = token;
            setMin(-1);
            setMax(-1);
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public Token getChild(int i10) {
            return this.child;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public final int getMax() {
            return this.max;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public final int getMin() {
            return this.min;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public final void setMax(int i10) {
            this.max = i10;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public final void setMin(int i10) {
            this.min = i10;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public int size() {
            return 1;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public String toString(int i10) {
            if (this.type == 3) {
                if (getMin() < 0 && getMax() < 0) {
                    return a.c(new StringBuilder(), this.child.toString(i10), "*");
                }
                if (getMin() == getMax()) {
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append(this.child.toString(i10));
                    sb2.append("{");
                    return g.c(sb2, getMin(), "}");
                }
                if (getMin() >= 0 && getMax() >= 0) {
                    StringBuilder sb3 = new StringBuilder();
                    sb3.append(this.child.toString(i10));
                    sb3.append("{");
                    sb3.append(getMin());
                    sb3.append(",");
                    return g.c(sb3, getMax(), "}");
                }
                if (getMin() >= 0 && getMax() < 0) {
                    StringBuilder sb4 = new StringBuilder();
                    sb4.append(this.child.toString(i10));
                    sb4.append("{");
                    return g.c(sb4, getMin(), ",}");
                }
                throw new RuntimeException("Token#toString(): CLOSURE " + getMin() + ", " + getMax());
            }
            if (getMin() < 0 && getMax() < 0) {
                return a.c(new StringBuilder(), this.child.toString(i10), "*?");
            }
            if (getMin() == getMax()) {
                StringBuilder sb5 = new StringBuilder();
                sb5.append(this.child.toString(i10));
                sb5.append("{");
                return g.c(sb5, getMin(), "}?");
            }
            if (getMin() >= 0 && getMax() >= 0) {
                StringBuilder sb6 = new StringBuilder();
                sb6.append(this.child.toString(i10));
                sb6.append("{");
                sb6.append(getMin());
                sb6.append(",");
                return g.c(sb6, getMax(), "}?");
            }
            if (getMin() >= 0 && getMax() < 0) {
                StringBuilder sb7 = new StringBuilder();
                sb7.append(this.child.toString(i10));
                sb7.append("{");
                return g.c(sb7, getMin(), ",}?");
            }
            throw new RuntimeException("Token#toString(): NONGREEDYCLOSURE " + getMin() + ", " + getMax());
        }
    }

    public static class ConcatToken extends Token implements Serializable {
        Token child;
        Token child2;

        public ConcatToken(Token token, Token token2) {
            super(1);
            this.child = token;
            this.child2 = token2;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public Token getChild(int i10) {
            return i10 == 0 ? this.child : this.child2;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public int size() {
            return 2;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public String toString(int i10) {
            Token token = this.child2;
            if (token.type == 3 && token.getChild(0) == this.child) {
                return a.c(new StringBuilder(), this.child.toString(i10), "+");
            }
            Token token2 = this.child2;
            if (token2.type == 9 && token2.getChild(0) == this.child) {
                return a.c(new StringBuilder(), this.child.toString(i10), "+?");
            }
            return this.child.toString(i10) + this.child2.toString(i10);
        }
    }

    public static class ConditionToken extends Token implements Serializable {
        Token condition;
        Token no;
        int refNumber;
        Token yes;

        public ConditionToken(int i10, Token token, Token token2, Token token3) {
            super(26);
            this.refNumber = i10;
            this.condition = token;
            this.yes = token2;
            this.no = token3;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public Token getChild(int i10) {
            if (i10 == 0) {
                return this.yes;
            }
            if (i10 == 1) {
                return this.no;
            }
            throw new RuntimeException(r.f(i10, "Internal Error: "));
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public int size() {
            return this.no == null ? 1 : 2;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public String toString(int i10) {
            String strC;
            if (this.refNumber > 0) {
                strC = g.c(new StringBuilder("(?("), this.refNumber, ")");
            } else if (this.condition.type == 8) {
                strC = "(?(" + this.condition + ")";
            } else {
                strC = "(?" + this.condition;
            }
            if (this.no == null) {
                StringBuilder sbD = q.d(strC);
                sbD.append(this.yes);
                sbD.append(")");
                return sbD.toString();
            }
            StringBuilder sbD2 = q.d(strC);
            sbD2.append(this.yes);
            sbD2.append(aw.aI);
            sbD2.append(this.no);
            sbD2.append(")");
            return sbD2.toString();
        }
    }

    public static class FixedStringContainer {
        Token token = null;
        int options = 0;
    }

    public static class ModifierToken extends Token implements Serializable {
        int add;
        Token child;
        int mask;

        public ModifierToken(Token token, int i10, int i11) {
            super(25);
            this.child = token;
            this.add = i10;
            this.mask = i11;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public Token getChild(int i10) {
            return this.child;
        }

        public int getOptions() {
            return this.add;
        }

        public int getOptionsMask() {
            return this.mask;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public int size() {
            return 1;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public String toString(int i10) {
            StringBuilder sb2 = new StringBuilder("(?");
            int i11 = this.add;
            sb2.append(i11 == 0 ? "" : REUtil.createOptionString(i11));
            int i12 = this.mask;
            sb2.append(i12 != 0 ? REUtil.createOptionString(i12) : "");
            sb2.append(":");
            return a.c(sb2, this.child.toString(i10), ")");
        }
    }

    public static class ParenToken extends Token implements Serializable {
        Token child;
        int parennumber;

        public ParenToken(int i10, Token token, int i11) {
            super(i10);
            this.child = token;
            this.parennumber = i11;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public Token getChild(int i10) {
            return this.child;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public int getParenNumber() {
            return this.parennumber;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public int size() {
            return 1;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public String toString(int i10) {
            int i11 = this.type;
            if (i11 == 6) {
                return this.parennumber == 0 ? a.c(new StringBuilder("(?:"), this.child.toString(i10), ")") : a.c(new StringBuilder("("), this.child.toString(i10), ")");
            }
            switch (i11) {
                case 20:
                    return a.c(new StringBuilder("(?="), this.child.toString(i10), ")");
                case 21:
                    return a.c(new StringBuilder("(?!"), this.child.toString(i10), ")");
                case 22:
                    return a.c(new StringBuilder("(?<="), this.child.toString(i10), ")");
                case 23:
                    return a.c(new StringBuilder("(?<!"), this.child.toString(i10), ")");
                case 24:
                    return a.c(new StringBuilder("(?>"), this.child.toString(i10), ")");
                default:
                    return null;
            }
        }
    }

    public static class StringToken extends Token implements Serializable {
        int refNumber;
        String string;

        public StringToken(int i10, String str, int i11) {
            super(i10);
            this.string = str;
            this.refNumber = i11;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public int getReferenceNumber() {
            return this.refNumber;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public String getString() {
            return this.string;
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public String toString(int i10) {
            if (this.type != 12) {
                return REUtil.quoteMeta(this.string);
            }
            return "\\" + this.refNumber;
        }
    }

    public static class UnionToken extends Token implements Serializable {
        Vector children;

        public UnionToken(int i10) {
            super(i10);
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public void addChild(Token token) {
            int i10;
            StringBuffer stringBuffer;
            if (token == null) {
                return;
            }
            if (this.children == null) {
                this.children = new Vector();
            }
            if (this.type == 2) {
                this.children.addElement(token);
                return;
            }
            if (token.type == 1) {
                for (int i11 = 0; i11 < token.size(); i11++) {
                    addChild(token.getChild(i11));
                }
                return;
            }
            int size = this.children.size();
            if (size == 0) {
                this.children.addElement(token);
                return;
            }
            int i12 = size - 1;
            Token tokenCreateString = (Token) this.children.elementAt(i12);
            int i13 = tokenCreateString.type;
            if ((i13 != 0 && i13 != 10) || ((i10 = token.type) != 0 && i10 != 10)) {
                this.children.addElement(token);
                return;
            }
            int length = i10 == 0 ? 2 : token.getString().length();
            if (tokenCreateString.type == 0) {
                stringBuffer = new StringBuffer(length + 2);
                int i14 = tokenCreateString.getChar();
                if (i14 >= 65536) {
                    stringBuffer.append(REUtil.decomposeToSurrogates(i14));
                } else {
                    stringBuffer.append((char) i14);
                }
                tokenCreateString = Token.createString(null);
                this.children.setElementAt(tokenCreateString, i12);
            } else {
                stringBuffer = new StringBuffer(tokenCreateString.getString().length() + length);
                stringBuffer.append(tokenCreateString.getString());
            }
            if (token.type == 0) {
                int i15 = token.getChar();
                if (i15 >= 65536) {
                    stringBuffer.append(REUtil.decomposeToSurrogates(i15));
                } else {
                    stringBuffer.append((char) i15);
                }
            } else {
                stringBuffer.append(token.getString());
            }
            ((StringToken) tokenCreateString).string = new String(stringBuffer);
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public Token getChild(int i10) {
            return (Token) this.children.elementAt(i10);
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public int size() {
            Vector vector = this.children;
            if (vector == null) {
                return 0;
            }
            return vector.size();
        }

        @Override // com.ctc.wstx.shaded.msv_core.datatype.regexp.Token
        public String toString(int i10) {
            if (this.type != 1) {
                if (this.children.size() == 2 && getChild(1).type == 7) {
                    return a.c(new StringBuilder(), getChild(0).toString(i10), aw.f3do);
                }
                if (this.children.size() == 2 && getChild(0).type == 7) {
                    return a.c(new StringBuilder(), getChild(1).toString(i10), "??");
                }
                StringBuffer stringBuffer = new StringBuffer();
                stringBuffer.append(((Token) this.children.elementAt(0)).toString(i10));
                for (int i11 = 1; i11 < this.children.size(); i11++) {
                    stringBuffer.append('|');
                    stringBuffer.append(((Token) this.children.elementAt(i11)).toString(i10));
                }
                return new String(stringBuffer);
            }
            if (this.children.size() != 2) {
                StringBuffer stringBuffer2 = new StringBuffer();
                for (int i12 = 0; i12 < this.children.size(); i12++) {
                    stringBuffer2.append(((Token) this.children.elementAt(i12)).toString(i10));
                }
                return new String(stringBuffer2);
            }
            Token child = getChild(0);
            Token child2 = getChild(1);
            if (child2.type == 3 && child2.getChild(0) == child) {
                return a.c(new StringBuilder(), child.toString(i10), "+");
            }
            if (child2.type == 9 && child2.getChild(0) == child) {
                return a.c(new StringBuilder(), child.toString(i10), "+?");
            }
            return child.toString(i10) + child2.toString(i10);
        }
    }

    static {
        RangeToken rangeTokenCreateRange = createRange();
        token_0to9 = rangeTokenCreateRange;
        rangeTokenCreateRange.addRange(48, 57);
        RangeToken rangeTokenCreateRange2 = createRange();
        token_wordchars = rangeTokenCreateRange2;
        rangeTokenCreateRange2.addRange(48, 57);
        token_wordchars.addRange(65, 90);
        token_wordchars.addRange(95, 95);
        token_wordchars.addRange(97, 122);
        RangeToken rangeTokenCreateRange3 = createRange();
        token_spaces = rangeTokenCreateRange3;
        rangeTokenCreateRange3.addRange(9, 9);
        token_spaces.addRange(10, 10);
        token_spaces.addRange(12, 12);
        token_spaces.addRange(13, 13);
        token_spaces.addRange(32, 32);
        token_not_0to9 = complementRanges(token_0to9);
        token_not_wordchars = complementRanges(token_wordchars);
        token_not_spaces = complementRanges(token_spaces);
        categories = new Hashtable();
        categories2 = new Hashtable();
        categoryNames = new String[]{"Cn", "Lu", "Ll", "Lt", "Lm", "Lo", "Mn", "Me", "Mc", "Nd", "Nl", "No", "Zs", "Zl", "Zp", "Cc", "Cf", null, "Co", "Cs", "Pd", "Ps", "Pe", "Pc", "Po", "Sm", "Sc", "Sk", "So", "Pi", "Pf", "L", "M", "N", "Z", "C", "P", "S"};
        blockNames = new String[]{"Basic Latin", "Latin-1 Supplement", "Latin Extended-A", "Latin Extended-B", "IPA Extensions", "Spacing Modifier Letters", "Combining Diacritical Marks", "Greek", "Cyrillic", "Armenian", "Hebrew", "Arabic", "Syriac", "Thaana", "Devanagari", "Bengali", "Gurmukhi", "Gujarati", "Oriya", "Tamil", "Telugu", "Kannada", "Malayalam", "Sinhala", "Thai", "Lao", "Tibetan", "Myanmar", "Georgian", "Hangul Jamo", "Ethiopic", "Cherokee", "Unified Canadian Aboriginal Syllabics", "Ogham", "Runic", "Khmer", "Mongolian", "Latin Extended Additional", "Greek Extended", "General Punctuation", "Superscripts and Subscripts", "Currency Symbols", "Combining Marks for Symbols", "Letterlike Symbols", "Number Forms", "Arrows", "Mathematical Operators", "Miscellaneous Technical", "Control Pictures", "Optical Character Recognition", "Enclosed Alphanumerics", "Box Drawing", "Block Elements", "Geometric Shapes", "Miscellaneous Symbols", "Dingbats", "Braille Patterns", "CJK Radicals Supplement", "Kangxi Radicals", "Ideographic Description Characters", "CJK Symbols and Punctuation", "Hiragana", "Katakana", "Bopomofo", "Hangul Compatibility Jamo", "Kanbun", "Bopomofo Extended", "Enclosed CJK Letters and Months", "CJK Compatibility", "CJK Unified Ideographs Extension A", "CJK Unified Ideographs", "Yi Syllables", "Yi Radicals", "Hangul Syllables", "Private Use", "CJK Compatibility Ideographs", "Alphabetic Presentation Forms", "Arabic Presentation Forms-A", "Combining Half Marks", "CJK Compatibility Forms", "Small Form Variants", "Arabic Presentation Forms-B", "Specials", "Halfwidth and Fullwidth Forms", "Old Italic", "Gothic", "Deseret", "Byzantine Musical Symbols", "Musical Symbols", "Mathematical Alphanumeric Symbols", "CJK Unified Ideographs Extension B", "CJK Compatibility Ideographs Supplement", "Tags"};
        nonBMPBlockRanges = new int[]{66304, 66351, 66352, 66383, 66560, 66639, 118784, 119039, 119040, 119295, 119808, 120831, InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID, 173782, 194560, 195103, 917504, 917631};
        nonxs = null;
        token_grapheme = null;
        token_ccs = null;
    }

    public Token(int i10) {
        this.type = i10;
    }

    public static Token complementRanges(Token token) {
        return RangeToken.complementRanges(token);
    }

    private static CharToken createAnchor(int i10) {
        tokens++;
        return new CharToken(8, i10);
    }

    public static StringToken createBackReference(int i10) {
        tokens++;
        return new StringToken(12, null, i10);
    }

    public static CharToken createChar(int i10) {
        tokens++;
        return new CharToken(0, i10);
    }

    public static ClosureToken createClosure(Token token) {
        tokens++;
        return new ClosureToken(3, token);
    }

    public static ConcatToken createConcat(Token token, Token token2) {
        tokens++;
        return new ConcatToken(token, token2);
    }

    public static UnionToken createConcat() {
        tokens++;
        return new UnionToken(1);
    }

    public static ConditionToken createCondition(int i10, Token token, Token token2, Token token3) {
        tokens++;
        return new ConditionToken(i10, token, token2, token3);
    }

    public static Token createEmpty() {
        return token_empty;
    }

    public static ParenToken createLook(int i10, Token token) {
        tokens++;
        return new ParenToken(i10, token, 0);
    }

    public static ModifierToken createModifierGroup(Token token, int i10, int i11) {
        tokens++;
        return new ModifierToken(token, i10, i11);
    }

    public static ClosureToken createNGClosure(Token token) {
        tokens++;
        return new ClosureToken(9, token);
    }

    public static RangeToken createNRange() {
        tokens++;
        return new RangeToken(5);
    }

    public static ParenToken createParen(Token token, int i10) {
        tokens++;
        return new ParenToken(6, token, i10);
    }

    public static RangeToken createRange() {
        tokens++;
        return new RangeToken(4);
    }

    public static StringToken createString(String str) {
        tokens++;
        return new StringToken(10, str, 0);
    }

    public static UnionToken createUnion() {
        tokens++;
        return new UnionToken(2);
    }

    public static synchronized Token getCombiningCharacterSequence() {
        Token token = token_ccs;
        if (token != null) {
            return token;
        }
        ConcatToken concatTokenCreateConcat = createConcat(getRange("M", false), createClosure(getRange("M", true)));
        token_ccs = concatTokenCreateConcat;
        return concatTokenCreateConcat;
    }

    public static synchronized Token getGraphemePattern() {
        try {
            Token token = token_grapheme;
            if (token != null) {
                return token;
            }
            RangeToken rangeTokenCreateRange = createRange();
            rangeTokenCreateRange.mergeRanges(getRange("ASSIGNED", true));
            rangeTokenCreateRange.subtractRanges(getRange("M", true));
            rangeTokenCreateRange.subtractRanges(getRange("C", true));
            RangeToken rangeTokenCreateRange2 = createRange();
            for (int i10 = 0; i10 < 11; i10++) {
                viramaString.charAt(i10);
                rangeTokenCreateRange2.addRange(i10, i10);
            }
            RangeToken rangeTokenCreateRange3 = createRange();
            rangeTokenCreateRange3.mergeRanges(getRange("M", true));
            rangeTokenCreateRange3.addRange(4448, 4607);
            rangeTokenCreateRange3.addRange(65438, 65439);
            UnionToken unionTokenCreateUnion = createUnion();
            unionTokenCreateUnion.addChild(rangeTokenCreateRange);
            unionTokenCreateUnion.addChild(token_empty);
            UnionToken unionTokenCreateUnion2 = createUnion();
            unionTokenCreateUnion2.addChild(createConcat(rangeTokenCreateRange2, getRange("L", true)));
            unionTokenCreateUnion2.addChild(rangeTokenCreateRange3);
            ConcatToken concatTokenCreateConcat = createConcat(unionTokenCreateUnion, createClosure(unionTokenCreateUnion2));
            token_grapheme = concatTokenCreateConcat;
            return concatTokenCreateConcat;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public static RangeToken getRange(String str, boolean z10) {
        Hashtable hashtable = categories;
        if (hashtable.size() == 0) {
            synchronized (hashtable) {
                try {
                    int length = categoryNames.length;
                    Token[] tokenArr = new Token[length];
                    for (int i10 = 0; i10 < length; i10++) {
                        tokenArr[i10] = createRange();
                    }
                    int i11 = 0;
                    while (true) {
                        char c10 = '#';
                        if (i11 < 65536) {
                            int type = Character.getType((char) i11);
                            if (type == 21 || type == 22) {
                                if (i11 == 171 || i11 == 8216 || i11 == 8219 || i11 == 8220 || i11 == 8223 || i11 == 8249) {
                                    type = 29;
                                }
                                if (i11 == 187 || i11 == 8217 || i11 == 8221 || i11 == 8250) {
                                    type = 30;
                                }
                            }
                            tokenArr[type].addRange(i11, i11);
                            switch (type) {
                                case 0:
                                case 15:
                                case 16:
                                case 18:
                                case 19:
                                    break;
                                case 1:
                                case 2:
                                case 3:
                                case 4:
                                case 5:
                                    c10 = 31;
                                    break;
                                case 6:
                                case 7:
                                case 8:
                                    c10 = ' ';
                                    break;
                                case 9:
                                case 10:
                                case 11:
                                    c10 = '!';
                                    break;
                                case 12:
                                case 13:
                                case 14:
                                    c10 = '\"';
                                    break;
                                case 17:
                                default:
                                    throw new RuntimeException("org.apache.xerces.utils.regex.Token#getRange(): Unknown Unicode category: " + type);
                                case 20:
                                case 21:
                                case 22:
                                case 23:
                                case 24:
                                case 29:
                                case 30:
                                    c10 = '$';
                                    break;
                                case 25:
                                case 26:
                                case 27:
                                case 28:
                                    c10 = '%';
                                    break;
                            }
                            tokenArr[c10].addRange(i11, i11);
                            i11++;
                        } else {
                            tokenArr[0].addRange(65536, 1114111);
                            for (int i12 = 0; i12 < length; i12++) {
                                String[] strArr = categoryNames;
                                if (strArr[i12] != null) {
                                    if (i12 == 0) {
                                        tokenArr[i12].addRange(65536, 1114111);
                                    }
                                    categories.put(strArr[i12], tokenArr[i12]);
                                    categories2.put(strArr[i12], complementRanges(tokenArr[i12]));
                                }
                            }
                            StringBuffer stringBuffer = new StringBuffer(50);
                            int i13 = 0;
                            while (true) {
                                String[] strArr2 = blockNames;
                                if (i13 >= strArr2.length) {
                                    break;
                                }
                                RangeToken rangeTokenCreateRange = createRange();
                                if (i13 < 84) {
                                    int i14 = i13 * 2;
                                    rangeTokenCreateRange.addRange(blockRanges.charAt(i14), blockRanges.charAt(i14 + 1));
                                } else {
                                    int i15 = (i13 - 84) * 2;
                                    int[] iArr = nonBMPBlockRanges;
                                    rangeTokenCreateRange.addRange(iArr[i15], iArr[i15 + 1]);
                                }
                                String str2 = strArr2[i13];
                                if (str2.equals("Specials")) {
                                    rangeTokenCreateRange.addRange(65520, Utf8.REPLACEMENT_CODE_POINT);
                                }
                                if (str2.equals("Private Use")) {
                                    rangeTokenCreateRange.addRange(983040, 1048573);
                                    rangeTokenCreateRange.addRange(1048576, 1114109);
                                }
                                categories.put(str2, rangeTokenCreateRange);
                                categories2.put(str2, complementRanges(rangeTokenCreateRange));
                                stringBuffer.setLength(0);
                                stringBuffer.append("Is");
                                if (str2.indexOf(32) >= 0) {
                                    for (int i16 = 0; i16 < str2.length(); i16++) {
                                        if (str2.charAt(i16) != ' ') {
                                            stringBuffer.append(str2.charAt(i16));
                                        }
                                    }
                                } else {
                                    stringBuffer.append(str2);
                                }
                                setAlias(stringBuffer.toString(), str2, true);
                                i13++;
                            }
                            setAlias("ASSIGNED", "Cn", false);
                            setAlias("UNASSIGNED", "Cn", true);
                            RangeToken rangeTokenCreateRange2 = createRange();
                            rangeTokenCreateRange2.addRange(0, 1114111);
                            Hashtable hashtable2 = categories;
                            hashtable2.put("ALL", rangeTokenCreateRange2);
                            Hashtable hashtable3 = categories2;
                            hashtable3.put("ALL", complementRanges(rangeTokenCreateRange2));
                            registerNonXS("ASSIGNED");
                            registerNonXS("UNASSIGNED");
                            registerNonXS("ALL");
                            RangeToken rangeTokenCreateRange3 = createRange();
                            rangeTokenCreateRange3.mergeRanges(tokenArr[1]);
                            rangeTokenCreateRange3.mergeRanges(tokenArr[2]);
                            rangeTokenCreateRange3.mergeRanges(tokenArr[5]);
                            hashtable2.put("IsAlpha", rangeTokenCreateRange3);
                            hashtable3.put("IsAlpha", complementRanges(rangeTokenCreateRange3));
                            registerNonXS("IsAlpha");
                            RangeToken rangeTokenCreateRange4 = createRange();
                            rangeTokenCreateRange4.mergeRanges(rangeTokenCreateRange3);
                            rangeTokenCreateRange4.mergeRanges(tokenArr[9]);
                            hashtable2.put("IsAlnum", rangeTokenCreateRange4);
                            hashtable3.put("IsAlnum", complementRanges(rangeTokenCreateRange4));
                            registerNonXS("IsAlnum");
                            RangeToken rangeTokenCreateRange5 = createRange();
                            rangeTokenCreateRange5.mergeRanges(token_spaces);
                            rangeTokenCreateRange5.mergeRanges(tokenArr[34]);
                            hashtable2.put("IsSpace", rangeTokenCreateRange5);
                            hashtable3.put("IsSpace", complementRanges(rangeTokenCreateRange5));
                            registerNonXS("IsSpace");
                            RangeToken rangeTokenCreateRange6 = createRange();
                            rangeTokenCreateRange6.mergeRanges(rangeTokenCreateRange4);
                            rangeTokenCreateRange6.addRange(95, 95);
                            hashtable2.put("IsWord", rangeTokenCreateRange6);
                            hashtable3.put("IsWord", complementRanges(rangeTokenCreateRange6));
                            registerNonXS("IsWord");
                            RangeToken rangeTokenCreateRange7 = createRange();
                            rangeTokenCreateRange7.addRange(0, 127);
                            hashtable2.put("IsASCII", rangeTokenCreateRange7);
                            hashtable3.put("IsASCII", complementRanges(rangeTokenCreateRange7));
                            registerNonXS("IsASCII");
                            RangeToken rangeTokenCreateRange8 = createRange();
                            rangeTokenCreateRange8.mergeRanges(tokenArr[35]);
                            rangeTokenCreateRange8.addRange(32, 32);
                            hashtable2.put("IsGraph", complementRanges(rangeTokenCreateRange8));
                            hashtable3.put("IsGraph", rangeTokenCreateRange8);
                            registerNonXS("IsGraph");
                            RangeToken rangeTokenCreateRange9 = createRange();
                            rangeTokenCreateRange9.addRange(48, 57);
                            rangeTokenCreateRange9.addRange(65, 70);
                            rangeTokenCreateRange9.addRange(97, 102);
                            hashtable2.put("IsXDigit", complementRanges(rangeTokenCreateRange9));
                            hashtable3.put("IsXDigit", rangeTokenCreateRange9);
                            registerNonXS("IsXDigit");
                            setAlias("IsDigit", "Nd", true);
                            setAlias("IsUpper", "Lu", true);
                            setAlias("IsLower", "Ll", true);
                            setAlias("IsCntrl", "C", true);
                            setAlias("IsPrint", "C", false);
                            setAlias("IsPunct", "P", true);
                            registerNonXS("IsDigit");
                            registerNonXS("IsUpper");
                            registerNonXS("IsLower");
                            registerNonXS("IsCntrl");
                            registerNonXS("IsPrint");
                            registerNonXS("IsPunct");
                            setAlias("alpha", "IsAlpha", true);
                            setAlias("alnum", "IsAlnum", true);
                            setAlias("ascii", "IsASCII", true);
                            setAlias("cntrl", "IsCntrl", true);
                            setAlias("digit", "IsDigit", true);
                            setAlias("graph", "IsGraph", true);
                            setAlias("lower", "IsLower", true);
                            setAlias("print", "IsPrint", true);
                            setAlias("punct", "IsPunct", true);
                            setAlias("space", "IsSpace", true);
                            setAlias("upper", "IsUpper", true);
                            setAlias("word", "IsWord", true);
                            setAlias("xdigit", "IsXDigit", true);
                            registerNonXS("alpha");
                            registerNonXS("alnum");
                            registerNonXS("ascii");
                            registerNonXS("cntrl");
                            registerNonXS("digit");
                            registerNonXS("graph");
                            registerNonXS("lower");
                            registerNonXS("print");
                            registerNonXS("punct");
                            registerNonXS("space");
                            registerNonXS("upper");
                            registerNonXS("word");
                            registerNonXS("xdigit");
                        }
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            break;
        }
        return z10 ? (RangeToken) categories.get(str) : (RangeToken) categories2.get(str);
    }

    public static RangeToken getRange(String str, boolean z10, boolean z11) {
        RangeToken range = getRange(str, z10);
        if (z11 && range != null && isRegisterNonXS(str)) {
            return null;
        }
        return range;
    }

    public static boolean isRegisterNonXS(String str) {
        Hashtable hashtable = nonxs;
        if (hashtable == null) {
            return false;
        }
        return hashtable.containsKey(str);
    }

    private static final boolean isSet(int i10, int i11) {
        return (i10 & i11) == i11;
    }

    private final boolean isShorterThan(Token token) {
        if (token == null) {
            return false;
        }
        if (this.type != 10) {
            throw new RuntimeException("Internal Error: Illegal type: " + this.type);
        }
        int length = getString().length();
        if (token.type == 10) {
            return length < token.getString().length();
        }
        throw new RuntimeException("Internal Error: Illegal type: " + token.type);
    }

    public static void registerNonXS(String str) {
        if (nonxs == null) {
            nonxs = new Hashtable();
        }
        nonxs.put(str, str);
    }

    private static void setAlias(String str, String str2, boolean z10) {
        Hashtable hashtable = categories;
        Token token = (Token) hashtable.get(str2);
        Hashtable hashtable2 = categories2;
        Token token2 = (Token) hashtable2.get(str2);
        if (z10) {
            hashtable.put(str, token);
            hashtable2.put(str, token2);
        } else {
            hashtable2.put(str, token);
            hashtable.put(str, token2);
        }
    }

    public void addChild(Token token) {
        throw new RuntimeException("Not supported.");
    }

    public void addRange(int i10, int i11) {
        throw new RuntimeException("Not supported.");
    }

    public final int analyzeFirstCharacter(RangeToken rangeToken, int i10) {
        int i11 = this.type;
        switch (i11) {
            case 0:
                int i12 = getChar();
                rangeToken.addRange(i12, i12);
                if (i12 < 65536 && isSet(i10, 2)) {
                    char upperCase = Character.toUpperCase((char) i12);
                    rangeToken.addRange(upperCase, upperCase);
                    char lowerCase = Character.toLowerCase(upperCase);
                    rangeToken.addRange(lowerCase, lowerCase);
                }
                return 1;
            case 1:
                int iAnalyzeFirstCharacter = 0;
                for (int i13 = 0; i13 < size(); i13++) {
                    iAnalyzeFirstCharacter = getChild(i13).analyzeFirstCharacter(rangeToken, i10);
                    if (iAnalyzeFirstCharacter != 0) {
                        return iAnalyzeFirstCharacter;
                    }
                }
                return iAnalyzeFirstCharacter;
            case 2:
                if (size() == 0) {
                    return 0;
                }
                int iAnalyzeFirstCharacter2 = 0;
                boolean z10 = false;
                for (int i14 = 0; i14 < size() && (iAnalyzeFirstCharacter2 = getChild(i14).analyzeFirstCharacter(rangeToken, i10)) != 2; i14++) {
                    if (iAnalyzeFirstCharacter2 == 0) {
                        z10 = true;
                    }
                }
                if (z10) {
                    return 0;
                }
                return iAnalyzeFirstCharacter2;
            case 3:
            case 9:
                getChild(0).analyzeFirstCharacter(rangeToken, i10);
                return 0;
            case 4:
                if (isSet(i10, 2)) {
                    rangeToken.mergeRanges(((RangeToken) this).getCaseInsensitiveToken());
                } else {
                    rangeToken.mergeRanges(this);
                }
                return 1;
            case 5:
                if (isSet(i10, 2)) {
                    rangeToken.mergeRanges(complementRanges(((RangeToken) this).getCaseInsensitiveToken()));
                } else {
                    rangeToken.mergeRanges(complementRanges(this));
                }
                return 1;
            case 6:
                break;
            case 7:
            case 8:
                return 0;
            case 10:
                int iCharAt = getString().charAt(0);
                if (REUtil.isHighSurrogate(iCharAt) && getString().length() >= 2) {
                    char cCharAt = getString().charAt(1);
                    if (REUtil.isLowSurrogate(cCharAt)) {
                        iCharAt = REUtil.composeFromSurrogates(iCharAt, cCharAt);
                    }
                }
                rangeToken.addRange(iCharAt, iCharAt);
                if (iCharAt < 65536 && isSet(i10, 2)) {
                    char upperCase2 = Character.toUpperCase((char) iCharAt);
                    rangeToken.addRange(upperCase2, upperCase2);
                    char lowerCase2 = Character.toLowerCase(upperCase2);
                    rangeToken.addRange(lowerCase2, lowerCase2);
                }
                return 1;
            case 11:
                isSet(i10, 4);
                return 0;
            case 12:
                rangeToken.addRange(0, 1114111);
                return 2;
            default:
                switch (i11) {
                    case 20:
                    case 21:
                    case 22:
                    case 23:
                        return 0;
                    case 24:
                        break;
                    case 25:
                        ModifierToken modifierToken = (ModifierToken) this;
                        return getChild(0).analyzeFirstCharacter(rangeToken, (i10 | modifierToken.getOptions()) & (~modifierToken.getOptionsMask()));
                    case 26:
                        int iAnalyzeFirstCharacter3 = getChild(0).analyzeFirstCharacter(rangeToken, i10);
                        if (size() == 1) {
                            return 0;
                        }
                        if (iAnalyzeFirstCharacter3 == 2) {
                            return iAnalyzeFirstCharacter3;
                        }
                        int iAnalyzeFirstCharacter4 = getChild(1).analyzeFirstCharacter(rangeToken, i10);
                        if (iAnalyzeFirstCharacter4 == 2) {
                            return iAnalyzeFirstCharacter4;
                        }
                        return (iAnalyzeFirstCharacter3 == 0 || iAnalyzeFirstCharacter4 == 0) ? 0 : 1;
                    default:
                        throw new RuntimeException("Token#analyzeHeadCharacter(): Invalid Type: " + this.type);
                }
                break;
        }
        return getChild(0).analyzeFirstCharacter(rangeToken, i10);
    }

    public void compactRanges() {
        throw new RuntimeException("Not supported.");
    }

    /* JADX WARN: Code duplicated, block: B:11:0x003b  */
    /* JADX WARN: Code duplicated, block: B:13:0x0043  */
    public final void findFixedString(FixedStringContainer fixedStringContainer, int i10) {
        int i11 = this.type;
        Token token = null;
        switch (i11) {
            case 0:
                fixedStringContainer.token = null;
                return;
            case 1:
                int i12 = 0;
                for (int i13 = 0; i13 < size(); i13++) {
                    getChild(i13).findFixedString(fixedStringContainer, i10);
                    if (token == null || token.isShorterThan(fixedStringContainer.token)) {
                        token = fixedStringContainer.token;
                        i12 = fixedStringContainer.options;
                    }
                }
                fixedStringContainer.token = token;
                fixedStringContainer.options = i12;
                return;
            case 2:
            case 3:
            case 4:
            case 5:
            case 7:
            case 8:
            case 9:
            case 11:
            case 12:
                fixedStringContainer.token = null;
                return;
            case 6:
                getChild(0).findFixedString(fixedStringContainer, i10);
                return;
            case 10:
                fixedStringContainer.token = this;
                fixedStringContainer.options = i10;
                return;
            default:
                switch (i11) {
                    case 20:
                    case 21:
                    case 22:
                    case 23:
                    case 26:
                        fixedStringContainer.token = null;
                        return;
                    case 24:
                        getChild(0).findFixedString(fixedStringContainer, i10);
                        return;
                    case 25:
                        ModifierToken modifierToken = (ModifierToken) this;
                        getChild(0).findFixedString(fixedStringContainer, (i10 | modifierToken.getOptions()) & (~modifierToken.getOptionsMask()));
                        return;
                    default:
                        throw new RuntimeException("Token#findFixedString(): Invalid Type: " + this.type);
                }
        }
    }

    public int getChar() {
        return -1;
    }

    public Token getChild(int i10) {
        return null;
    }

    public int getMax() {
        return -1;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x002d  */
    /* JADX WARN: Code duplicated, block: B:21:0x004e  */
    /* JADX WARN: Code duplicated, block: B:23:0x0054 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:24:0x0055  */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Not found exit edge by exit block: B:25:0x005d
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.checkLoopExits(LoopRegionMaker.java:272)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.makeLoopRegion(LoopRegionMaker.java:237)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:80)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:117)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.addCases(SwitchRegionMaker.java:127)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.process(SwitchRegionMaker.java:75)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:115)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.addCases(SwitchRegionMaker.java:127)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.process(SwitchRegionMaker.java:75)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:115)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeMthRegion(RegionMaker.java:49)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:25)
        */
    public final int getMaxLength() {
        /*
            r4 = this;
            int r0 = r4.type
            r1 = 1
            r2 = -1
            r3 = 0
            switch(r0) {
                case 0: goto L90;
                case 1: goto L77;
                case 2: goto L4e;
                case 3: goto L38;
                case 4: goto L36;
                case 5: goto L36;
                case 6: goto L2d;
                case 7: goto L2c;
                case 8: goto L2c;
                case 9: goto L38;
                case 10: goto L23;
                case 11: goto L36;
                case 12: goto L22;
                default: goto L8;
            }
        L8:
            switch(r0) {
                case 20: goto L21;
                case 21: goto L21;
                case 22: goto L21;
                case 23: goto L21;
                case 24: goto L2d;
                case 25: goto L2d;
                case 26: goto L4e;
                default: goto Lb;
            }
        Lb:
            java.lang.RuntimeException r0 = new java.lang.RuntimeException
            java.lang.StringBuilder r1 = new java.lang.StringBuilder
            java.lang.String r2 = "Token#getMaxLength(): Invalid Type: "
            r1.<init>(r2)
            int r2 = r4.type
            r1.append(r2)
            java.lang.String r1 = r1.toString()
            r0.<init>(r1)
            throw r0
        L21:
            return r3
        L22:
            return r2
        L23:
            java.lang.String r0 = r4.getString()
            int r0 = r0.length()
            return r0
        L2c:
            return r3
        L2d:
            com.ctc.wstx.shaded.msv_core.datatype.regexp.Token r0 = r4.getChild(r3)
            int r0 = r0.getMaxLength()
            return r0
        L36:
            r0 = 2
            return r0
        L38:
            int r0 = r4.getMax()
            if (r0 < 0) goto L4d
            int r0 = r4.getMax()
            com.ctc.wstx.shaded.msv_core.datatype.regexp.Token r1 = r4.getChild(r3)
            int r1 = r1.getMaxLength()
            int r0 = r0 * r1
            return r0
        L4d:
            return r2
        L4e:
            int r0 = r4.size()
            if (r0 != 0) goto L55
            return r3
        L55:
            com.ctc.wstx.shaded.msv_core.datatype.regexp.Token r0 = r4.getChild(r3)
            int r0 = r0.getMaxLength()
        L5d:
            if (r0 < 0) goto L76
            int r3 = r4.size()
            if (r1 >= r3) goto L76
            com.ctc.wstx.shaded.msv_core.datatype.regexp.Token r3 = r4.getChild(r1)
            int r3 = r3.getMaxLength()
            if (r3 >= 0) goto L70
            return r2
        L70:
            if (r3 <= r0) goto L73
            r0 = r3
        L73:
            int r1 = r1 + 1
            goto L5d
        L76:
            return r0
        L77:
            r0 = 0
        L78:
            int r1 = r4.size()
            if (r3 >= r1) goto L8f
            com.ctc.wstx.shaded.msv_core.datatype.regexp.Token r1 = r4.getChild(r3)
            int r1 = r1.getMaxLength()     // Catch: java.lang.Throwable -> L8d
            if (r1 >= 0) goto L89
            return r2
        L89:
            int r0 = r0 + r1
            int r3 = r3 + 1
            goto L78
        L8d:
            r0 = move-exception
            throw r0
        L8f:
            return r0
        L90:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ctc.wstx.shaded.msv_core.datatype.regexp.Token.getMaxLength():int");
    }

    public int getMin() {
        return -1;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x002b  */
    /* JADX WARN: Code duplicated, block: B:18:0x004a  */
    /* JADX WARN: Code duplicated, block: B:20:0x0050 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:21:0x0051  */
    /* JADX WARN: Code duplicated, block: B:24:0x005f  */
    /* JADX WARN: Code duplicated, block: B:26:0x0069  */
    /* JADX WARN: Code duplicated, block: B:43:0x006a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0020 A[RETURN] */
    public final int getMinLength() {
        int minLength;
        int minLength2;
        int i10 = this.type;
        switch (i10) {
            case 0:
            case 4:
            case 5:
            case 11:
                return 1;
            case 1:
                int minLength3 = 0;
                for (int i11 = 0; i11 < size(); i11++) {
                    minLength3 += getChild(i11).getMinLength();
                }
                return minLength3;
            case 2:
                if (size() == 0) {
                    return 0;
                }
                minLength = getChild(0).getMinLength();
                for (int i12 = 1; i12 < size(); i12++) {
                    minLength2 = getChild(i12).getMinLength();
                    if (minLength2 < minLength) {
                        minLength = minLength2;
                    }
                }
                return minLength;
            case 3:
            case 9:
                if (getMin() >= 0) {
                    return getMin() * getChild(0).getMinLength();
                }
                return 0;
            case 6:
                return getChild(0).getMinLength();
            case 7:
            case 8:
                return 0;
            case 10:
                return getString().length();
            case 12:
                return 0;
            default:
                switch (i10) {
                    case 20:
                    case 21:
                    case 22:
                    case 23:
                        return 0;
                    case 24:
                    case 25:
                        return getChild(0).getMinLength();
                    case 26:
                        if (size() == 0) {
                            return 0;
                        }
                        minLength = getChild(0).getMinLength();
                        while (i12 < size()) {
                            minLength2 = getChild(i12).getMinLength();
                            if (minLength2 < minLength) {
                                minLength = minLength2;
                            }
                        }
                        return minLength;
                    default:
                        throw new RuntimeException("Token#getMinLength(): Invalid Type: " + this.type);
                }
        }
    }

    public int getParenNumber() {
        return 0;
    }

    public int getReferenceNumber() {
        return 0;
    }

    public String getString() {
        return null;
    }

    public void intersectRanges(Token token) {
        throw new RuntimeException("Not supported.");
    }

    public boolean match(int i10) {
        throw new RuntimeException("NFAArrow#match(): Internal error: " + this.type);
    }

    public void mergeRanges(Token token) {
        throw new RuntimeException("Not supported.");
    }

    public void setMax(int i10) {
    }

    public void setMin(int i10) {
    }

    public int size() {
        return 0;
    }

    public void sortRanges() {
        throw new RuntimeException("Not supported.");
    }

    public void subtractRanges(Token token) {
        throw new RuntimeException("Not supported.");
    }

    public String toString() {
        return toString(0);
    }

    public String toString(int i10) {
        return this.type == 11 ? "." : "";
    }
}
