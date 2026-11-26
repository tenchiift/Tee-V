###### Class com.ctc.wstx.shaded.msv_core.util.Uri (com.ctc.wstx.shaded.msv_core.util.Uri)
.class public Lcom/ctc/wstx/shaded/msv_core/util/Uri;
.super Ljava/lang/Object;


# static fields
.field private static final HEX_DIGITS:Ljava/lang/String; = "0123456789abcdef"

.field private static excluded:Ljava/lang/String; = "<>\"{}|\\^`"

.field private static utf8:Ljava/lang/String; = "UTF-8"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static escapeDisallowedChars(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    move v4, v3

    :goto_8
    if-ne v4, v0, :cond_e

    if-nez v3, :cond_18

    goto/16 :goto_7a

    :cond_e
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isExcluded(C)Z

    move-result v5

    if-eqz v5, :cond_7b

    :cond_18
    if-nez v1, :cond_1f

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    :cond_1f
    if-le v4, v3, :cond_29

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move v3, v4

    :cond_29
    if-ne v4, v0, :cond_30

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_30
    :goto_30
    add-int/lit8 v4, v4, 0x1

    if-ge v4, v0, :cond_3f

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isExcluded(C)Z

    move-result v5

    if-eqz v5, :cond_3f

    goto :goto_30

    :cond_3f
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :try_start_43
    sget-object v5, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->utf8:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3
    :try_end_49
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_43 .. :try_end_49} :catch_4a

    goto :goto_52

    :catch_4a
    const-string v5, "UTF8"

    sput-object v5, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->utf8:Ljava/lang/String;

    :try_start_4e
    invoke-virtual {v3, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3
    :try_end_52
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_4e .. :try_end_52} :catch_7a

    :goto_52
    const/4 v5, 0x0

    :goto_53
    array-length v6, v3

    if-ge v5, v6, :cond_78

    const/16 v6, 0x25

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    aget-byte v6, v3, v5

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v6, v6, 0x4

    const-string v7, "0123456789abcdef"

    invoke-virtual {v7, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    aget-byte v6, v3, v5

    and-int/lit8 v6, v6, 0xf

    invoke-virtual {v7, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v5, v5, 0x1

    goto :goto_53

    :cond_78
    move v3, v4

    goto :goto_7

    :catch_7a
    :goto_7a
    return-object p0

    :cond_7b
    add-int/lit8 v4, v4, 0x1

    goto :goto_8
.end method

.method public static hasFragmentId(Ljava/lang/String;)Z
    .registers 2

    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-ltz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static isAbsolute(Ljava/lang/String;)Z
    .registers 5

    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_a

    return v1

    :cond_a
    :goto_a
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_20

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x23

    if-eq v2, v3, :cond_1f

    const/16 v3, 0x2f

    if-eq v2, v3, :cond_1f

    const/16 v3, 0x3f

    if-eq v2, v3, :cond_1f

    goto :goto_a

    :cond_1f
    return v1

    :cond_20
    const/4 p0, 0x1

    return p0
.end method

.method private static isAlpha(C)Z
    .registers 2

    const/16 v0, 0x61

    if-gt v0, p0, :cond_8

    const/16 v0, 0x7a

    if-le p0, v0, :cond_10

    :cond_8
    const/16 v0, 0x41

    if-gt v0, p0, :cond_12

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_12

    :cond_10
    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method private static isDigit(C)Z
    .registers 2

    const/16 v0, 0x30

    if-gt v0, p0, :cond_a

    const/16 v0, 0x39

    if-gt p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private static isExcluded(C)Z
    .registers 2

    const/16 v0, 0x20

    if-le p0, v0, :cond_13

    const/16 v0, 0x7f

    if-ge p0, v0, :cond_13

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->excluded:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-ltz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method private static isHexDigit(C)Z
    .registers 2

    const/16 v0, 0x61

    if-gt v0, p0, :cond_8

    const/16 v0, 0x66

    if-le p0, v0, :cond_16

    :cond_8
    const/16 v0, 0x41

    if-gt v0, p0, :cond_10

    const/16 v0, 0x46

    if-le p0, v0, :cond_16

    :cond_10
    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isDigit(C)Z

    move-result p0

    if-eqz p0, :cond_18

    :cond_16
    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method private static isSchemeChar(C)Z
    .registers 2

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isAlpha(C)Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isDigit(C)Z

    move-result v0

    if-nez v0, :cond_1b

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_1b

    const/16 v0, 0x2d

    if-eq p0, v0, :cond_1b

    const/16 v0, 0x2e

    if-ne p0, v0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method

.method public static isValid(Ljava/lang/String;)Z
    .registers 2

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isValidPercent(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isValidFragment(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isValidScheme(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private static isValidFragment(Ljava/lang/String;)Z
    .registers 4

    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x1

    if-ltz v1, :cond_13

    add-int/2addr v1, v2

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->indexOf(II)I

    move-result p0

    if-gez p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    return v2
.end method

.method private static isValidPercent(Ljava/lang/String;)Z
    .registers 6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_2f

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x25

    if-ne v3, v4, :cond_2c

    add-int/lit8 v3, v2, 0x2

    if-lt v3, v0, :cond_15

    return v1

    :cond_15
    add-int/lit8 v4, v2, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isHexDigit(C)Z

    move-result v4

    if-eqz v4, :cond_2b

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isHexDigit(C)Z

    move-result v3

    if-nez v3, :cond_2c

    :cond_2b
    return v1

    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_2f
    const/4 p0, 0x1

    return p0
.end method

.method private static isValidScheme(Ljava/lang/String;)Z
    .registers 6

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isAbsolute(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    :cond_8
    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_34

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-eq v3, v4, :cond_34

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isAlpha(C)Z

    move-result v3

    if-nez v3, :cond_24

    goto :goto_34

    :cond_24
    add-int/lit8 v0, v0, -0x1

    if-lez v0, :cond_33

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isSchemeChar(C)Z

    move-result v3

    if-nez v3, :cond_24

    return v2

    :cond_33
    return v1

    :cond_34
    :goto_34
    return v2
.end method

.method public static resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isAbsolute(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d

    if-eqz p0, :cond_1d

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->isAbsolute(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    :try_start_e
    new-instance v0, Ljava/net/URL;

    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1, p1}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1c
    .catch Ljava/net/MalformedURLException; {:try_start_e .. :try_end_1c} :catch_1d

    return-object p0

    :catch_1d
    :cond_1d
    return-object p1
.end method
