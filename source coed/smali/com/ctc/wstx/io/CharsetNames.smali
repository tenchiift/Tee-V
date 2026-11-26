###### Class com.ctc.wstx.io.CharsetNames (com.ctc.wstx.io.CharsetNames)
.class public final Lcom/ctc/wstx/io/CharsetNames;
.super Ljava/lang/Object;


# static fields
.field public static final CS_EBCDIC_SUBSET:Ljava/lang/String; = "IBM037"

.field public static final CS_ISO_LATIN1:Ljava/lang/String; = "ISO-8859-1"

.field public static final CS_SHIFT_JIS:Ljava/lang/String; = "Shift_JIS"

.field public static final CS_US_ASCII:Ljava/lang/String; = "US-ASCII"

.field public static final CS_UTF16:Ljava/lang/String; = "UTF-16"

.field public static final CS_UTF16BE:Ljava/lang/String; = "UTF-16BE"

.field public static final CS_UTF16LE:Ljava/lang/String; = "UTF-16LE"

.field public static final CS_UTF32:Ljava/lang/String; = "UTF-32"

.field public static final CS_UTF32BE:Ljava/lang/String; = "UTF-32BE"

.field public static final CS_UTF32LE:Ljava/lang/String; = "UTF-32LE"

.field public static final CS_UTF8:Ljava/lang/String; = "UTF-8"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static findEncodingFor(Ljava/io/Writer;)Ljava/lang/String;
    .registers 2

    instance-of v0, p0, Ljava/io/OutputStreamWriter;

    if-eqz v0, :cond_f

    check-cast p0, Ljava/io/OutputStreamWriter;

    invoke-virtual {p0}, Ljava/io/OutputStreamWriter;->getEncoding()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ctc/wstx/io/CharsetNames;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_f
    const/4 p0, 0x0

    return-object p0
.end method

.method public static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 17

    move-object/from16 v0, p0

    if-eqz v0, :cond_2a2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_d

    goto/16 :goto_2a2

    :cond_d
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x53

    const/16 v4, 0x73

    const/16 v5, 0x43

    const/16 v6, 0x63

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eq v2, v6, :cond_20

    if-ne v2, v5, :cond_31

    :cond_20
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-eq v9, v4, :cond_28

    if-ne v9, v3, :cond_31

    :cond_28
    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v1, 0x1

    :cond_31
    const/16 v9, 0x41

    const-string v10, "US-ASCII"

    if-eq v2, v9, :cond_299

    const-string v9, "IBM"

    if-eq v2, v5, :cond_263

    const/16 v11, 0x45

    if-eq v2, v11, :cond_182

    const-string v11, "Shift_JIS"

    if-eq v2, v3, :cond_17b

    const/16 v12, 0x55

    const-string v13, "UCS-4"

    const-string v14, "UCS-2"

    const-string v15, "ISO-8859-1"

    const-string v3, "UTF-32"

    const-string v5, "UTF-16"

    if-eq v2, v12, :cond_dd

    const/16 v12, 0x61

    if-eq v2, v12, :cond_299

    if-eq v2, v6, :cond_263

    const/16 v12, 0x65

    if-eq v2, v12, :cond_182

    if-eq v2, v4, :cond_17b

    const/16 v12, 0x75

    if-eq v2, v12, :cond_dd

    const/16 v1, 0x49

    if-eq v2, v1, :cond_7c

    const/16 v1, 0x4a

    if-eq v2, v1, :cond_73

    const/16 v1, 0x69

    if-eq v2, v1, :cond_7c

    const/16 v1, 0x6a

    if-eq v2, v1, :cond_73

    goto/16 :goto_2a2

    :cond_73
    const-string v1, "JIS_Encoding"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a2

    return-object v11

    :cond_7c
    invoke-static {v0, v15}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_dc

    const-string v1, "ISO-Latin1"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8b

    goto :goto_dc

    :cond_8b
    const-string v1, "ISO-10646"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->encodingStartsWith(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d8

    const-string v1, "10646"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "UCS-Basic"

    invoke-static {v1, v2}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a8

    return-object v10

    :cond_a8
    const-string v2, "Unicode-Latin1"

    invoke-static {v1, v2}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b1

    return-object v15

    :cond_b1
    invoke-static {v1, v14}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b8

    return-object v5

    :cond_b8
    invoke-static {v1, v13}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_bf

    return-object v3

    :cond_bf
    const-string v2, "UTF-1"

    invoke-static {v1, v2}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c8

    return-object v10

    :cond_c8
    const-string v2, "J-1"

    invoke-static {v1, v2}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d1

    return-object v10

    :cond_d1
    invoke-static {v1, v10}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a2

    return-object v10

    :cond_d8
    invoke-static {v0, v9}, Lcom/ctc/wstx/util/StringUtil;->encodingStartsWith(Ljava/lang/String;Ljava/lang/String;)Z

    return-object v0

    :cond_dc
    :goto_dc
    return-object v15

    :cond_dd
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v2, v7, :cond_e5

    goto/16 :goto_2a2

    :cond_e5
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v7, 0x43

    if-eq v2, v7, :cond_16d

    const/16 v7, 0x4e

    if-eq v2, v7, :cond_152

    if-eq v2, v6, :cond_16d

    const/16 v6, 0x6e

    if-eq v2, v6, :cond_152

    const/16 v6, 0x53

    if-eq v2, v6, :cond_14b

    const/16 v1, 0x54

    if-eq v2, v1, :cond_107

    if-eq v2, v4, :cond_14b

    const/16 v1, 0x74

    if-eq v2, v1, :cond_107

    goto/16 :goto_2a2

    :cond_107
    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_110

    return-object v1

    :cond_110
    const-string v1, "UTF-16BE"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_119

    return-object v1

    :cond_119
    const-string v1, "UTF-16LE"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_122

    return-object v1

    :cond_122
    invoke-static {v0, v5}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_129

    return-object v5

    :cond_129
    const-string v1, "UTF-32BE"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_132

    return-object v1

    :cond_132
    const-string v1, "UTF-32LE"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13b

    return-object v1

    :cond_13b
    invoke-static {v0, v3}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_142

    return-object v3

    :cond_142
    const-string v1, "UTF"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a2

    return-object v5

    :cond_14b
    invoke-static {v0, v10}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a2

    return-object v10

    :cond_152
    if-eqz v1, :cond_2a2

    const-string v1, "Unicode"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15d

    return-object v5

    :cond_15d
    const-string v1, "UnicodeAscii"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_166

    return-object v15

    :cond_166
    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a2

    return-object v10

    :cond_16d
    invoke-static {v0, v14}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_174

    return-object v5

    :cond_174
    invoke-static {v0, v13}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a2

    return-object v3

    :cond_17b
    invoke-static {v0, v11}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a2

    return-object v11

    :cond_182
    const-string v1, "EBCDIC-CP-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_192

    const-string v1, "ebcdic-cp-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a2

    :cond_192
    invoke-static {v0, v8}, Lcom/ctc/wstx/util/StringUtil;->trimEncoding(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "US"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "IBM037"

    if-nez v1, :cond_262

    const-string v1, "CA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_262

    const-string v1, "WT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_262

    const-string v1, "NL"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c0

    goto/16 :goto_262

    :cond_1c0
    const-string v1, "DK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25f

    const-string v1, "NO"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d2

    goto/16 :goto_25f

    :cond_1d2
    const-string v1, "FI"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25c

    const-string v1, "SE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e4

    goto/16 :goto_25c

    :cond_1e4
    const-string v1, "ROECE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_259

    const-string v1, "YU"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f5

    goto :goto_259

    :cond_1f5
    const-string v1, "IT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_200

    const-string v0, "IBM280"

    return-object v0

    :cond_200
    const-string v1, "ES"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20b

    const-string v0, "IBM284"

    return-object v0

    :cond_20b
    const-string v1, "GB"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_216

    const-string v0, "IBM285"

    return-object v0

    :cond_216
    const-string v1, "FR"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_221

    const-string v0, "IBM297"

    return-object v0

    :cond_221
    const-string v1, "AR1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22c

    const-string v0, "IBM420"

    return-object v0

    :cond_22c
    const-string v1, "AR2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_237

    const-string v0, "IBM918"

    return-object v0

    :cond_237
    const-string v1, "HE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_242

    const-string v0, "IBM424"

    return-object v0

    :cond_242
    const-string v1, "CH"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24d

    const-string v0, "IBM500"

    return-object v0

    :cond_24d
    const-string v1, "IS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_258

    const-string v0, "IBM871"

    return-object v0

    :cond_258
    return-object v2

    :cond_259
    :goto_259
    const-string v0, "IBM870"

    return-object v0

    :cond_25c
    :goto_25c
    const-string v0, "IBM278"

    return-object v0

    :cond_25f
    :goto_25f
    const-string v0, "IBM277"

    return-object v0

    :cond_262
    :goto_262
    return-object v2

    :cond_263
    const-string v1, "cp"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->encodingStartsWith(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_280

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v8}, Lcom/ctc/wstx/util/StringUtil;->trimEncoding(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_280
    const-string v1, "cs"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->encodingStartsWith(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a2

    const-string v1, "csIBM"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->encodingStartsWith(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a2

    invoke-static {v0, v8}, Lcom/ctc/wstx/util/StringUtil;->trimEncoding(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_299
    const-string v1, "ASCII"

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/StringUtil;->equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a2

    return-object v10

    :cond_2a2
    :goto_2a2
    return-object v0
.end method
