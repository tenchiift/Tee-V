###### Class com.ctc.wstx.util.StringUtil (com.ctc.wstx.util.StringUtil)
.class public final Lcom/ctc/wstx/util/StringUtil;
.super Ljava/lang/Object;


# static fields
.field static final CHAR_SPACE:C = ' '

.field private static final EOS:I = 0x10000

.field private static final INT_SPACE:C = ' '

.field static sLF:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static appendLF(Ljava/lang/StringBuilder;)V
    .registers 2

    invoke-static {}, Lcom/ctc/wstx/util/StringUtil;->getLF()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static concatEntries(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    if-nez p2, :cond_3

    move-object p2, p1

    :cond_3
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    shl-int/lit8 v2, v0, 0x3

    add-int/lit8 v2, v2, 0x10

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x0

    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_33

    if-nez v2, :cond_1e

    goto :goto_29

    :cond_1e
    add-int/lit8 v3, v0, -0x1

    if-ne v2, v3, :cond_26

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_29

    :cond_26
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_29
    add-int/lit8 v2, v2, 0x1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_15

    :cond_33
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static encodingStartsWith(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 15

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_b
    const/4 v5, 0x1

    if-lt v3, v0, :cond_12

    if-ge v4, v1, :cond_11

    goto :goto_12

    :cond_11
    return v5

    :cond_12
    :goto_12
    const/high16 v6, 0x10000

    if-lt v3, v0, :cond_1a

    move v7, v3

    const/high16 v3, 0x10000

    goto :goto_20

    :cond_1a
    add-int/lit8 v7, v3, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    :goto_20
    if-lt v4, v1, :cond_26

    move v8, v4

    const/high16 v4, 0x10000

    goto :goto_2c

    :cond_26
    add-int/lit8 v8, v4, 0x1

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    :goto_2c
    if-ne v3, v4, :cond_31

    :cond_2e
    move v3, v7

    move v4, v8

    goto :goto_b

    :cond_31
    :goto_31
    const/16 v9, 0x20

    if-le v3, v9, :cond_69

    const/16 v10, 0x5f

    if-eq v3, v10, :cond_69

    const/16 v11, 0x2d

    if-ne v3, v11, :cond_3e

    goto :goto_69

    :cond_3e
    :goto_3e
    if-le v4, v9, :cond_5a

    if-eq v4, v10, :cond_5a

    if-ne v4, v11, :cond_45

    goto :goto_5a

    :cond_45
    if-eq v3, v4, :cond_2e

    if-ne v4, v6, :cond_4a

    return v5

    :cond_4a
    if-ne v3, v6, :cond_4d

    return v2

    :cond_4d
    int-to-char v3, v3

    invoke-static {v3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    int-to-char v4, v4

    invoke-static {v4}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v4

    if-eq v3, v4, :cond_2e

    return v2

    :cond_5a
    :goto_5a
    if-lt v8, v1, :cond_5f

    const/high16 v4, 0x10000

    goto :goto_3e

    :cond_5f
    add-int/lit8 v4, v8, 0x1

    invoke-virtual {p1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    move v12, v8

    move v8, v4

    move v4, v12

    goto :goto_3e

    :cond_69
    :goto_69
    if-lt v7, v0, :cond_6e

    const/high16 v3, 0x10000

    goto :goto_31

    :cond_6e
    add-int/lit8 v3, v7, 0x1

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    move v12, v7

    move v7, v3

    move v3, v12

    goto :goto_31
.end method

.method public static equalEncodings(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 14

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_b
    if-lt v3, v0, :cond_12

    if-ge v4, v1, :cond_10

    goto :goto_12

    :cond_10
    const/4 p0, 0x1

    return p0

    :cond_12
    :goto_12
    const/high16 v5, 0x10000

    if-lt v3, v0, :cond_1a

    move v6, v3

    const/high16 v3, 0x10000

    goto :goto_20

    :cond_1a
    add-int/lit8 v6, v3, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    :goto_20
    if-lt v4, v1, :cond_26

    move v7, v4

    const/high16 v4, 0x10000

    goto :goto_2c

    :cond_26
    add-int/lit8 v7, v4, 0x1

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    :goto_2c
    if-ne v3, v4, :cond_31

    :cond_2e
    move v3, v6

    move v4, v7

    goto :goto_b

    :cond_31
    :goto_31
    const/16 v8, 0x20

    if-le v3, v8, :cond_80

    const/16 v9, 0x5f

    if-eq v3, v9, :cond_80

    const/16 v10, 0x2d

    if-ne v3, v10, :cond_3e

    goto :goto_80

    :cond_3e
    :goto_3e
    if-le v4, v8, :cond_71

    if-eq v4, v9, :cond_71

    if-ne v4, v10, :cond_45

    goto :goto_71

    :cond_45
    if-eq v3, v4, :cond_2e

    if-eq v3, v5, :cond_70

    if-ne v4, v5, :cond_4c

    goto :goto_70

    :cond_4c
    const/16 v5, 0x41

    const/16 v8, 0x5a

    const/16 v9, 0x7f

    if-ge v3, v9, :cond_5b

    if-gt v3, v8, :cond_60

    if-lt v3, v5, :cond_60

    add-int/lit8 v3, v3, 0x20

    goto :goto_60

    :cond_5b
    int-to-char v3, v3

    invoke-static {v3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    :cond_60
    :goto_60
    if-ge v4, v9, :cond_69

    if-gt v4, v8, :cond_6e

    if-lt v4, v5, :cond_6e

    add-int/lit8 v4, v4, 0x20

    goto :goto_6e

    :cond_69
    int-to-char v4, v4

    invoke-static {v4}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v4

    :cond_6e
    :goto_6e
    if-eq v3, v4, :cond_2e

    :cond_70
    :goto_70
    return v2

    :cond_71
    :goto_71
    if-lt v7, v1, :cond_76

    const/high16 v4, 0x10000

    goto :goto_3e

    :cond_76
    add-int/lit8 v4, v7, 0x1

    invoke-virtual {p1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    move v11, v7

    move v7, v4

    move v4, v11

    goto :goto_3e

    :cond_80
    :goto_80
    if-lt v6, v0, :cond_85

    const/high16 v3, 0x10000

    goto :goto_31

    :cond_85
    add-int/lit8 v3, v6, 0x1

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    move v11, v6

    move v6, v3

    move v3, v11

    goto :goto_31
.end method

.method public static getLF()Ljava/lang/String;
    .registers 3

    const-string v0, "\n"

    sget-object v1, Lcom/ctc/wstx/util/StringUtil;->sLF:Ljava/lang/String;

    if-nez v1, :cond_17

    :try_start_6
    const-string v1, "line.separator"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_10

    move-object v2, v0

    goto :goto_11

    :cond_10
    move-object v2, v1

    :goto_11
    sput-object v2, Lcom/ctc/wstx/util/StringUtil;->sLF:Ljava/lang/String;
    :try_end_13
    .catchall {:try_start_6 .. :try_end_13} :catchall_14

    return-object v1

    :catchall_14
    sput-object v0, Lcom/ctc/wstx/util/StringUtil;->sLF:Ljava/lang/String;

    return-object v0

    :cond_17
    return-object v1
.end method

.method public static isAllWhitespace(Ljava/lang/String;)Z
    .registers 6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_14

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x20

    if-le v3, v4, :cond_11

    return v1

    :cond_11
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_14
    const/4 p0, 0x1

    return p0
.end method

.method public static isAllWhitespace([CII)Z
    .registers 5

    add-int/2addr p2, p1

    :goto_1
    if-ge p1, p2, :cond_e

    aget-char v0, p0, p1

    const/16 v1, 0x20

    if-le v0, v1, :cond_b

    const/4 p0, 0x0

    return p0

    :cond_b
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_e
    const/4 p0, 0x1

    return p0
.end method

.method public static final isSpace(C)Z
    .registers 2

    const/16 v0, 0x20

    if-gt p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static matches(Ljava/lang/String;[CII)Z
    .registers 8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-eq v0, p3, :cond_8

    return v1

    :cond_8
    const/4 v0, 0x0

    :goto_9
    if-ge v0, p3, :cond_19

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int v3, p2, v0

    aget-char v3, p1, v3

    if-eq v2, v3, :cond_16

    return v1

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_19
    const/4 p0, 0x1

    return p0
.end method

.method public static normalizeSpaces([CII)Ljava/lang/String;
    .registers 8

    add-int/lit8 p2, p2, -0x1

    move v0, p1

    :goto_3
    const/16 v1, 0x20

    if-gt v0, p2, :cond_e

    aget-char v2, p0, v0

    if-ne v2, v1, :cond_e

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_e
    if-le v0, p2, :cond_13

    const-string p0, ""

    return-object p0

    :cond_13
    move v2, p2

    :goto_14
    if-le v2, v0, :cond_1d

    aget-char v3, p0, v2

    if-ne v3, v1, :cond_1d

    add-int/lit8 v2, v2, -0x1

    goto :goto_14

    :cond_1d
    add-int/lit8 v3, v0, 0x1

    :goto_1f
    if-ge v3, v2, :cond_32

    aget-char v4, p0, v3

    if-ne v4, v1, :cond_2f

    add-int/lit8 v4, v3, 0x1

    aget-char v4, p0, v4

    if-ne v4, v1, :cond_2c

    goto :goto_32

    :cond_2c
    add-int/lit8 v3, v3, 0x2

    goto :goto_1f

    :cond_2f
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    :cond_32
    :goto_32
    if-lt v3, v2, :cond_43

    if-ne v0, p1, :cond_3a

    if-ne v2, p2, :cond_3a

    const/4 p0, 0x0

    return-object p0

    :cond_3a
    new-instance p1, Ljava/lang/String;

    sub-int/2addr v2, v0

    add-int/lit8 v2, v2, 0x1

    invoke-direct {p1, p0, v0, v2}, Ljava/lang/String;-><init>([CII)V

    return-object p1

    :cond_43
    new-instance p1, Ljava/lang/StringBuilder;

    sub-int p2, v2, v0

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(I)V

    sub-int p2, v3, v0

    invoke-virtual {p1, p0, v0, p2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    :goto_4f
    if-gt v3, v2, :cond_6c

    add-int/lit8 p2, v3, 0x1

    aget-char v0, p0, v3

    if-ne v0, v1, :cond_67

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_5a
    add-int/lit8 v0, p2, 0x1

    aget-char p2, p0, p2

    if-eq p2, v1, :cond_65

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v3, v0

    goto :goto_4f

    :cond_65
    move p2, v0

    goto :goto_5a

    :cond_67
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v3, p2

    goto :goto_4f

    :cond_6c
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static trimEncoding(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    const/16 v3, 0x20

    if-ge v2, v0, :cond_1a

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-le v4, v3, :cond_1a

    invoke-static {v4}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v4

    if-nez v4, :cond_17

    goto :goto_1a

    :cond_17
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_1a
    :goto_1a
    if-ne v2, v0, :cond_1d

    return-object p0

    :cond_1d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    if-lez v2, :cond_2b

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2b
    :goto_2b
    if-ge v2, v0, :cond_45

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-le v1, v3, :cond_42

    invoke-static {v1}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v5

    if-eqz v5, :cond_42

    if-eqz p1, :cond_3f

    invoke-static {v1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    :cond_3f
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    :cond_45
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
