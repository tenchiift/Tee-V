###### Class com.ctc.wstx.dtd.DTDIdRefsAttr (com.ctc.wstx.dtd.DTDIdRefsAttr)
.class public final Lcom/ctc/wstx/dtd/DTDIdRefsAttr;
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

    new-instance v0, Lcom/ctc/wstx/dtd/DTDIdRefsAttr;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    iget-object v2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDIdRefsAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    return-object v0
.end method

.method public getValueType()I
    .registers 2

    const/4 v0, 0x4

    return v0
.end method

.method public validate(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CIIZ)Ljava/lang/String;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    move/from16 v0, p4

    move/from16 v1, p3

    :goto_4
    if-ge v1, v0, :cond_11

    aget-char v2, p2, v1

    invoke-static {v2}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v2

    if-eqz v2, :cond_11

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_11
    if-lt v1, v0, :cond_1a

    const-string v0, "Empty IDREFS value"

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/dtd/DTDValidatorBase;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1a
    :goto_1a
    add-int/lit8 v0, v0, -0x1

    if-le v0, v1, :cond_27

    aget-char v2, p2, v0

    invoke-static {v2}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v2

    if-eqz v2, :cond_27

    goto :goto_1a

    :cond_27
    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->getIdMap()Lcom/ctc/wstx/util/ElementIdMap;

    move-result-object v2

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v7

    const/4 v10, 0x0

    move v4, v1

    move-object v1, v10

    move-object v11, v1

    :cond_33
    if-gt v4, v0, :cond_a8

    aget-char v3, p2, v4

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v6, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {v3, v5, v6}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(CZZ)Z

    move-result v5

    if-nez v5, :cond_48

    const-string v0, "not valid as the first IDREFS character"

    invoke-virtual {p0, p1, v3, v0}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportInvalidChar(Lcom/ctc/wstx/dtd/DTDValidatorBase;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_48
    add-int/lit8 v5, v4, 0x1

    move v6, v3

    move v12, v5

    :goto_4c
    if-gt v12, v0, :cond_6e

    aget-char v3, p2, v12

    invoke-static {v3}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v5

    if-eqz v5, :cond_57

    goto :goto_6e

    :cond_57
    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v8, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {v3, v5, v8}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(CZZ)Z

    move-result v5

    if-nez v5, :cond_68

    const-string v0, "not valid as an IDREFS character"

    invoke-virtual {p0, p1, v3, v0}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportInvalidChar(Lcom/ctc/wstx/dtd/DTDValidatorBase;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_68
    mul-int/lit8 v6, v6, 0x1f

    add-int/2addr v6, v3

    add-int/lit8 v12, v12, 0x1

    goto :goto_4c

    :cond_6e
    :goto_6e
    sub-int v5, v12, v4

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->getElemName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v8

    iget-object v9, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    move-object v3, p2

    invoke-virtual/range {v2 .. v9}, Lcom/ctc/wstx/util/ElementIdMap;->addReferenced([CIIILjavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/util/ElementId;

    move-result-object v4

    add-int/lit8 v12, v12, 0x1

    if-eqz p5, :cond_85

    if-nez v11, :cond_87

    invoke-virtual {v4}, Lcom/ctc/wstx/util/ElementId;->getId()Ljava/lang/String;

    move-result-object v11

    :cond_85
    :goto_85
    move v4, v12

    goto :goto_9b

    :cond_87
    if-nez v1, :cond_8e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :cond_8e
    invoke-virtual {v4}, Lcom/ctc/wstx/util/ElementId;->getId()Ljava/lang/String;

    move-result-object v11

    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_85

    :goto_9b
    if-gt v4, v0, :cond_33

    aget-char v3, p2, v4

    invoke-static {v3}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v3

    if-eqz v3, :cond_33

    add-int/lit8 v4, v4, 0x1

    goto :goto_9b

    :cond_a8
    if-eqz p5, :cond_b2

    if-eqz v1, :cond_b1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b1
    return-object v11

    :cond_b2
    return-object v10
.end method

.method public validateDefault(Lcom/ctc/wstx/sr/InputProblemReporter;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->validateDefaultNames(Lcom/ctc/wstx/sr/InputProblemReporter;Z)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_b

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->setValue(Ljava/lang/String;)V

    :cond_b
    return-void
.end method
