###### Class com.ctc.wstx.dtd.DTDCdataAttr (com.ctc.wstx.dtd.DTDCdataAttr)
.class public final Lcom/ctc/wstx/dtd/DTDCdataAttr;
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

    new-instance v0, Lcom/ctc/wstx/dtd/DTDCdataAttr;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    iget-object v2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDCdataAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    return-object v0
.end method

.method public normalize(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CII)Ljava/lang/String;
    .registers 5

    const/4 p1, 0x0

    return-object p1
.end method

.method public normalizeDefault()V
    .registers 1

    return-void
.end method

.method public validate(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CIIZ)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/codehaus/stax2/validation/XMLValidationException;
        }
    .end annotation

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

    return-void
.end method
