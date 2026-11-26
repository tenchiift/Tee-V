###### Class com.ctc.wstx.dtd.DTDNmTokensAttr (com.ctc.wstx.dtd.DTDNmTokensAttr)
.class public final Lcom/ctc/wstx/dtd/DTDNmTokensAttr;
.super Lcom/ctc/wstx/dtd/DTDAttribute;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lcom/ctc/wstx/dtd/DTDAttribute;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    return-void
.end method


# virtual methods
.method public cloneWith(I)Lcom/ctc/wstx/dtd/DTDAttribute;
    .registers 8

    new-instance v0, Lcom/ctc/wstx/dtd/DTDNmTokensAttr;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    iget-object v2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDNmTokensAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    return-object v0
.end method

.method public getValueType()I
    .registers 2

    const/16 v0, 0x9

    return v0
.end method

.method public validate(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CIIZ)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :goto_0
    if-ge p3, p4, :cond_d

    aget-char v0, p2, p3

    invoke-static {v0}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v0

    if-eqz v0, :cond_d

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_d
    if-lt p3, p4, :cond_16

    const-string p2, "Empty NMTOKENS value"

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/dtd/DTDValidatorBase;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_16
    const/4 v0, 0x0

    if-nez p5, :cond_38

    :goto_19
    if-ge p3, p4, :cond_37

    aget-char p5, p2, p3

    invoke-static {p5}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v1

    if-nez v1, :cond_34

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {p5, v1, v2}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(CZZ)Z

    move-result v1

    if-nez v1, :cond_34

    const-string p2, "not valid as NMTOKENS character"

    invoke-virtual {p0, p1, p5, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportInvalidChar(Lcom/ctc/wstx/dtd/DTDValidatorBase;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_34
    add-int/lit8 p3, p3, 0x1

    goto :goto_19

    :cond_37
    return-object v0

    :cond_38
    :goto_38
    add-int/lit8 p4, p4, -0x1

    if-le p4, p3, :cond_45

    aget-char p5, p2, p4

    invoke-static {p5}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result p5

    if-eqz p5, :cond_45

    goto :goto_38

    :cond_45
    move-object p5, v0

    :cond_46
    if-gt p3, p4, :cond_8e

    move v1, p3

    :goto_49
    if-gt v1, p4, :cond_68

    aget-char v2, p2, v1

    invoke-static {v2}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v3

    if-eqz v3, :cond_54

    goto :goto_68

    :cond_54
    iget-boolean v3, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {v2, v3, v4}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(CZZ)Z

    move-result v3

    if-nez v3, :cond_65

    const-string p2, "not valid as an NMTOKENS character"

    invoke-virtual {p0, p1, v2, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportInvalidChar(Lcom/ctc/wstx/dtd/DTDValidatorBase;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_65
    add-int/lit8 v1, v1, 0x1

    goto :goto_49

    :cond_68
    :goto_68
    if-nez p5, :cond_74

    new-instance p5, Ljava/lang/StringBuilder;

    sub-int v2, p4, p3

    add-int/lit8 v2, v2, 0x1

    invoke-direct {p5, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    goto :goto_79

    :cond_74
    const/16 v2, 0x20

    invoke-virtual {p5, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_79
    sub-int v2, v1, p3

    invoke-virtual {p5, p2, p3, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    move p3, v1

    :goto_81
    if-gt p3, p4, :cond_46

    aget-char v1, p2, p3

    invoke-static {v1}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v1

    if-eqz v1, :cond_46

    add-int/lit8 p3, p3, 0x1

    goto :goto_81

    :cond_8e
    if-nez p5, :cond_91

    return-object v0

    :cond_91
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public validateDefault(Lcom/ctc/wstx/sr/InputProblemReporter;Z)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_d
    const-string v5, "Invalid default value \'"

    if-ge v3, v1, :cond_8b

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    :goto_15
    invoke-static {v6}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v6

    if-nez v6, :cond_81

    add-int/lit8 v6, v3, 0x1

    :goto_1d
    add-int/lit8 v7, v6, 0x1

    if-lt v7, v1, :cond_22

    goto :goto_2c

    :cond_22
    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v8

    if-eqz v8, :cond_7f

    :goto_2c
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    iget-boolean v9, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v10, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {v8, v9, v10}, Lcom/ctc/wstx/io/WstxInputData;->findIllegalNmtokenChar(Ljava/lang/String;ZZ)I

    move-result v9

    if-ltz v9, :cond_68

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\'; character #"

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " ("

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lcom/ctc/wstx/io/WstxInputData;->getCharDesc(C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ") not a valid NMTOKENS character"

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, p1, v5}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;)Ljava/lang/String;

    :cond_68
    if-eqz p2, :cond_7c

    const/16 v5, 0x20

    if-nez v2, :cond_76

    new-instance v2, Ljava/lang/StringBuilder;

    sub-int/2addr v7, v3

    add-int/2addr v7, v5

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    goto :goto_79

    :cond_76
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_79
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7c
    add-int/lit8 v3, v6, 0x2

    goto :goto_d

    :cond_7f
    move v6, v7

    goto :goto_1d

    :cond_81
    add-int/lit8 v3, v3, 0x1

    if-lt v3, v1, :cond_86

    goto :goto_8b

    :cond_86
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    goto :goto_15

    :cond_8b
    :goto_8b
    if-nez v4, :cond_a2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'; empty String is not a valid NMTOKENS value"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;)Ljava/lang/String;

    return-void

    :cond_a2
    if-eqz v2, :cond_ad

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->setValue(Ljava/lang/String;)V

    :cond_ad
    return-void
.end method
