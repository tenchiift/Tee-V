###### Class com.ctc.wstx.dtd.DTDNmTokenAttr (com.ctc.wstx.dtd.DTDNmTokenAttr)
.class public final Lcom/ctc/wstx/dtd/DTDNmTokenAttr;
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

    new-instance v0, Lcom/ctc/wstx/dtd/DTDNmTokenAttr;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    iget-object v2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDNmTokenAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    return-object v0
.end method

.method public getValueType()I
    .registers 2

    const/16 v0, 0x8

    return v0
.end method

.method public validate(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CIIZ)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    sub-int v0, p4, p3

    :goto_2
    if-ge p3, p4, :cond_f

    aget-char v1, p2, p3

    invoke-static {v1}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v1

    if-eqz v1, :cond_f

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    :cond_f
    if-lt p3, p4, :cond_18

    const-string p2, "Empty NMTOKEN value"

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/dtd/DTDValidatorBase;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_18
    :goto_18
    add-int/lit8 p4, p4, -0x1

    if-le p4, p3, :cond_25

    aget-char v1, p2, p4

    invoke-static {v1}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v1

    if-eqz v1, :cond_25

    goto :goto_18

    :cond_25
    move v1, p3

    :goto_26
    if-gt v1, p4, :cond_3e

    aget-char v2, p2, v1

    iget-boolean v3, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {v2, v3, v4}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(CZZ)Z

    move-result v3

    if-nez v3, :cond_3b

    const-string p2, "not valid NMTOKEN character"

    invoke-virtual {p0, p1, v2, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportInvalidChar(Lcom/ctc/wstx/dtd/DTDValidatorBase;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3b
    add-int/lit8 v1, v1, 0x1

    goto :goto_26

    :cond_3e
    if-eqz p5, :cond_4b

    sub-int/2addr p4, p3

    add-int/lit8 p4, p4, 0x1

    if-eq p4, v0, :cond_4b

    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p2, p3, p4}, Ljava/lang/String;-><init>([CII)V

    return-object p1

    :cond_4b
    const/4 p1, 0x0

    return-object p1
.end method

.method public validateDefault(Lcom/ctc/wstx/sr/InputProblemReporter;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->validateDefaultNmToken(Lcom/ctc/wstx/sr/InputProblemReporter;Z)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_b

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->setValue(Ljava/lang/String;)V

    :cond_b
    return-void
.end method
