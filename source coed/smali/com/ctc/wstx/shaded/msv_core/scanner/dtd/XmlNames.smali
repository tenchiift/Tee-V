###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.XmlNames (com.ctc.wstx.shaded.msv_core.scanner.dtd.XmlNames)
.class public Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlNames;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isNCNmtoken(Ljava/lang/String;)Z
    .registers 2

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlNames;->isNmtoken(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-gez p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public static isName(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlChars;->isLetter(C)Z

    move-result v2

    if-nez v2, :cond_17

    const/16 v2, 0x5f

    if-eq v1, v2, :cond_17

    const/16 v2, 0x3a

    if-eq v1, v2, :cond_17

    return v0

    :cond_17
    const/4 v1, 0x1

    const/4 v2, 0x1

    :goto_19
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_2d

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlChars;->isNameChar(C)Z

    move-result v3

    if-nez v3, :cond_2a

    return v0

    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    :cond_2d
    return v1
.end method

.method public static isNmtoken(Ljava/lang/String;)Z
    .registers 5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_16

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlChars;->isNameChar(C)Z

    move-result v3

    if-nez v3, :cond_13

    return v1

    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_16
    const/4 p0, 0x1

    return p0
.end method

.method public static isQualifiedName(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gtz v2, :cond_11

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlNames;->isUnqualifiedName(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_11
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-eq v1, v2, :cond_18

    return v0

    :cond_18
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlNames;->isUnqualifiedName(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2f

    const/4 v1, 0x1

    add-int/2addr v2, v1

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlNames;->isUnqualifiedName(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2f

    return v1

    :cond_2f
    return v0
.end method

.method public static isUnqualifiedName(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_30

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_30

    :cond_a
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlChars;->isLetter(C)Z

    move-result v2

    if-nez v2, :cond_19

    const/16 v2, 0x5f

    if-eq v1, v2, :cond_19

    return v0

    :cond_19
    const/4 v1, 0x1

    const/4 v2, 0x1

    :goto_1b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_2f

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlChars;->isNCNameChar(C)Z

    move-result v3

    if-nez v3, :cond_2c

    return v0

    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    :cond_2f
    return v1

    :cond_30
    :goto_30
    return v0
.end method
