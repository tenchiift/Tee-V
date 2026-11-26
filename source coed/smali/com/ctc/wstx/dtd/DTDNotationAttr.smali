###### Class com.ctc.wstx.dtd.DTDNotationAttr (com.ctc.wstx.dtd.DTDNotationAttr)
.class public final Lcom/ctc/wstx/dtd/DTDNotationAttr;
.super Lcom/ctc/wstx/dtd/DTDAttribute;


# instance fields
.field final mEnumValues:Lcom/ctc/wstx/util/WordResolver;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZLcom/ctc/wstx/util/WordResolver;)V
    .registers 7

    invoke-direct/range {p0 .. p5}, Lcom/ctc/wstx/dtd/DTDAttribute;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V

    move-object p1, p0

    iput-object p6, p1, Lcom/ctc/wstx/dtd/DTDNotationAttr;->mEnumValues:Lcom/ctc/wstx/util/WordResolver;

    return-void
.end method


# virtual methods
.method public cloneWith(I)Lcom/ctc/wstx/dtd/DTDAttribute;
    .registers 9

    new-instance v0, Lcom/ctc/wstx/dtd/DTDNotationAttr;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    iget-object v2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    iget-object v6, p0, Lcom/ctc/wstx/dtd/DTDNotationAttr;->mEnumValues:Lcom/ctc/wstx/util/WordResolver;

    move v3, p1

    invoke-direct/range {v0 .. v6}, Lcom/ctc/wstx/dtd/DTDNotationAttr;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZLcom/ctc/wstx/util/WordResolver;)V

    return-object v0
.end method

.method public getValueType()I
    .registers 2

    const/4 v0, 0x7

    return v0
.end method

.method public typeIsNotation()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public validate(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CIIZ)Ljava/lang/String;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v5, p0, Lcom/ctc/wstx/dtd/DTDNotationAttr;->mEnumValues:Lcom/ctc/wstx/util/WordResolver;

    move-object v0, p0

    move-object v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDAttribute;->validateEnumValue([CIIZLcom/ctc/wstx/util/WordResolver;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_2f

    new-instance p2, Ljava/lang/String;

    sub-int p4, v3, v2

    invoke-direct {p2, v1, v2, p4}, Ljava/lang/String;-><init>([CII)V

    const-string p3, "Invalid notation value \'"

    const-string p4, "\': has to be one of ("

    invoke-static {p3, p2, p4}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, v0, Lcom/ctc/wstx/dtd/DTDNotationAttr;->mEnumValues:Lcom/ctc/wstx/util/WordResolver;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, ")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/dtd/DTDValidatorBase;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2f
    return-object p2
.end method

.method public validateDefault(Lcom/ctc/wstx/sr/InputProblemReporter;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->validateDefaultName(Lcom/ctc/wstx/sr/InputProblemReporter;Z)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDNotationAttr;->mEnumValues:Lcom/ctc/wstx/util/WordResolver;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/util/WordResolver;->find(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_25

    const-string v2, "Invalid default value \'"

    const-string v3, "\': has to be one of ("

    invoke-static {v2, v0, v3}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/ctc/wstx/dtd/DTDNotationAttr;->mEnumValues:Lcom/ctc/wstx/util/WordResolver;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;)Ljava/lang/String;

    :cond_25
    if-eqz p2, :cond_2c

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->setValue(Ljava/lang/String;)V

    :cond_2c
    return-void
.end method
