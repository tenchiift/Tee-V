###### Class com.ctc.wstx.dtd.DTDEntitiesAttr (com.ctc.wstx.dtd.DTDEntitiesAttr)
.class public final Lcom/ctc/wstx/dtd/DTDEntitiesAttr;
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

    new-instance v0, Lcom/ctc/wstx/dtd/DTDEntitiesAttr;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    iget-object v2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDEntitiesAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    return-object v0
.end method

.method public getValueType()I
    .registers 2

    const/4 v0, 0x6

    return v0
.end method

.method public validate(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CIIZ)Ljava/lang/String;
    .registers 13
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

    const-string p2, "Empty ENTITIES value"

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/dtd/DTDValidatorBase;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_16
    :goto_16
    add-int/lit8 p4, p4, -0x1

    if-le p4, p3, :cond_23

    aget-char v0, p2, p4

    invoke-static {v0}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v0

    if-eqz v0, :cond_23

    goto :goto_16

    :cond_23
    const/4 v0, 0x0

    move-object v1, v0

    move-object v2, v1

    :cond_26
    if-gt p3, p4, :cond_8f

    aget-char v3, p2, p3

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {v3, v4, v5}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(CZZ)Z

    move-result v4

    if-nez v4, :cond_3b

    const-string p2, "not valid as the first ENTITIES character"

    invoke-virtual {p0, p1, v3, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportInvalidChar(Lcom/ctc/wstx/dtd/DTDValidatorBase;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3b
    add-int/lit8 v3, p3, 0x1

    :goto_3d
    if-gt v3, p4, :cond_5c

    aget-char v4, p2, v3

    invoke-static {v4}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v5

    if-eqz v5, :cond_48

    goto :goto_5c

    :cond_48
    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v6, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {v4, v5, v6}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(CZZ)Z

    move-result v5

    if-nez v5, :cond_59

    const-string p2, "not valid as an ENTITIES character"

    invoke-virtual {p0, p1, v4, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportInvalidChar(Lcom/ctc/wstx/dtd/DTDValidatorBase;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_59
    add-int/lit8 v3, v3, 0x1

    goto :goto_3d

    :cond_5c
    :goto_5c
    sub-int v4, v3, p3

    invoke-virtual {p0, p1, p2, p3, v4}, Lcom/ctc/wstx/dtd/DTDAttribute;->findEntityDecl(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CII)Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object p3

    add-int/lit8 v3, v3, 0x1

    if-eqz p5, :cond_6c

    if-nez v2, :cond_6e

    invoke-virtual {p3}, Lcom/ctc/wstx/ent/EntityDecl;->getName()Ljava/lang/String;

    move-result-object v2

    :cond_6c
    :goto_6c
    move p3, v3

    goto :goto_82

    :cond_6e
    if-nez v1, :cond_75

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :cond_75
    invoke-virtual {p3}, Lcom/ctc/wstx/ent/EntityDecl;->getName()Ljava/lang/String;

    move-result-object v2

    const/16 p3, 0x20

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6c

    :goto_82
    if-gt p3, p4, :cond_26

    aget-char v3, p2, p3

    invoke-static {v3}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v3

    if-eqz v3, :cond_26

    add-int/lit8 p3, p3, 0x1

    goto :goto_82

    :cond_8f
    if-eqz p5, :cond_99

    if-eqz v1, :cond_98

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_98
    return-object v2

    :cond_99
    return-object v0
.end method

.method public validateDefault(Lcom/ctc/wstx/sr/InputProblemReporter;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/dtd/DTDAttribute;->validateDefaultNames(Lcom/ctc/wstx/sr/InputProblemReporter;Z)Ljava/lang/String;

    move-result-object v0

    if-eqz p2, :cond_c

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {p2, v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->setValue(Ljava/lang/String;)V

    :cond_c
    new-instance p2, Ljava/util/StringTokenizer;

    invoke-direct {p2, v0}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    move-object v1, p1

    check-cast v1, Lcom/ctc/wstx/dtd/MinimalDTDReader;

    :goto_14
    invoke-virtual {p2}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-virtual {p2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->findEntity(Ljava/lang/String;)Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object v2

    invoke-virtual {p0, p1, v0, v2}, Lcom/ctc/wstx/dtd/DTDAttribute;->checkEntity(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;Lcom/ctc/wstx/ent/EntityDecl;)V

    goto :goto_14

    :cond_26
    return-void
.end method
