###### Class com.ctc.wstx.dtd.DTDIdAttr (com.ctc.wstx.dtd.DTDIdAttr)
.class public final Lcom/ctc/wstx/dtd/DTDIdAttr;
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

    new-instance v0, Lcom/ctc/wstx/dtd/DTDIdAttr;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    iget-object v2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDIdAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    return-object v0
.end method

.method public getValueType()I
    .registers 2

    const/4 v0, 0x2

    return v0
.end method

.method public typeIsId()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public validate(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CIIZ)Ljava/lang/String;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    move v2, p3

    :goto_1
    if-ge v2, p4, :cond_e

    aget-char p3, p2, v2

    invoke-static {p3}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result p3

    if-eqz p3, :cond_e

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_e
    if-lt v2, p4, :cond_17

    const-string p2, "Empty ID value"

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/dtd/DTDValidatorBase;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_17
    :goto_17
    add-int/lit8 p4, p4, -0x1

    if-le p4, v2, :cond_24

    aget-char p3, p2, p4

    invoke-static {p3}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result p3

    if-eqz p3, :cond_24

    goto :goto_17

    :cond_24
    aget-char p3, p2, v2

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {p3, v0, v1}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(CZZ)Z

    move-result v0

    if-nez v0, :cond_37

    const-string p2, "not valid as the first ID character"

    invoke-virtual {p0, p1, p3, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportInvalidChar(Lcom/ctc/wstx/dtd/DTDValidatorBase;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_37
    add-int/lit8 v0, v2, 0x1

    move v4, p3

    :goto_3a
    if-gt v0, p4, :cond_55

    aget-char p3, p2, v0

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v3, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {p3, v1, v3}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(CZZ)Z

    move-result v1

    if-nez v1, :cond_4f

    const-string p2, "not valid as an ID character"

    invoke-virtual {p0, p1, p3, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportInvalidChar(Lcom/ctc/wstx/dtd/DTDValidatorBase;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4f
    mul-int/lit8 v4, v4, 0x1f

    add-int/2addr v4, p3

    add-int/lit8 v0, v0, 0x1

    goto :goto_3a

    :cond_55
    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->getIdMap()Lcom/ctc/wstx/util/ElementIdMap;

    move-result-object v0

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->getElemName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v6

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v5

    sub-int/2addr p4, v2

    add-int/lit8 v3, p4, 0x1

    iget-object v7, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    move-object v1, p2

    invoke-virtual/range {v0 .. v7}, Lcom/ctc/wstx/util/ElementIdMap;->addDefined([CIIILjavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/util/ElementId;

    move-result-object p2

    invoke-virtual {p2}, Lcom/ctc/wstx/util/ElementId;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p3

    if-eq p3, v5, :cond_94

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Duplicate id \'"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/ctc/wstx/util/ElementId;->getId()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, "\', first declared at "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/ctc/wstx/util/ElementId;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/dtd/DTDValidatorBase;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_94
    if-eqz p5, :cond_9b

    invoke-virtual {p2}, Lcom/ctc/wstx/util/ElementId;->getId()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9b
    const/4 p1, 0x0

    return-object p1
.end method

.method public validateDefault(Lcom/ctc/wstx/sr/InputProblemReporter;Z)V
    .registers 3

    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_INTERNAL:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
