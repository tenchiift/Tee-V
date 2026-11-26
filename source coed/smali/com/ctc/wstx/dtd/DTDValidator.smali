###### Class com.ctc.wstx.dtd.DTDValidator (com.ctc.wstx.dtd.DTDValidator)
.class public Lcom/ctc/wstx/dtd/DTDValidator;
.super Lcom/ctc/wstx/dtd/DTDValidatorBase;


# instance fields
.field protected mCurrHasAnyFixed:Z

.field protected mCurrSpecialAttrs:Ljava/util/BitSet;

.field protected mIdMap:Lcom/ctc/wstx/util/ElementIdMap;

.field protected mReportDuplicateErrors:Z

.field protected mTmpSpecialAttrs:Ljava/util/BitSet;

.field protected mValidators:[Lcom/ctc/wstx/dtd/StructValidator;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/dtd/DTDSubset;Lorg/codehaus/stax2/validation/ValidationContext;ZLjava/util/Map;Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ctc/wstx/dtd/DTDSubset;",
            "Lorg/codehaus/stax2/validation/ValidationContext;",
            "Z",
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDElement;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;)V"
        }
    .end annotation

    invoke-direct/range {p0 .. p5}, Lcom/ctc/wstx/dtd/DTDValidatorBase;-><init>(Lcom/ctc/wstx/dtd/DTDSubset;Lorg/codehaus/stax2/validation/ValidationContext;ZLjava/util/Map;Ljava/util/Map;)V

    move-object p1, p0

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/ctc/wstx/dtd/DTDValidator;->mReportDuplicateErrors:Z

    const/4 p3, 0x0

    iput-object p3, p1, Lcom/ctc/wstx/dtd/DTDValidator;->mIdMap:Lcom/ctc/wstx/util/ElementIdMap;

    iput-object p3, p1, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrSpecialAttrs:Ljava/util/BitSet;

    iput-boolean p2, p1, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrHasAnyFixed:Z

    const/16 p2, 0x10

    new-array p2, p2, [Lcom/ctc/wstx/dtd/StructValidator;

    iput-object p2, p1, Lcom/ctc/wstx/dtd/DTDValidator;->mValidators:[Lcom/ctc/wstx/dtd/StructValidator;

    return-void
.end method


# virtual methods
.method public checkIdRefs()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mIdMap:Lcom/ctc/wstx/util/ElementIdMap;

    if-eqz v0, :cond_40

    invoke-virtual {v0}, Lcom/ctc/wstx/util/ElementIdMap;->getFirstUndefined()Lcom/ctc/wstx/util/ElementId;

    move-result-object v0

    if-eqz v0, :cond_40

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Undefined id \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/util/ElementId;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\': referenced from element <"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/ElementId;->getElemName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ">, attribute \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/ElementId;->getAttrName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/ctc/wstx/util/ElementId;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->reportValidationProblem(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    :cond_40
    return-void
.end method

.method public getIdMap()Lcom/ctc/wstx/util/ElementIdMap;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mIdMap:Lcom/ctc/wstx/util/ElementIdMap;

    if-nez v0, :cond_b

    new-instance v0, Lcom/ctc/wstx/util/ElementIdMap;

    invoke-direct {v0}, Lcom/ctc/wstx/util/ElementIdMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mIdMap:Lcom/ctc/wstx/util/ElementIdMap;

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mIdMap:Lcom/ctc/wstx/util/ElementIdMap;

    return-object v0
.end method

.method public final reallyValidating()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrAttrDefs:Ljava/util/HashMap;

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpKey:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v0, p3, p1}, Lcom/ctc/wstx/util/PrefixedName;->reset(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/util/PrefixedName;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/dtd/DTDAttribute;

    if-nez p1, :cond_24

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrElem:Lcom/ctc/wstx/dtd/DTDElement;

    if-eqz p1, :cond_23

    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_VLD_UNKNOWN_ATTR:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpKey:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {p3}, Lcom/ctc/wstx/util/PrefixedName;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p2, p1, p3}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_23
    return-object p4

    :cond_24
    iget p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    add-int/lit8 p3, p2, 0x1

    iput p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    array-length v0, p3

    if-lt p2, v0, :cond_37

    invoke-static {p3}, Lcom/ctc/wstx/util/DataUtil;->growArrayBy50Pct(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [Lcom/ctc/wstx/dtd/DTDAttribute;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    :cond_37
    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    aput-object p1, p3, p2

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrSpecialAttrs:Ljava/util/BitSet;

    if-eqz p2, :cond_4a

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDAttribute;->getSpecialIndex()I

    move-result p2

    if-ltz p2, :cond_4a

    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrSpecialAttrs:Ljava/util/BitSet;

    invoke-virtual {p3, p2}, Ljava/util/BitSet;->set(I)V

    :cond_4a
    iget-boolean p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mNormAttrs:Z

    invoke-virtual {p1, p0, p4, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->validate(Lcom/ctc/wstx/dtd/DTDValidatorBase;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p2

    iget-boolean p3, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrHasAnyFixed:Z

    if-eqz p3, :cond_9a

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDAttribute;->isFixed()Z

    move-result p3

    if-eqz p3, :cond_9a

    if-nez p2, :cond_5d

    goto :goto_5e

    :cond_5d
    move-object p4, p2

    :goto_5e
    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-virtual {p1, p3, p0}, Lcom/ctc/wstx/dtd/DTDAttribute;->getDefaultValue(Lorg/codehaus/stax2/validation/ValidationContext;Lorg/codehaus/stax2/validation/XMLValidator;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Value of attribute \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "\" (element <"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrElem:Lcom/ctc/wstx/dtd/DTDElement;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ">) not \""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" as expected, but \""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->reportValidationProblem(Ljava/lang/String;)V

    :cond_9a
    return-object p2
.end method

.method public validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[CII)Ljava/lang/String;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrAttrDefs:Ljava/util/HashMap;

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpKey:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v0, p3, p1}, Lcom/ctc/wstx/util/PrefixedName;->reset(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/util/PrefixedName;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lcom/ctc/wstx/dtd/DTDAttribute;

    if-nez v0, :cond_2b

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrElem:Lcom/ctc/wstx/dtd/DTDElement;

    if-eqz p1, :cond_24

    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_VLD_UNKNOWN_ATTR:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpKey:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {p3}, Lcom/ctc/wstx/util/PrefixedName;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p2, p1, p3}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_24
    new-instance p1, Ljava/lang/String;

    sub-int/2addr p6, p5

    invoke-direct {p1, p4, p5, p6}, Ljava/lang/String;-><init>([CII)V

    return-object p1

    :cond_2b
    iget p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    add-int/lit8 p2, p1, 0x1

    iput p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    array-length p3, p2

    if-lt p1, p3, :cond_3e

    invoke-static {p2}, Lcom/ctc/wstx/util/DataUtil;->growArrayBy50Pct(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/ctc/wstx/dtd/DTDAttribute;

    iput-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    :cond_3e
    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    aput-object v0, p2, p1

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrSpecialAttrs:Ljava/util/BitSet;

    if-eqz p1, :cond_51

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDAttribute;->getSpecialIndex()I

    move-result p1

    if-ltz p1, :cond_51

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrSpecialAttrs:Ljava/util/BitSet;

    invoke-virtual {p2, p1}, Ljava/util/BitSet;->set(I)V

    :cond_51
    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mNormAttrs:Z

    move-object v1, p0

    move-object v2, p4

    move v3, p5

    move v4, p6

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDAttribute;->validate(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CIIZ)Ljava/lang/String;

    move-result-object p1

    iget-boolean p2, v1, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrHasAnyFixed:Z

    if-eqz p2, :cond_b5

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDAttribute;->isFixed()Z

    move-result p2

    if-eqz p2, :cond_b5

    iget-object p2, v1, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-virtual {v0, p2, p0}, Lcom/ctc/wstx/dtd/DTDAttribute;->getDefaultValue(Lorg/codehaus/stax2/validation/ValidationContext;Lorg/codehaus/stax2/validation/XMLValidator;)Ljava/lang/String;

    move-result-object p2

    if-nez p1, :cond_74

    sub-int p6, v4, v3

    invoke-static {p2, v2, v3, p6}, Lcom/ctc/wstx/util/StringUtil;->matches(Ljava/lang/String;[CII)Z

    move-result p3

    goto :goto_78

    :cond_74
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    :goto_78
    if-nez p3, :cond_b5

    if-nez p1, :cond_84

    new-instance p3, Ljava/lang/String;

    sub-int p6, v4, v3

    invoke-direct {p3, v2, v3, p6}, Ljava/lang/String;-><init>([CII)V

    goto :goto_85

    :cond_84
    move-object p3, p1

    :goto_85
    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "Value of #FIXED attribute \""

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p5, "\" (element <"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p5, v1, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrElem:Lcom/ctc/wstx/dtd/DTDElement;

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p5, ">) not \""

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\" as expected, but \""

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\""

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->reportValidationProblem(Ljava/lang/String;)V

    :cond_b5
    return-object p1
.end method

.method public validateElementAndAttributes()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrElem:Lcom/ctc/wstx/dtd/DTDElement;

    if-nez v0, :cond_6

    const/4 v0, 0x4

    return v0

    :cond_6
    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrSpecialAttrs:Ljava/util/BitSet;

    if-eqz v1, :cond_35

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDElement;->getSpecialCount()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/BitSet;->nextClearBit(I)I

    move-result v3

    :goto_13
    if-ge v3, v2, :cond_35

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDElement;->getSpecialAttrs()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ctc/wstx/dtd/DTDAttribute;

    invoke-virtual {v4}, Lcom/ctc/wstx/dtd/DTDAttribute;->isRequired()Z

    move-result v5

    if-eqz v5, :cond_2b

    const-string v5, "Required attribute \"{0}\" missing from element <{1}>"

    invoke-virtual {p0, v5, v4, v0}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2e

    :cond_2b
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->doAddDefaultValue(Lcom/ctc/wstx/dtd/DTDAttribute;)V

    :goto_2e
    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v1, v3}, Ljava/util/BitSet;->nextClearBit(I)I

    move-result v3

    goto :goto_13

    :cond_35
    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDElement;->getAllowedContent()I

    move-result v0

    return v0
.end method

.method public validateElementEnd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElemCount:I

    add-int/lit8 p2, p1, -0x1

    const/4 p3, 0x1

    if-gez p2, :cond_8

    return p3

    :cond_8
    iput p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElemCount:I

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElems:[Lcom/ctc/wstx/dtd/DTDElement;

    aget-object v1, v0, p2

    const/4 v2, 0x0

    aput-object v2, v0, p2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mValidators:[Lcom/ctc/wstx/dtd/StructValidator;

    aget-object v3, v0, p2

    aput-object v2, v0, p2

    if-eqz v3, :cond_38

    invoke-virtual {v3}, Lcom/ctc/wstx/dtd/StructValidator;->fullyValid()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_38

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Validation error, element </"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ">: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->reportValidationProblem(Ljava/lang/String;)V

    :cond_38
    if-ge p2, p3, :cond_3b

    return p3

    :cond_3b
    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElems:[Lcom/ctc/wstx/dtd/DTDElement;

    add-int/lit8 p1, p1, -0x2

    aget-object p1, p2, p1

    if-nez p1, :cond_45

    const/4 p1, 0x4

    return p1

    :cond_45
    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->getAllowedContent()I

    move-result p1

    return p1
.end method

.method public validateElementStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpKey:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {p2, p3, p1}, Lcom/ctc/wstx/util/PrefixedName;->reset(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/util/PrefixedName;

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElemSpecs:Ljava/util/Map;

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpKey:Lcom/ctc/wstx/util/PrefixedName;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/dtd/DTDElement;

    iget p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElemCount:I

    add-int/lit8 p3, p2, 0x1

    iput p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElemCount:I

    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElems:[Lcom/ctc/wstx/dtd/DTDElement;

    array-length v0, p3

    if-lt p2, v0, :cond_2c

    invoke-static {p3}, Lcom/ctc/wstx/util/DataUtil;->growArrayBy50Pct(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [Lcom/ctc/wstx/dtd/DTDElement;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElems:[Lcom/ctc/wstx/dtd/DTDElement;

    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mValidators:[Lcom/ctc/wstx/dtd/StructValidator;

    invoke-static {p3}, Lcom/ctc/wstx/util/DataUtil;->growArrayBy50Pct(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [Lcom/ctc/wstx/dtd/StructValidator;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mValidators:[Lcom/ctc/wstx/dtd/StructValidator;

    :cond_2c
    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElems:[Lcom/ctc/wstx/dtd/DTDElement;

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrElem:Lcom/ctc/wstx/dtd/DTDElement;

    aput-object p1, p3, p2

    if-eqz p1, :cond_3a

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->isDefined()Z

    move-result p3

    if-nez p3, :cond_45

    :cond_3a
    sget-object p3, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_VLD_UNKNOWN_ELEM:Ljava/lang/String;

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpKey:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/PrefixedName;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p3, v0}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_45
    const/4 p3, 0x0

    if-lez p2, :cond_4f

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mValidators:[Lcom/ctc/wstx/dtd/StructValidator;

    add-int/lit8 v1, p2, -0x1

    aget-object v0, v0, v1

    goto :goto_50

    :cond_4f
    move-object v0, p3

    :goto_50
    const/4 v1, 0x0

    if-eqz v0, :cond_bc

    if-eqz p1, :cond_bc

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->getName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/dtd/StructValidator;->tryToValidate(Lcom/ctc/wstx/util/PrefixedName;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_bc

    const-string v2, "$END"

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    iget-object v3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElems:[Lcom/ctc/wstx/dtd/DTDElement;

    add-int/lit8 v4, p2, -0x1

    aget-object v3, v3, v4

    invoke-virtual {v3}, Lcom/ctc/wstx/dtd/DTDElement;->toString()Ljava/lang/String;

    move-result-object v3

    if-ltz v2, :cond_97

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "</"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ">"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x4

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_97
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Validation error, encountered element <"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->getName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "> as a child of <"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ">: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->reportValidationProblem(Ljava/lang/String;)V

    :cond_bc
    iput v1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    const/4 v0, -0x2

    iput v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mIdAttrIndex:I

    if-nez p1, :cond_d0

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mValidators:[Lcom/ctc/wstx/dtd/StructValidator;

    aput-object p3, p1, p2

    sget-object p1, Lcom/ctc/wstx/dtd/DTDValidatorBase;->NO_ATTRS:Ljava/util/HashMap;

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrAttrDefs:Ljava/util/HashMap;

    iput-boolean v1, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrHasAnyFixed:Z

    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrSpecialAttrs:Ljava/util/BitSet;

    return-void

    :cond_d0
    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mValidators:[Lcom/ctc/wstx/dtd/StructValidator;

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->getValidator()Lcom/ctc/wstx/dtd/StructValidator;

    move-result-object v1

    aput-object v1, v0, p2

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->getAttributes()Ljava/util/HashMap;

    move-result-object p2

    iput-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrAttrDefs:Ljava/util/HashMap;

    if-nez p2, :cond_e4

    sget-object p2, Lcom/ctc/wstx/dtd/DTDValidatorBase;->NO_ATTRS:Ljava/util/HashMap;

    iput-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrAttrDefs:Ljava/util/HashMap;

    :cond_e4
    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->hasFixedAttrs()Z

    move-result p2

    iput-boolean p2, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrHasAnyFixed:Z

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->getSpecialCount()I

    move-result p1

    if-nez p1, :cond_f3

    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrSpecialAttrs:Ljava/util/BitSet;

    return-void

    :cond_f3
    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mTmpSpecialAttrs:Ljava/util/BitSet;

    if-nez p2, :cond_ff

    new-instance p2, Ljava/util/BitSet;

    invoke-direct {p2, p1}, Ljava/util/BitSet;-><init>(I)V

    iput-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mTmpSpecialAttrs:Ljava/util/BitSet;

    goto :goto_102

    :cond_ff
    invoke-virtual {p2}, Ljava/util/BitSet;->clear()V

    :goto_102
    iput-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidator;->mCurrSpecialAttrs:Ljava/util/BitSet;

    return-void
.end method

.method public validationCompleted(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDValidator;->checkIdRefs()V

    return-void
.end method
