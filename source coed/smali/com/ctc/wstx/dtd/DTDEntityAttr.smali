###### Class com.ctc.wstx.dtd.DTDEntityAttr (com.ctc.wstx.dtd.DTDEntityAttr)
.class public final Lcom/ctc/wstx/dtd/DTDEntityAttr;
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

    new-instance v0, Lcom/ctc/wstx/dtd/DTDEntityAttr;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    iget-object v2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDEntityAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    return-object v0
.end method

.method public getValueType()I
    .registers 2

    const/4 v0, 0x5

    return v0
.end method

.method public validate(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CIIZ)Ljava/lang/String;
    .registers 10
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

    const-string p2, "Empty ENTITY value"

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
    aget-char v0, p2, p3

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {v0, v1, v2}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(CZZ)Z

    move-result v1

    if-nez v1, :cond_3a

    const/16 v1, 0x3a

    if-eq v0, v1, :cond_3a

    const-string p2, "not valid as the first ID character"

    invoke-virtual {p0, p1, v0, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportInvalidChar(Lcom/ctc/wstx/dtd/DTDValidatorBase;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3a
    add-int/lit8 v0, p3, 0x1

    :goto_3c
    if-gt v0, p4, :cond_54

    aget-char v1, p2, v0

    iget-boolean v2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v3, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {v1, v2, v3}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(CZZ)Z

    move-result v2

    if-nez v2, :cond_51

    const-string p2, "not valid as an ID character"

    invoke-virtual {p0, p1, v1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportInvalidChar(Lcom/ctc/wstx/dtd/DTDValidatorBase;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_51
    add-int/lit8 v0, v0, 0x1

    goto :goto_3c

    :cond_54
    sub-int/2addr p4, p3

    add-int/lit8 p4, p4, 0x1

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/dtd/DTDAttribute;->findEntityDecl(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CII)Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object p1

    if-eqz p5, :cond_62

    invoke-virtual {p1}, Lcom/ctc/wstx/ent/EntityDecl;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_62
    const/4 p1, 0x0

    return-object p1
.end method

.method public validateDefault(Lcom/ctc/wstx/sr/InputProblemReporter;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->validateDefaultName(Lcom/ctc/wstx/sr/InputProblemReporter;Z)Ljava/lang/String;

    move-result-object v0

    if-eqz p2, :cond_b

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {p2, v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->setValue(Ljava/lang/String;)V

    :cond_b
    move-object p2, p1

    check-cast p2, Lcom/ctc/wstx/dtd/MinimalDTDReader;

    invoke-virtual {p2, v0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->findEntity(Ljava/lang/String;)Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->checkEntity(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;Lcom/ctc/wstx/ent/EntityDecl;)V

    return-void
.end method
