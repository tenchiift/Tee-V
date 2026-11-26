###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Token (com.ctc.wstx.shaded.msv_core.datatype.regexp.Token)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field static final ANCHOR:I = 0x8

.field static final BACKREFERENCE:I = 0xc

.field static final CHAR:I = 0x0

.field static final CHAR_FINAL_QUOTE:I = 0x1e

.field static final CHAR_INIT_QUOTE:I = 0x1d

.field static final CHAR_LETTER:I = 0x1f

.field static final CHAR_MARK:I = 0x20

.field static final CHAR_NUMBER:I = 0x21

.field static final CHAR_OTHER:I = 0x23

.field static final CHAR_PUNCTUATION:I = 0x24

.field static final CHAR_SEPARATOR:I = 0x22

.field static final CHAR_SYMBOL:I = 0x25

.field static final CLOSURE:I = 0x3

.field static final CONCAT:I = 0x1

.field static final CONDITION:I = 0x1a

.field static final COUNTTOKENS:Z = true

.field static final DOT:I = 0xb

.field static final EMPTY:I = 0x7

.field static final FC_ANY:I = 0x2

.field static final FC_CONTINUE:I = 0x0

.field static final FC_TERMINAL:I = 0x1

.field static final INDEPENDENT:I = 0x18

.field static final LOOKAHEAD:I = 0x14

.field static final LOOKBEHIND:I = 0x16

.field static final MODIFIERGROUP:I = 0x19

.field static final NEGATIVELOOKAHEAD:I = 0x15

.field static final NEGATIVELOOKBEHIND:I = 0x17

.field private static final NONBMP_BLOCK_START:I = 0x54

.field static final NONGREEDYCLOSURE:I = 0x9

.field static final NRANGE:I = 0x5

.field static final PAREN:I = 0x6

.field static final RANGE:I = 0x4

.field static final STRING:I = 0xa

.field static final UNION:I = 0x2

.field static final UTF16_MAX:I = 0x10ffff

.field private static final blockNames:[Ljava/lang/String;

.field static final blockRanges:Ljava/lang/String; = "\u0000\u007f\u0080\u00ff\u0100\u017f\u0180\u024f\u0250\u02af\u02b0\u02ff\u0300\u036f\u0370\u03ff\u0400\u04ff\u0530\u058f\u0590\u05ff\u0600\u06ff\u0700\u074f\u0780\u07bf\u0900\u097f\u0980\u09ff\u0a00\u0a7f\u0a80\u0aff\u0b00\u0b7f\u0b80\u0bff\u0c00\u0c7f\u0c80\u0cff\u0d00\u0d7f\u0d80\u0dff\u0e00\u0e7f\u0e80\u0eff\u0f00\u0fff\u1000\u109f\u10a0\u10ff\u1100\u11ff\u1200\u137f\u13a0\u13ff\u1400\u167f\u1680\u169f\u16a0\u16ff\u1780\u17ff\u1800\u18af\u1e00\u1eff\u1f00\u1fff\u2000\u206f\u2070\u209f\u20a0\u20cf\u20d0\u20ff\u2100\u214f\u2150\u218f\u2190\u21ff\u2200\u22ff\u2300\u23ff\u2400\u243f\u2440\u245f\u2460\u24ff\u2500\u257f\u2580\u259f\u25a0\u25ff\u2600\u26ff\u2700\u27bf\u2800\u28ff\u2e80\u2eff\u2f00\u2fdf\u2ff0\u2fff\u3000\u303f\u3040\u309f\u30a0\u30ff\u3100\u312f\u3130\u318f\u3190\u319f\u31a0\u31bf\u3200\u32ff\u3300\u33ff\u3400\u4db5\u4e00\u9fff\ua000\ua48f\ua490\ua4cf\uac00\ud7a3\ue000\uf8ff\uf900\ufaff\ufb00\ufb4f\ufb50\ufdff\ufe20\ufe2f\ufe30\ufe4f\ufe50\ufe6f\ufe70\ufefe\ufeff\ufeff\uff00\uffef"

.field private static final categories:Ljava/util/Hashtable;

.field private static final categories2:Ljava/util/Hashtable;

.field private static final categoryNames:[Ljava/lang/String;

.field static final nonBMPBlockRanges:[I

.field static nonxs:Ljava/util/Hashtable; = null

.field static token_0to9:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field private static token_ccs:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_dot:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_empty:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field private static token_grapheme:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_linebeginning:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_linebeginning2:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_lineend:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_not_0to9:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_not_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_not_wordchars:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_not_wordedge:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_stringbeginning:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_stringend:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_stringend2:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_wordbeginning:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_wordchars:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_wordedge:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static token_wordend:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token; = null

.field static tokens:I = 0x0

.field static final viramaString:Ljava/lang/String; = "\u094d\u09cd\u0a4d\u0acd\u0b4d\u0bcd\u0c4d\u0ccd\u0d4d\u0e3a\u0f84"


# instance fields
.field type:I


# direct methods
.method static constructor <clinit>()V
    .registers 94

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;-><init>(I)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_empty:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v0, 0x5e

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createAnchor(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_linebeginning:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v0, 0x40

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createAnchor(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_linebeginning2:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v0, 0x24

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createAnchor(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_lineend:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v0, 0x41

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createAnchor(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v1

    sput-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_stringbeginning:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v1, 0x7a

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createAnchor(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v2

    sput-object v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_stringend:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v2, 0x5a

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createAnchor(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v3

    sput-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_stringend2:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v3, 0x62

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createAnchor(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v3

    sput-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_wordedge:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v3, 0x42

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createAnchor(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v3

    sput-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_not_wordedge:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v3, 0x3c

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createAnchor(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v3

    sput-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_wordbeginning:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v3, 0x3e

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createAnchor(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v3

    sput-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_wordend:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v4, 0xb

    invoke-direct {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;-><init>(I)V

    sput-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_dot:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v3

    sput-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_0to9:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v4, 0x30

    const/16 v5, 0x39

    invoke-virtual {v3, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v3

    sput-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_wordchars:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v3, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_wordchars:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v3, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_wordchars:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v2, 0x5f

    invoke-virtual {v0, v2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_wordchars:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v2, 0x61

    invoke-virtual {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v1, 0x9

    invoke-virtual {v0, v1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v1, 0xa

    invoke-virtual {v0, v1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v1, 0xc

    invoke-virtual {v0, v1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v1, 0xd

    invoke-virtual {v0, v1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/16 v1, 0x20

    invoke-virtual {v0, v1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_0to9:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_not_0to9:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_wordchars:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_not_wordchars:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_not_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categories:Ljava/util/Hashtable;

    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categories2:Ljava/util/Hashtable;

    const-string v37, "P"

    const-string v38, "S"

    const-string v1, "Cn"

    const-string v2, "Lu"

    const-string v3, "Ll"

    const-string v4, "Lt"

    const-string v5, "Lm"

    const-string v6, "Lo"

    const-string v7, "Mn"

    const-string v8, "Me"

    const-string v9, "Mc"

    const-string v10, "Nd"

    const-string v11, "Nl"

    const-string v12, "No"

    const-string v13, "Zs"

    const-string v14, "Zl"

    const-string v15, "Zp"

    const-string v16, "Cc"

    const-string v17, "Cf"

    const/16 v18, 0x0

    const-string v19, "Co"

    const-string v20, "Cs"

    const-string v21, "Pd"

    const-string v22, "Ps"

    const-string v23, "Pe"

    const-string v24, "Pc"

    const-string v25, "Po"

    const-string v26, "Sm"

    const-string v27, "Sc"

    const-string v28, "Sk"

    const-string v29, "So"

    const-string v30, "Pi"

    const-string v31, "Pf"

    const-string v32, "L"

    const-string v33, "M"

    const-string v34, "N"

    const-string v35, "Z"

    const-string v36, "C"

    filled-new-array/range {v1 .. v38}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categoryNames:[Ljava/lang/String;

    const-string v92, "CJK Compatibility Ideographs Supplement"

    const-string v93, "Tags"

    const-string v1, "Basic Latin"

    const-string v2, "Latin-1 Supplement"

    const-string v3, "Latin Extended-A"

    const-string v4, "Latin Extended-B"

    const-string v5, "IPA Extensions"

    const-string v6, "Spacing Modifier Letters"

    const-string v7, "Combining Diacritical Marks"

    const-string v8, "Greek"

    const-string v9, "Cyrillic"

    const-string v10, "Armenian"

    const-string v11, "Hebrew"

    const-string v12, "Arabic"

    const-string v13, "Syriac"

    const-string v14, "Thaana"

    const-string v15, "Devanagari"

    const-string v16, "Bengali"

    const-string v17, "Gurmukhi"

    const-string v18, "Gujarati"

    const-string v19, "Oriya"

    const-string v20, "Tamil"

    const-string v21, "Telugu"

    const-string v22, "Kannada"

    const-string v23, "Malayalam"

    const-string v24, "Sinhala"

    const-string v25, "Thai"

    const-string v26, "Lao"

    const-string v27, "Tibetan"

    const-string v28, "Myanmar"

    const-string v29, "Georgian"

    const-string v30, "Hangul Jamo"

    const-string v31, "Ethiopic"

    const-string v32, "Cherokee"

    const-string v33, "Unified Canadian Aboriginal Syllabics"

    const-string v34, "Ogham"

    const-string v35, "Runic"

    const-string v36, "Khmer"

    const-string v37, "Mongolian"

    const-string v38, "Latin Extended Additional"

    const-string v39, "Greek Extended"

    const-string v40, "General Punctuation"

    const-string v41, "Superscripts and Subscripts"

    const-string v42, "Currency Symbols"

    const-string v43, "Combining Marks for Symbols"

    const-string v44, "Letterlike Symbols"

    const-string v45, "Number Forms"

    const-string v46, "Arrows"

    const-string v47, "Mathematical Operators"

    const-string v48, "Miscellaneous Technical"

    const-string v49, "Control Pictures"

    const-string v50, "Optical Character Recognition"

    const-string v51, "Enclosed Alphanumerics"

    const-string v52, "Box Drawing"

    const-string v53, "Block Elements"

    const-string v54, "Geometric Shapes"

    const-string v55, "Miscellaneous Symbols"

    const-string v56, "Dingbats"

    const-string v57, "Braille Patterns"

    const-string v58, "CJK Radicals Supplement"

    const-string v59, "Kangxi Radicals"

    const-string v60, "Ideographic Description Characters"

    const-string v61, "CJK Symbols and Punctuation"

    const-string v62, "Hiragana"

    const-string v63, "Katakana"

    const-string v64, "Bopomofo"

    const-string v65, "Hangul Compatibility Jamo"

    const-string v66, "Kanbun"

    const-string v67, "Bopomofo Extended"

    const-string v68, "Enclosed CJK Letters and Months"

    const-string v69, "CJK Compatibility"

    const-string v70, "CJK Unified Ideographs Extension A"

    const-string v71, "CJK Unified Ideographs"

    const-string v72, "Yi Syllables"

    const-string v73, "Yi Radicals"

    const-string v74, "Hangul Syllables"

    const-string v75, "Private Use"

    const-string v76, "CJK Compatibility Ideographs"

    const-string v77, "Alphabetic Presentation Forms"

    const-string v78, "Arabic Presentation Forms-A"

    const-string v79, "Combining Half Marks"

    const-string v80, "CJK Compatibility Forms"

    const-string v81, "Small Form Variants"

    const-string v82, "Arabic Presentation Forms-B"

    const-string v83, "Specials"

    const-string v84, "Halfwidth and Fullwidth Forms"

    const-string v85, "Old Italic"

    const-string v86, "Gothic"

    const-string v87, "Deseret"

    const-string v88, "Byzantine Musical Symbols"

    const-string v89, "Musical Symbols"

    const-string v90, "Mathematical Alphanumeric Symbols"

    const-string v91, "CJK Unified Ideographs Extension B"

    filled-new-array/range {v1 .. v93}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->blockNames:[Ljava/lang/String;

    const/16 v0, 0x12

    new-array v0, v0, [I

    fill-array-data v0, :array_1fa

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->nonBMPBlockRanges:[I

    const/4 v0, 0x0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->nonxs:Ljava/util/Hashtable;

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_grapheme:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_ccs:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-void

    :array_1fa
    .array-data 4
        0x10300
        0x1032f
        0x10330
        0x1034f
        0x10400
        0x1044f
        0x1d000
        0x1d0ff
        0x1d100
        0x1d1ff
        0x1d400
        0x1d7ff
        0x20000
        0x2a6d6
        0x2f800
        0x2fa1f
        0xe0000
        0xe007f
    .end array-data
.end method

.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    return-void
.end method

.method public static complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 1

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object p0

    return-object p0
.end method

.method private static createAnchor(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;
    .registers 3

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    const/16 v1, 0x8

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;-><init>(II)V

    return-object v0
.end method

.method public static createBackReference(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;
    .registers 4

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;

    const/16 v1, 0xc

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;-><init>(ILjava/lang/String;I)V

    return-object v0
.end method

.method public static createChar(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;
    .registers 3

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;-><init>(II)V

    return-object v0
.end method

.method public static createClosure(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;
    .registers 3

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;-><init>(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    return-object v0
.end method

.method public static createConcat(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;
    .registers 3

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    return-object v0
.end method

.method public static createConcat()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;
    .registers 2

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;-><init>(I)V

    return-object v0
.end method

.method public static createCondition(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;
    .registers 5

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;-><init>(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    return-object v0
.end method

.method public static createEmpty()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_empty:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object v0
.end method

.method public static createLook(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;
    .registers 4

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;-><init>(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;I)V

    return-object v0
.end method

.method public static createModifierGroup(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;II)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;
    .registers 4

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;

    invoke-direct {v0, p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;II)V

    return-object v0
.end method

.method public static createNGClosure(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;
    .registers 3

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;

    const/16 v1, 0x9

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;-><init>(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    return-object v0
.end method

.method public static createNRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;
    .registers 2

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;-><init>(I)V

    return-object v0
.end method

.method public static createParen(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;
    .registers 4

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;

    const/4 v1, 0x6

    invoke-direct {v0, v1, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;-><init>(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;I)V

    return-object v0
.end method

.method public static createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;
    .registers 2

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;-><init>(I)V

    return-object v0
.end method

.method public static createString(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;
    .registers 4

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;

    const/16 v1, 0xa

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;-><init>(ILjava/lang/String;I)V

    return-object v0
.end method

.method public static createUnion()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;
    .registers 2

    sget v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->tokens:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;-><init>(I)V

    return-object v0
.end method

.method public static declared-synchronized getCombiningCharacterSequence()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 4

    const-class v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_ccs:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_23

    if-eqz v1, :cond_9

    monitor-exit v0

    return-object v1

    :cond_9
    :try_start_9
    const-string v1, "M"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createClosure(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;

    move-result-object v1

    const-string v2, "M"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createConcat(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;

    move-result-object v1

    sput-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_ccs:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    :try_end_21
    .catchall {:try_start_9 .. :try_end_21} :catchall_23

    monitor-exit v0

    return-object v1

    :catchall_23
    move-exception v1

    :try_start_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw v1
.end method

.method public static declared-synchronized getGraphemePattern()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 7

    const-class v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_grapheme:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_3d

    if-eqz v1, :cond_9

    monitor-exit v0

    return-object v1

    :cond_9
    :try_start_9
    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v1

    const-string v2, "ASSIGNED"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    const-string v2, "M"

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->subtractRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    const-string v2, "C"

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->subtractRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    const/4 v4, 0x0

    :goto_2e
    const/16 v5, 0xb

    if-ge v4, v5, :cond_3f

    const-string v5, "\u094d\u09cd\u0a4d\u0acd\u0b4d\u0bcd\u0c4d\u0ccd\u0d4d\u0e3a\u0f84"

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    invoke-virtual {v2, v4, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2e

    :catchall_3d
    move-exception v1

    goto :goto_88

    :cond_3f
    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v4

    const-string v5, "M"

    invoke-static {v5, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    const/16 v5, 0x1160

    const/16 v6, 0x11ff

    invoke-virtual {v4, v5, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    const v5, 0xff9e

    const v6, 0xff9f

    invoke-virtual {v4, v5, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createUnion()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;

    move-result-object v5

    invoke-virtual {v5, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_empty:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v5, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createUnion()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;

    move-result-object v1

    const-string v6, "L"

    invoke-static {v6, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createConcat(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    invoke-virtual {v1, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createClosure(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;

    move-result-object v1

    invoke-static {v5, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createConcat(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;

    move-result-object v1

    sput-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_grapheme:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    :try_end_86
    .catchall {:try_start_9 .. :try_end_86} :catchall_3d

    monitor-exit v0

    return-object v1

    :goto_88
    :try_start_88
    monitor-exit v0
    :try_end_89
    .catchall {:try_start_88 .. :try_end_89} :catchall_3d

    throw v1
.end method

.method public static getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;
    .registers 18

    move-object/from16 v0, p0

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categories:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->size()I

    move-result v2

    if-nez v2, :cond_380

    monitor-enter v1

    :try_start_b
    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categoryNames:[Ljava/lang/String;

    array-length v2, v2

    new-array v3, v2, [Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_12
    if-ge v5, v2, :cond_20

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v6

    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    :catchall_1d
    move-exception v0

    goto/16 :goto_37e

    :cond_20
    const/4 v5, 0x0

    :goto_21
    const/16 v6, 0x23

    const/16 v7, 0x22

    const/high16 v8, 0x10000

    const/16 v9, 0x20

    if-ge v5, v8, :cond_9c

    int-to-char v8, v5

    invoke-static {v8}, Ljava/lang/Character;->getType(C)I

    move-result v8

    const/16 v10, 0x15

    if-eq v8, v10, :cond_38

    const/16 v10, 0x16

    if-ne v8, v10, :cond_64

    :cond_38
    const/16 v10, 0xab

    if-eq v5, v10, :cond_50

    const/16 v10, 0x2018

    if-eq v5, v10, :cond_50

    const/16 v10, 0x201b

    if-eq v5, v10, :cond_50

    const/16 v10, 0x201c

    if-eq v5, v10, :cond_50

    const/16 v10, 0x201f

    if-eq v5, v10, :cond_50

    const/16 v10, 0x2039

    if-ne v5, v10, :cond_52

    :cond_50
    const/16 v8, 0x1d

    :cond_52
    const/16 v10, 0xbb

    if-eq v5, v10, :cond_62

    const/16 v10, 0x2019

    if-eq v5, v10, :cond_62

    const/16 v10, 0x201d

    if-eq v5, v10, :cond_62

    const/16 v10, 0x203a

    if-ne v5, v10, :cond_64

    :cond_62
    const/16 v8, 0x1e

    :cond_64
    aget-object v10, v3, v8

    invoke-virtual {v10, v5, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    packed-switch v8, :pswitch_data_394

    :pswitch_6c
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "org.apache.xerces.utils.regex.Token#getRange(): Unknown Unicode category: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_83
    const/16 v6, 0x25

    goto :goto_94

    :pswitch_86
    const/16 v6, 0x24

    goto :goto_94

    :pswitch_89
    const/16 v6, 0x22

    goto :goto_94

    :pswitch_8c
    const/16 v6, 0x21

    goto :goto_94

    :pswitch_8f
    const/16 v6, 0x20

    goto :goto_94

    :pswitch_92
    const/16 v6, 0x1f

    :goto_94
    :pswitch_94
    aget-object v6, v3, v6

    invoke-virtual {v6, v5, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_21

    :cond_9c
    aget-object v5, v3, v4

    const v10, 0x10ffff

    invoke-virtual {v5, v8, v10}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    const/4 v5, 0x0

    :goto_a5
    if-ge v5, v2, :cond_cd

    sget-object v11, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categoryNames:[Ljava/lang/String;

    aget-object v12, v11, v5

    if-eqz v12, :cond_ca

    if-nez v5, :cond_b4

    aget-object v12, v3, v5

    invoke-virtual {v12, v8, v10}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addRange(II)V

    :cond_b4
    sget-object v12, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categories:Ljava/util/Hashtable;

    aget-object v13, v11, v5

    aget-object v14, v3, v5

    invoke-virtual {v12, v13, v14}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v12, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categories2:Ljava/util/Hashtable;

    aget-object v11, v11, v5

    aget-object v13, v3, v5

    invoke-static {v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v13

    invoke-virtual {v12, v11, v13}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_ca
    add-int/lit8 v5, v5, 0x1

    goto :goto_a5

    :cond_cd
    new-instance v2, Ljava/lang/StringBuffer;

    const/16 v5, 0x32

    invoke-direct {v2, v5}, Ljava/lang/StringBuffer;-><init>(I)V

    const/4 v5, 0x0

    :goto_d5
    sget-object v8, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->blockNames:[Ljava/lang/String;

    array-length v11, v8

    const/4 v12, 0x2

    const/4 v13, 0x1

    if-ge v5, v11, :cond_173

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v11

    const/16 v14, 0x54

    if-ge v5, v14, :cond_f8

    mul-int/lit8 v12, v5, 0x2

    const-string v14, "\u0000\u007f\u0080\u00ff\u0100\u017f\u0180\u024f\u0250\u02af\u02b0\u02ff\u0300\u036f\u0370\u03ff\u0400\u04ff\u0530\u058f\u0590\u05ff\u0600\u06ff\u0700\u074f\u0780\u07bf\u0900\u097f\u0980\u09ff\u0a00\u0a7f\u0a80\u0aff\u0b00\u0b7f\u0b80\u0bff\u0c00\u0c7f\u0c80\u0cff\u0d00\u0d7f\u0d80\u0dff\u0e00\u0e7f\u0e80\u0eff\u0f00\u0fff\u1000\u109f\u10a0\u10ff\u1100\u11ff\u1200\u137f\u13a0\u13ff\u1400\u167f\u1680\u169f\u16a0\u16ff\u1780\u17ff\u1800\u18af\u1e00\u1eff\u1f00\u1fff\u2000\u206f\u2070\u209f\u20a0\u20cf\u20d0\u20ff\u2100\u214f\u2150\u218f\u2190\u21ff\u2200\u22ff\u2300\u23ff\u2400\u243f\u2440\u245f\u2460\u24ff\u2500\u257f\u2580\u259f\u25a0\u25ff\u2600\u26ff\u2700\u27bf\u2800\u28ff\u2e80\u2eff\u2f00\u2fdf\u2ff0\u2fff\u3000\u303f\u3040\u309f\u30a0\u30ff\u3100\u312f\u3130\u318f\u3190\u319f\u31a0\u31bf\u3200\u32ff\u3300\u33ff\u3400\u4db5\u4e00\u9fff\ua000\ua48f\ua490\ua4cf\uac00\ud7a3\ue000\uf8ff\uf900\ufaff\ufb00\ufb4f\ufb50\ufdff\ufe20\ufe2f\ufe30\ufe4f\ufe50\ufe6f\ufe70\ufefe\ufeff\ufeff\uff00\uffef"

    invoke-virtual {v14, v12}, Ljava/lang/String;->charAt(I)C

    move-result v14

    const-string v15, "\u0000\u007f\u0080\u00ff\u0100\u017f\u0180\u024f\u0250\u02af\u02b0\u02ff\u0300\u036f\u0370\u03ff\u0400\u04ff\u0530\u058f\u0590\u05ff\u0600\u06ff\u0700\u074f\u0780\u07bf\u0900\u097f\u0980\u09ff\u0a00\u0a7f\u0a80\u0aff\u0b00\u0b7f\u0b80\u0bff\u0c00\u0c7f\u0c80\u0cff\u0d00\u0d7f\u0d80\u0dff\u0e00\u0e7f\u0e80\u0eff\u0f00\u0fff\u1000\u109f\u10a0\u10ff\u1100\u11ff\u1200\u137f\u13a0\u13ff\u1400\u167f\u1680\u169f\u16a0\u16ff\u1780\u17ff\u1800\u18af\u1e00\u1eff\u1f00\u1fff\u2000\u206f\u2070\u209f\u20a0\u20cf\u20d0\u20ff\u2100\u214f\u2150\u218f\u2190\u21ff\u2200\u22ff\u2300\u23ff\u2400\u243f\u2440\u245f\u2460\u24ff\u2500\u257f\u2580\u259f\u25a0\u25ff\u2600\u26ff\u2700\u27bf\u2800\u28ff\u2e80\u2eff\u2f00\u2fdf\u2ff0\u2fff\u3000\u303f\u3040\u309f\u30a0\u30ff\u3100\u312f\u3130\u318f\u3190\u319f\u31a0\u31bf\u3200\u32ff\u3300\u33ff\u3400\u4db5\u4e00\u9fff\ua000\ua48f\ua490\ua4cf\uac00\ud7a3\ue000\uf8ff\uf900\ufaff\ufb00\ufb4f\ufb50\ufdff\ufe20\ufe2f\ufe30\ufe4f\ufe50\ufe6f\ufe70\ufefe\ufeff\ufeff\uff00\uffef"

    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v15, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-virtual {v11, v14, v12}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    goto :goto_107

    :cond_f8
    add-int/lit8 v14, v5, -0x54

    mul-int/lit8 v14, v14, 0x2

    sget-object v12, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->nonBMPBlockRanges:[I

    aget v15, v12, v14

    add-int/lit8 v14, v14, 0x1

    aget v12, v12, v14

    invoke-virtual {v11, v15, v12}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    :goto_107
    aget-object v8, v8, v5

    const-string v12, "Specials"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_11a

    const v12, 0xfff0

    const v14, 0xfffd

    invoke-virtual {v11, v12, v14}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    :cond_11a
    const-string v12, "Private Use"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_132

    const/high16 v12, 0xf0000

    const v14, 0xffffd

    invoke-virtual {v11, v12, v14}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    const/high16 v12, 0x100000

    const v14, 0x10fffd

    invoke-virtual {v11, v12, v14}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    :cond_132
    sget-object v12, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categories:Ljava/util/Hashtable;

    invoke-virtual {v12, v8, v11}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v12, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categories2:Ljava/util/Hashtable;

    invoke-static {v11}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v11

    invoke-virtual {v12, v8, v11}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->setLength(I)V

    const-string v11, "Is"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    if-ltz v11, :cond_165

    const/4 v11, 0x0

    :goto_14f
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v11, v12, :cond_168

    invoke-virtual {v8, v11}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-eq v12, v9, :cond_162

    invoke-virtual {v8, v11}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-virtual {v2, v12}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_162
    add-int/lit8 v11, v11, 0x1

    goto :goto_14f

    :cond_165
    invoke-virtual {v2, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_168
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v8, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_d5

    :cond_173
    const-string v2, "ASSIGNED"

    const-string v5, "Cn"

    invoke-static {v2, v5, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "UNASSIGNED"

    const-string v5, "Cn"

    invoke-static {v2, v5, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    invoke-virtual {v2, v4, v10}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    sget-object v5, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categories:Ljava/util/Hashtable;

    const-string v8, "ALL"

    invoke-virtual {v5, v8, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v8, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categories2:Ljava/util/Hashtable;

    const-string v10, "ALL"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v2

    invoke-virtual {v8, v10, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "ASSIGNED"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "UNASSIGNED"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "ALL"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    aget-object v10, v3, v13

    invoke-virtual {v2, v10}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    aget-object v10, v3, v12

    invoke-virtual {v2, v10}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    const/4 v10, 0x5

    aget-object v10, v3, v10

    invoke-virtual {v2, v10}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    const-string v10, "IsAlpha"

    invoke-virtual {v5, v10, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v10, "IsAlpha"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v10, "IsAlpha"

    invoke-static {v10}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v10

    invoke-virtual {v10, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    const/16 v2, 0x9

    aget-object v2, v3, v2

    invoke-virtual {v10, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    const-string v2, "IsAlnum"

    invoke-virtual {v5, v2, v10}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "IsAlnum"

    invoke-static {v10}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v11

    invoke-virtual {v8, v2, v11}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "IsAlnum"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    sget-object v11, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v2, v11}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    aget-object v7, v3, v7

    invoke-virtual {v2, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    const-string v7, "IsSpace"

    invoke-virtual {v5, v7, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v7, "IsSpace"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v2

    invoke-virtual {v8, v7, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "IsSpace"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    invoke-virtual {v2, v10}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    const/16 v7, 0x5f

    invoke-virtual {v2, v7, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    const-string v7, "IsWord"

    invoke-virtual {v5, v7, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v7, "IsWord"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v2

    invoke-virtual {v8, v7, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "IsWord"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    const/16 v7, 0x7f

    invoke-virtual {v2, v4, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    const-string v7, "IsASCII"

    invoke-virtual {v5, v7, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v7, "IsASCII"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v2

    invoke-virtual {v8, v7, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "IsASCII"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    aget-object v3, v3, v6

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    invoke-virtual {v2, v9, v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    const-string v3, "IsGraph"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "IsGraph"

    invoke-virtual {v8, v3, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "IsGraph"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    const/16 v3, 0x30

    const/16 v6, 0x39

    invoke-virtual {v2, v3, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    const/16 v3, 0x41

    const/16 v6, 0x46

    invoke-virtual {v2, v3, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    const/16 v3, 0x61

    const/16 v6, 0x66

    invoke-virtual {v2, v3, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    const-string v3, "IsXDigit"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "IsXDigit"

    invoke-virtual {v8, v3, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "IsXDigit"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "IsDigit"

    const-string v3, "Nd"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "IsUpper"

    const-string v3, "Lu"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "IsLower"

    const-string v3, "Ll"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "IsCntrl"

    const-string v3, "C"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "IsPrint"

    const-string v3, "C"

    invoke-static {v2, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "IsPunct"

    const-string v3, "P"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "IsDigit"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "IsUpper"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "IsLower"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "IsCntrl"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "IsPrint"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "IsPunct"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "alpha"

    const-string v3, "IsAlpha"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "alnum"

    const-string v3, "IsAlnum"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "ascii"

    const-string v3, "IsASCII"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "cntrl"

    const-string v3, "IsCntrl"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "digit"

    const-string v3, "IsDigit"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "graph"

    const-string v3, "IsGraph"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "lower"

    const-string v3, "IsLower"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "print"

    const-string v3, "IsPrint"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "punct"

    const-string v3, "IsPunct"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "space"

    const-string v3, "IsSpace"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "upper"

    const-string v3, "IsUpper"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "word"

    const-string v3, "IsWord"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "xdigit"

    const-string v3, "IsXDigit"

    invoke-static {v2, v3, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->setAlias(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v2, "alpha"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "alnum"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "ascii"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "cntrl"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "digit"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "graph"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "lower"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "print"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "punct"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "space"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "upper"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "word"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    const-string v2, "xdigit"

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->registerNonXS(Ljava/lang/String;)V

    monitor-exit v1

    goto :goto_380

    :goto_37e
    monitor-exit v1
    :try_end_37f
    .catchall {:try_start_b .. :try_end_37f} :catchall_1d

    throw v0

    :cond_380
    :goto_380
    if-eqz p1, :cond_38b

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categories:Ljava/util/Hashtable;

    invoke-virtual {v1, v0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    return-object v0

    :cond_38b
    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categories2:Ljava/util/Hashtable;

    invoke-virtual {v1, v0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    return-object v0

    :pswitch_data_394
    .packed-switch 0x0
        :pswitch_94
        :pswitch_92
        :pswitch_92
        :pswitch_92
        :pswitch_92
        :pswitch_92
        :pswitch_8f
        :pswitch_8f
        :pswitch_8f
        :pswitch_8c
        :pswitch_8c
        :pswitch_8c
        :pswitch_89
        :pswitch_89
        :pswitch_89
        :pswitch_94
        :pswitch_94
        :pswitch_6c
        :pswitch_94
        :pswitch_94
        :pswitch_86
        :pswitch_86
        :pswitch_86
        :pswitch_86
        :pswitch_86
        :pswitch_83
        :pswitch_83
        :pswitch_83
        :pswitch_83
        :pswitch_86
        :pswitch_86
    .end packed-switch
.end method

.method public static getRange(Ljava/lang/String;ZZ)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;
    .registers 3

    invoke-static {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object p1

    if-eqz p2, :cond_10

    if-eqz p1, :cond_10

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->isRegisterNonXS(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x0

    return-object p0

    :cond_10
    return-object p1
.end method

.method public static isRegisterNonXS(Ljava/lang/String;)Z
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->nonxs:Ljava/util/Hashtable;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    invoke-virtual {v0, p0}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static final isSet(II)Z
    .registers 2

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method private final isShorterThan(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const-string v2, "Internal Error: Illegal type: "

    const/16 v3, 0xa

    if-ne v1, v3, :cond_39

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    iget v4, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    if-ne v4, v3, :cond_25

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v1, p1, :cond_24

    const/4 p1, 0x1

    return p1

    :cond_24
    return v0

    :cond_25
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_39
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static registerNonXS(Ljava/lang/String;)V
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->nonxs:Ljava/util/Hashtable;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->nonxs:Ljava/util/Hashtable;

    :cond_b
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->nonxs:Ljava/util/Hashtable;

    invoke-virtual {v0, p0, p0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static setAlias(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 6

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categories:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->categories2:Ljava/util/Hashtable;

    invoke-virtual {v2, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-eqz p2, :cond_19

    invoke-virtual {v0, p0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, p0, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_19
    invoke-virtual {v2, p0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, p0, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V
    .registers 3

    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Not supported."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addRange(II)V
    .registers 3

    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Not supported."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final analyzeFirstCharacter(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;I)I
    .registers 10

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/high16 v1, 0x10000

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_152

    packed-switch v0, :pswitch_data_170

    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Token#analyzeHeadCharacter(): Invalid Type: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_23
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->analyzeFirstCharacter(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;I)I

    move-result v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v1

    if-ne v1, v3, :cond_32

    return v4

    :cond_32
    if-ne v0, v2, :cond_35

    return v0

    :cond_35
    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->analyzeFirstCharacter(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;I)I

    move-result p1

    if-ne p1, v2, :cond_40

    return p1

    :cond_40
    if-eqz v0, :cond_46

    if-nez p1, :cond_45

    goto :goto_46

    :cond_45
    return v3

    :cond_46
    :goto_46
    return v4

    :pswitch_47
    move-object v0, p0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->getOptions()I

    move-result v1

    or-int/2addr p2, v1

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->getOptionsMask()I

    move-result v0

    not-int v0, v0

    and-int/2addr p2, v0

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->analyzeFirstCharacter(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;I)I

    move-result p1

    return p1

    :pswitch_5e
    return v4

    :pswitch_5f
    const p2, 0x10ffff

    invoke-virtual {p1, v4, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    return v2

    :pswitch_66
    const/4 p1, 0x4

    invoke-static {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->isSet(II)Z

    return v4

    :pswitch_6b
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result v4

    if-eqz v4, :cond_95

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v2, :cond_95

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isLowSurrogate(I)Z

    move-result v5

    if-eqz v5, :cond_95

    invoke-static {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v0

    :cond_95
    invoke-virtual {p1, v0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    if-ge v0, v1, :cond_b0

    invoke-static {p2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->isSet(II)Z

    move-result p2

    if-eqz p2, :cond_b0

    int-to-char p2, v0

    invoke-static {p2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p2

    invoke-virtual {p1, p2, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    int-to-char p2, p2

    invoke-static {p2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p2

    invoke-virtual {p1, p2, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    :cond_b0
    return v3

    :pswitch_b1
    return v4

    :pswitch_b2
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->analyzeFirstCharacter(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;I)I

    move-result p1

    return p1

    :pswitch_bb
    invoke-static {p2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->isSet(II)Z

    move-result p2

    if-eqz p2, :cond_d0

    move-object p2, p0

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->getCaseInsensitiveToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object p2

    invoke-static {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    goto :goto_d7

    :cond_d0
    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    :goto_d7
    return v3

    :pswitch_d8
    invoke-static {p2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->isSet(II)Z

    move-result p2

    if-eqz p2, :cond_e9

    move-object p2, p0

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->getCaseInsensitiveToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    goto :goto_ec

    :cond_e9
    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    :goto_ec
    return v3

    :pswitch_ed
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->analyzeFirstCharacter(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;I)I

    return v4

    :pswitch_f5
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v0

    if-nez v0, :cond_fc

    return v4

    :cond_fc
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v5, 0x0

    :goto_ff
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v6

    if-ge v0, v6, :cond_116

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->analyzeFirstCharacter(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;I)I

    move-result v1

    if-ne v1, v2, :cond_110

    goto :goto_116

    :cond_110
    if-nez v1, :cond_113

    const/4 v5, 0x1

    :cond_113
    add-int/lit8 v0, v0, 0x1

    goto :goto_ff

    :cond_116
    :goto_116
    if-eqz v5, :cond_119

    return v4

    :cond_119
    return v1

    :pswitch_11a
    const/4 v0, 0x0

    :goto_11b
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v1

    if-ge v4, v1, :cond_131

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    :try_start_125
    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->analyzeFirstCharacter(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;I)I

    move-result v0
    :try_end_129
    .catchall {:try_start_125 .. :try_end_129} :catchall_12f

    if-eqz v0, :cond_12c

    return v0

    :cond_12c
    add-int/lit8 v4, v4, 0x1

    goto :goto_11b

    :catchall_12f
    move-exception p1

    throw p1

    :cond_131
    return v0

    :pswitch_132
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChar()I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    if-ge v0, v1, :cond_151

    invoke-static {p2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->isSet(II)Z

    move-result p2

    if-eqz p2, :cond_151

    int-to-char p2, v0

    invoke-static {p2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p2

    invoke-virtual {p1, p2, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    int-to-char p2, p2

    invoke-static {p2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p2

    invoke-virtual {p1, p2, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    :cond_151
    return v3

    :pswitch_data_152
    .packed-switch 0x0
        :pswitch_132
        :pswitch_11a
        :pswitch_f5
        :pswitch_ed
        :pswitch_d8
        :pswitch_bb
        :pswitch_b2
        :pswitch_b1
        :pswitch_b1
        :pswitch_ed
        :pswitch_6b
        :pswitch_66
        :pswitch_5f
    .end packed-switch

    :pswitch_data_170
    .packed-switch 0x14
        :pswitch_5e
        :pswitch_5e
        :pswitch_5e
        :pswitch_5e
        :pswitch_b2
        :pswitch_47
        :pswitch_23
    .end packed-switch
.end method

.method public compactRanges()V
    .registers 3

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not supported."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final findFixedString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;I)V
    .registers 8

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_70

    packed-switch v0, :pswitch_data_8e

    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Token#findFixedString(): Invalid Type: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_20
    move-object v0, p0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->getOptions()I

    move-result v1

    or-int/2addr p2, v1

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->getOptionsMask()I

    move-result v0

    not-int v0, v0

    and-int/2addr p2, v0

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->findFixedString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;I)V

    return-void

    :pswitch_36
    iput-object p0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;->token:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iput p2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;->options:I

    return-void

    :pswitch_3b
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->findFixedString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;I)V

    return-void

    :pswitch_43
    iput-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;->token:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-void

    :pswitch_46
    const/4 v0, 0x0

    :goto_47
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v3

    if-ge v2, v3, :cond_68

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->findFixedString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;I)V

    if-eqz v1, :cond_5e

    iget-object v3, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;->token:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-direct {v1, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->isShorterThan(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Z

    move-result v3

    if-eqz v3, :cond_65

    :cond_5e
    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;->token:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iget v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;->options:I

    move v4, v1

    move-object v1, v0

    move v0, v4

    :cond_65
    add-int/lit8 v2, v2, 0x1

    goto :goto_47

    :cond_68
    iput-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;->token:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iput v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;->options:I

    return-void

    :pswitch_6d
    iput-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;->token:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-void

    :pswitch_data_70
    .packed-switch 0x0
        :pswitch_6d
        :pswitch_46
        :pswitch_43
        :pswitch_43
        :pswitch_43
        :pswitch_43
        :pswitch_3b
        :pswitch_43
        :pswitch_43
        :pswitch_43
        :pswitch_36
        :pswitch_43
        :pswitch_43
    .end packed-switch

    :pswitch_data_8e
    .packed-switch 0x14
        :pswitch_43
        :pswitch_43
        :pswitch_43
        :pswitch_43
        :pswitch_3b
        :pswitch_20
        :pswitch_43
    .end packed-switch
.end method

.method public getChar()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public getMax()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public final getMaxLength()I
    .registers 5

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_92

    packed-switch v0, :pswitch_data_b0

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Token#getMaxLength(): Invalid Type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_21
    return v3

    :pswitch_22
    return v2

    :pswitch_23
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    return v0

    :pswitch_2c
    return v3

    :pswitch_2d
    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMaxLength()I

    move-result v0

    return v0

    :pswitch_36
    const/4 v0, 0x2

    return v0

    :pswitch_38
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMax()I

    move-result v0

    if-ltz v0, :cond_4d

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMax()I

    move-result v0

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMaxLength()I

    move-result v1

    mul-int v0, v0, v1

    return v0

    :cond_4d
    return v2

    :pswitch_4e
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v0

    if-nez v0, :cond_55

    return v3

    :cond_55
    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMaxLength()I

    move-result v0

    :goto_5d
    if-ltz v0, :cond_76

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v3

    if-ge v1, v3, :cond_76

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v3

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMaxLength()I

    move-result v3

    if-gez v3, :cond_70

    return v2

    :cond_70
    if-le v3, v0, :cond_73

    move v0, v3

    :cond_73
    add-int/lit8 v1, v1, 0x1

    goto :goto_5d

    :cond_76
    return v0

    :pswitch_77
    const/4 v0, 0x0

    :goto_78
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v1

    if-ge v3, v1, :cond_8f

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    :try_start_82
    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMaxLength()I

    move-result v1
    :try_end_86
    .catchall {:try_start_82 .. :try_end_86} :catchall_8d

    if-gez v1, :cond_89

    return v2

    :cond_89
    add-int/2addr v0, v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_78

    :catchall_8d
    move-exception v0

    throw v0

    :cond_8f
    return v0

    :pswitch_90
    return v1

    nop

    :pswitch_data_92
    .packed-switch 0x0
        :pswitch_90
        :pswitch_77
        :pswitch_4e
        :pswitch_38
        :pswitch_36
        :pswitch_36
        :pswitch_2d
        :pswitch_2c
        :pswitch_2c
        :pswitch_38
        :pswitch_23
        :pswitch_36
        :pswitch_22
    .end packed-switch

    :pswitch_data_b0
    .packed-switch 0x14
        :pswitch_21
        :pswitch_21
        :pswitch_21
        :pswitch_21
        :pswitch_2d
        :pswitch_2d
        :pswitch_4e
    .end packed-switch
.end method

.method public getMin()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public final getMinLength()I
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_86

    packed-switch v0, :pswitch_data_a4

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Token#getMinLength(): Invalid Type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_20
    return v2

    :pswitch_21
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    return v0

    :pswitch_2a
    return v2

    :pswitch_2b
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMinLength()I

    move-result v0

    return v0

    :pswitch_34
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMin()I

    move-result v0

    if-ltz v0, :cond_49

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMin()I

    move-result v0

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMinLength()I

    move-result v1

    mul-int v0, v0, v1

    return v0

    :cond_49
    return v2

    :pswitch_4a
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v0

    if-nez v0, :cond_51

    return v2

    :cond_51
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMinLength()I

    move-result v0

    :goto_59
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v2

    if-ge v1, v2, :cond_6d

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMinLength()I

    move-result v2

    if-ge v2, v0, :cond_6a

    move v0, v2

    :cond_6a
    add-int/lit8 v1, v1, 0x1

    goto :goto_59

    :cond_6d
    return v0

    :pswitch_6e
    const/4 v0, 0x0

    :goto_6f
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v1

    if-ge v2, v1, :cond_83

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    :try_start_79
    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMinLength()I

    move-result v1
    :try_end_7d
    .catchall {:try_start_79 .. :try_end_7d} :catchall_81

    add-int/2addr v0, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_6f

    :catchall_81
    move-exception v0

    throw v0

    :cond_83
    return v0

    :pswitch_84
    return v1

    nop

    :pswitch_data_86
    .packed-switch 0x0
        :pswitch_84
        :pswitch_6e
        :pswitch_4a
        :pswitch_34
        :pswitch_84
        :pswitch_84
        :pswitch_2b
        :pswitch_2a
        :pswitch_2a
        :pswitch_34
        :pswitch_21
        :pswitch_84
        :pswitch_20
    .end packed-switch

    :pswitch_data_a4
    .packed-switch 0x14
        :pswitch_20
        :pswitch_20
        :pswitch_20
        :pswitch_20
        :pswitch_2b
        :pswitch_2b
        :pswitch_4a
    .end packed-switch
.end method

.method public getParenNumber()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getReferenceNumber()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getString()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public intersectRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V
    .registers 3

    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Not supported."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public match(I)Z
    .registers 4

    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NFAArrow#match(): Internal error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V
    .registers 3

    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Not supported."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setMax(I)V
    .registers 2

    return-void
.end method

.method public setMin(I)V
    .registers 2

    return-void
.end method

.method public size()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public sortRanges()V
    .registers 3

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not supported."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public subtractRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V
    .registers 3

    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Not supported."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString(I)Ljava/lang/String;
    .registers 3

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/16 v0, 0xb

    if-ne p1, v0, :cond_9

    const-string p1, "."

    return-object p1

    :cond_9
    const-string p1, ""

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Token.CharToken (com.ctc.wstx.shaded.msv_core.datatype.regexp.Token$CharToken)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CharToken"
.end annotation


# instance fields
.field chardata:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;-><init>(I)V

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;->chardata:I

    return-void
.end method


# virtual methods
.method public getChar()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;->chardata:I

    return v0
.end method

.method public match(I)Z
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    if-nez v0, :cond_c

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;->chardata:I

    if-ne p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1

    :cond_c
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NFAArrow#match(): Internal error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString(I)Ljava/lang/String;
    .registers 5

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const-string v0, ""

    const-string v1, "\\"

    if-eqz p1, :cond_37

    const/16 v2, 0x8

    if-eq p1, v2, :cond_e

    const/4 p1, 0x0

    return-object p1

    :cond_e
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_linebeginning:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-eq p0, p1, :cond_27

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_lineend:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-ne p0, p1, :cond_17

    goto :goto_27

    :cond_17
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;->chardata:I

    int-to-char v0, v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_27
    :goto_27
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;->chardata:I

    int-to-char v0, v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_37
    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;->chardata:I

    const/16 v2, 0x9

    if-eq p1, v2, :cond_c9

    const/16 v2, 0xa

    if-eq p1, v2, :cond_c6

    const/16 v2, 0xc

    if-eq p1, v2, :cond_c3

    const/16 v2, 0xd

    if-eq p1, v2, :cond_c0

    const/16 v2, 0x1b

    if-eq p1, v2, :cond_bd

    const/16 v2, 0x2e

    if-eq p1, v2, :cond_ad

    const/16 v2, 0x3f

    if-eq p1, v2, :cond_ad

    const/16 v2, 0x5b

    if-eq p1, v2, :cond_ad

    const/16 v2, 0x5c

    if-eq p1, v2, :cond_ad

    const/16 v2, 0x7b

    if-eq p1, v2, :cond_ad

    const/16 v2, 0x7c

    if-eq p1, v2, :cond_ad

    packed-switch p1, :pswitch_data_cc

    const/high16 v1, 0x10000

    if-lt p1, v1, :cond_9d

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "0"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;->chardata:I

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\\v"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9d
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;->chardata:I

    int-to-char v0, v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_ad
    :pswitch_ad
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;->chardata:I

    int-to-char v0, v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_bd
    const-string p1, "\\e"

    return-object p1

    :cond_c0
    const-string p1, "\\r"

    return-object p1

    :cond_c3
    const-string p1, "\\f"

    return-object p1

    :cond_c6
    const-string p1, "\\n"

    return-object p1

    :cond_c9
    const-string p1, "\\t"

    return-object p1

    :pswitch_data_cc
    .packed-switch 0x28
        :pswitch_ad
        :pswitch_ad
        :pswitch_ad
        :pswitch_ad
    .end packed-switch
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Token.ClosureToken (com.ctc.wstx.shaded.msv_core.datatype.regexp.Token$ClosureToken)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ClosureToken"
.end annotation


# instance fields
.field child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

.field max:I

.field min:I


# direct methods
.method public constructor <init>(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;-><init>(I)V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->setMin(I)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->setMax(I)V

    return-void
.end method


# virtual methods
.method public getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1
.end method

.method public final getMax()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->max:I

    return v0
.end method

.method public final getMin()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->min:I

    return v0
.end method

.method public final setMax(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->max:I

    return-void
.end method

.method public final setMin(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->min:I

    return-void
.end method

.method public size()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString(I)Ljava/lang/String;
    .registers 8

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v1, 0x3

    const-string v2, ", "

    const-string v3, ","

    const-string v4, "{"

    if-ne v0, v1, :cond_c9

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result v0

    if-gez v0, :cond_29

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMax()I

    move-result v0

    if-gez v0, :cond_29

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "*"

    invoke-static {v0, p1, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_29
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMax()I

    move-result v1

    const-string v5, "}"

    if-ne v0, v1, :cond_4f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result p1

    invoke-static {v0, p1, v5}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4f
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result v0

    if-ltz v0, :cond_7f

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMax()I

    move-result v0

    if-ltz v0, :cond_7f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMax()I

    move-result p1

    invoke-static {v0, p1, v5}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7f
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result v0

    if-ltz v0, :cond_a7

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMax()I

    move-result v0

    if-gez v0, :cond_a7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result p1

    const-string v1, ",}"

    invoke-static {v0, p1, v1}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_a7
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Token#toString(): CLOSURE "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMax()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c9
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result v0

    if-gez v0, :cond_e7

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMax()I

    move-result v0

    if-gez v0, :cond_e7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "*?"

    invoke-static {v0, p1, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_e7
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMax()I

    move-result v1

    const-string v5, "}?"

    if-ne v0, v1, :cond_10d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result p1

    invoke-static {v0, p1, v5}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_10d
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result v0

    if-ltz v0, :cond_13d

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMax()I

    move-result v0

    if-ltz v0, :cond_13d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMax()I

    move-result p1

    invoke-static {v0, p1, v5}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_13d
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result v0

    if-ltz v0, :cond_165

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMax()I

    move-result v0

    if-gez v0, :cond_165

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result p1

    const-string v1, ",}?"

    invoke-static {v0, p1, v1}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_165
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Token#toString(): NONGREEDYCLOSURE "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMin()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->getMax()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Token.ConcatToken (com.ctc.wstx.shaded.msv_core.datatype.regexp.Token$ConcatToken)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConcatToken"
.end annotation


# instance fields
.field child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

.field child2:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V
    .registers 4

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;-><init>(I)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;->child2:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-void
.end method


# virtual methods
.method public getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1

    :cond_5
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;->child2:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1
.end method

.method public size()I
    .registers 2

    const/4 v0, 0x2

    return v0
.end method

.method public toString(I)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;->child2:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iget v1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ne v1, v2, :cond_22

    invoke-virtual {v0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-ne v0, v1, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "+"

    invoke-static {v0, p1, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_22
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;->child2:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iget v1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/16 v2, 0x9

    if-ne v1, v2, :cond_44

    invoke-virtual {v0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-ne v0, v1, :cond_44

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "+?"

    invoke-static {v0, p1, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;->child2:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Token.ConditionToken (com.ctc.wstx.shaded.msv_core.datatype.regexp.Token$ConditionToken)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConditionToken"
.end annotation


# instance fields
.field condition:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

.field no:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

.field refNumber:I

.field yes:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;


# direct methods
.method public constructor <init>(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V
    .registers 6

    const/16 v0, 0x1a

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;-><init>(I)V

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->refNumber:I

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->condition:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->yes:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->no:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-void
.end method


# virtual methods
.method public getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 4

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->yes:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1

    :cond_5
    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->no:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1

    :cond_b
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Internal Error: "

    invoke-static {p1, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public size()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->no:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x2

    return v0
.end method

.method public toString(I)Ljava/lang/String;
    .registers 5

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->refNumber:I

    const-string v0, "(?("

    const-string v1, ")"

    if-lez p1, :cond_14

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->refNumber:I

    invoke-static {p1, v0, v1}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3e

    :cond_14
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->condition:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iget p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/16 v2, 0x8

    if-ne p1, v2, :cond_2e

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->condition:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3e

    :cond_2e
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "(?"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->condition:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3e
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->no:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-nez v0, :cond_53

    invoke-static {p1}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->yes:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_53
    invoke-static {p1}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->yes:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "|"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->no:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Token.FixedStringContainer (com.ctc.wstx.shaded.msv_core.datatype.regexp.Token$FixedStringContainer)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FixedStringContainer"
.end annotation


# instance fields
.field options:I

.field token:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;->token:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;->options:I

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Token.ModifierToken (com.ctc.wstx.shaded.msv_core.datatype.regexp.Token$ModifierToken)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ModifierToken"
.end annotation


# instance fields
.field add:I

.field child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

.field mask:I


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;II)V
    .registers 5

    const/16 v0, 0x19

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;-><init>(I)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->add:I

    iput p3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->mask:I

    return-void
.end method


# virtual methods
.method public getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1
.end method

.method public getOptions()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->add:I

    return v0
.end method

.method public getOptionsMask()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->mask:I

    return v0
.end method

.method public size()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString(I)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(?"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->add:I

    const-string v2, ""

    if-nez v1, :cond_f

    move-object v1, v2

    goto :goto_13

    :cond_f
    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->createOptionString(I)Ljava/lang/String;

    move-result-object v1

    :goto_13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->mask:I

    if-nez v1, :cond_1b

    goto :goto_1f

    :cond_1b
    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->createOptionString(I)Ljava/lang/String;

    move-result-object v2

    :goto_1f
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, ")"

    invoke-static {v0, p1, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Token.ParenToken (com.ctc.wstx.shaded.msv_core.datatype.regexp.Token$ParenToken)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ParenToken"
.end annotation


# instance fields
.field child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

.field parennumber:I


# direct methods
.method public constructor <init>(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;I)V
    .registers 4

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;-><init>(I)V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iput p3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;->parennumber:I

    return-void
.end method


# virtual methods
.method public getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1
.end method

.method public getParenNumber()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;->parennumber:I

    return v0
.end method

.method public size()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString(I)Ljava/lang/String;
    .registers 5

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v1, 0x6

    const-string v2, ")"

    if-eq v0, v1, :cond_66

    packed-switch v0, :pswitch_data_8e

    const/4 p1, 0x0

    return-object p1

    :pswitch_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(?>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(?<!"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_30
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(?<="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_42
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(?!"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(?="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_66
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;->parennumber:I

    if-nez v0, :cond_7c

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(?:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_data_8e
    .packed-switch 0x14
        :pswitch_54
        :pswitch_42
        :pswitch_30
        :pswitch_1e
        :pswitch_c
    .end packed-switch
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Token.StringToken (com.ctc.wstx.shaded.msv_core.datatype.regexp.Token$StringToken)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StringToken"
.end annotation


# instance fields
.field refNumber:I

.field string:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;I)V
    .registers 4

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;-><init>(I)V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;->string:Ljava/lang/String;

    iput p3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;->refNumber:I

    return-void
.end method


# virtual methods
.method public getReferenceNumber()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;->refNumber:I

    return v0
.end method

.method public getString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;->string:Ljava/lang/String;

    return-object v0
.end method

.method public toString(I)Ljava/lang/String;
    .registers 3

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/16 v0, 0xc

    if-ne p1, v0, :cond_17

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\\"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;->refNumber:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_17
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;->string:Ljava/lang/String;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->quoteMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Token.UnionToken (com.ctc.wstx.shaded.msv_core.datatype.regexp.Token$UnionToken)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UnionToken"
.end annotation


# instance fields
.field children:Ljava/util/Vector;


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;-><init>(I)V

    return-void
.end method


# virtual methods
.method public addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V
    .registers 8

    if-nez p1, :cond_3

    goto :goto_2f

    :cond_3
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    if-nez v0, :cond_e

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    :cond_e
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_19

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void

    :cond_19
    iget v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_30

    const/4 v0, 0x0

    :goto_1f
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v1

    if-ge v0, v1, :cond_2f

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    :cond_2f
    :goto_2f
    return-void

    :cond_30
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-nez v0, :cond_3e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void

    :cond_3e
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    sub-int/2addr v0, v2

    invoke-virtual {v3, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iget v3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/16 v4, 0xa

    if-eqz v3, :cond_4f

    if-ne v3, v4, :cond_55

    :cond_4f
    iget v3, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    if-eqz v3, :cond_5b

    if-eq v3, v4, :cond_5b

    :cond_55
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void

    :cond_5b
    if-nez v3, :cond_5f

    const/4 v3, 0x2

    goto :goto_67

    :cond_5f
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    :goto_67
    iget v4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/high16 v5, 0x10000

    if-nez v4, :cond_90

    new-instance v4, Ljava/lang/StringBuffer;

    add-int/2addr v3, v1

    invoke-direct {v4, v3}, Ljava/lang/StringBuffer;-><init>(I)V

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChar()I

    move-result v1

    if-lt v1, v5, :cond_81

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->decomposeToSurrogates(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_85

    :cond_81
    int-to-char v1, v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_85
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createString(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;

    move-result-object v2

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v1, v2, v0}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    goto :goto_a5

    :cond_90
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, v3

    invoke-direct {v4, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_a5
    iget v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    if-nez v0, :cond_bc

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChar()I

    move-result p1

    if-lt p1, v5, :cond_b7

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->decomposeToSurrogates(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_c3

    :cond_b7
    int-to-char p1, p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_c3

    :cond_bc
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_c3
    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;

    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v4}, Ljava/lang/String;-><init>(Ljava/lang/StringBuffer;)V

    iput-object p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;->string:Ljava/lang/String;

    return-void
.end method

.method public getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1
.end method

.method public size()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public toString(I)Ljava/lang/String;
    .registers 7

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_8b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ne v0, v1, :cond_66

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    iget v3, v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_32

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v3

    if-ne v3, v0, :cond_32

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "+"

    invoke-static {v1, p1, v0}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_32
    iget v3, v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/16 v4, 0x9

    if-ne v3, v4, :cond_4e

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v2

    if-ne v2, v0, :cond_4e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "+?"

    invoke-static {v1, p1, v0}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_66
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    :goto_6b
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v2, v1, :cond_85

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_6b

    :cond_85
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>(Ljava/lang/StringBuffer;)V

    return-object p1

    :cond_8b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v4, 0x7

    if-ne v0, v1, :cond_b0

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    iget v0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    if-ne v0, v4, :cond_b0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "?"

    invoke-static {v0, p1, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ne v0, v1, :cond_d4

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    iget v0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    if-ne v0, v4, :cond_d4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "??"

    invoke-static {v0, p1, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_d4
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_e8
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v3, v1, :cond_107

    const/16 v1, 0x7c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->children:Ljava/util/Vector;

    invoke-virtual {v1, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_e8

    :cond_107
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>(Ljava/lang/StringBuffer;)V

    return-object p1
.end method
