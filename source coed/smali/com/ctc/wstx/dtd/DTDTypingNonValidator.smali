###### Class com.ctc.wstx.dtd.DTDTypingNonValidator (com.ctc.wstx.dtd.DTDTypingNonValidator)
.class public Lcom/ctc/wstx/dtd/DTDTypingNonValidator;
.super Lcom/ctc/wstx/dtd/DTDValidatorBase;


# instance fields
.field protected mCurrDefaultAttrs:Ljava/util/BitSet;

.field protected mHasAttrDefaults:Z

.field protected mHasNormalizableAttrs:Z

.field protected mTmpDefaultAttrs:Ljava/util/BitSet;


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

    iput-boolean p2, p1, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mHasAttrDefaults:Z

    const/4 p3, 0x0

    iput-object p3, p1, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mCurrDefaultAttrs:Ljava/util/BitSet;

    iput-boolean p2, p1, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mHasNormalizableAttrs:Z

    return-void
.end method


# virtual methods
.method public getIdMap()Lcom/ctc/wstx/util/ElementIdMap;
    .registers 2

    invoke-static {}, Lcom/ctc/wstx/util/ExceptionUtil;->throwGenericInternal()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final reallyValidating()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public setAttrValueNormalization(Z)V
    .registers 2

    return-void
.end method

.method public validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrAttrDefs:Ljava/util/HashMap;

    iget-object p4, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpKey:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {p4, p3, p1}, Lcom/ctc/wstx/util/PrefixedName;->reset(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/util/PrefixedName;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/dtd/DTDAttribute;

    iget p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    add-int/lit8 p3, p2, 0x1

    iput p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    array-length p4, p3

    if-lt p2, p4, :cond_21

    invoke-static {p3}, Lcom/ctc/wstx/util/DataUtil;->growArrayBy50Pct(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [Lcom/ctc/wstx/dtd/DTDAttribute;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    :cond_21
    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    aput-object p1, p3, p2

    if-eqz p1, :cond_36

    iget-boolean p2, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mHasAttrDefaults:Z

    if-eqz p2, :cond_36

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDAttribute;->getSpecialIndex()I

    move-result p1

    if-ltz p1, :cond_36

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mCurrDefaultAttrs:Ljava/util/BitSet;

    invoke-virtual {p2, p1}, Ljava/util/BitSet;->set(I)V

    :cond_36
    const/4 p1, 0x0

    return-object p1
.end method

.method public validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[CII)Ljava/lang/String;
    .registers 8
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

    iget p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    add-int/lit8 p3, p2, 0x1

    iput p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    array-length v0, p3

    if-lt p2, v0, :cond_21

    invoke-static {p3}, Lcom/ctc/wstx/util/DataUtil;->growArrayBy50Pct(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [Lcom/ctc/wstx/dtd/DTDAttribute;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    :cond_21
    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    aput-object p1, p3, p2

    if-eqz p1, :cond_3f

    iget-boolean p2, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mHasAttrDefaults:Z

    if-eqz p2, :cond_36

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDAttribute;->getSpecialIndex()I

    move-result p2

    if-ltz p2, :cond_36

    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mCurrDefaultAttrs:Ljava/util/BitSet;

    invoke-virtual {p3, p2}, Ljava/util/BitSet;->set(I)V

    :cond_36
    iget-boolean p2, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mHasNormalizableAttrs:Z

    if-eqz p2, :cond_3f

    invoke-virtual {p1, p0, p4, p5, p6}, Lcom/ctc/wstx/dtd/DTDAttribute;->normalize(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CII)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3f
    const/4 p1, 0x0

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
    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mHasAttrDefaults:Z

    if-eqz v1, :cond_31

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mCurrDefaultAttrs:Ljava/util/BitSet;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDElement;->getSpecialCount()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/BitSet;->nextClearBit(I)I

    move-result v3

    :goto_15
    if-ge v3, v2, :cond_31

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDElement;->getSpecialAttrs()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ctc/wstx/dtd/DTDAttribute;

    invoke-virtual {v4}, Lcom/ctc/wstx/dtd/DTDAttribute;->hasDefaultValue()Z

    move-result v5

    if-eqz v5, :cond_2a

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->doAddDefaultValue(Lcom/ctc/wstx/dtd/DTDAttribute;)V

    :cond_2a
    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v1, v3}, Ljava/util/BitSet;->nextClearBit(I)I

    move-result v3

    goto :goto_15

    :cond_31
    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDElement;->getAllowedContentIfSpace()I

    move-result v0

    return v0
.end method

.method public validateElementEnd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElemCount:I

    add-int/lit8 p2, p1, -0x1

    iput p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElemCount:I

    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElems:[Lcom/ctc/wstx/dtd/DTDElement;

    const/4 v0, 0x0

    aput-object v0, p3, p2

    const/4 v0, 0x4

    const/4 v1, 0x1

    if-ge p2, v1, :cond_10

    return v0

    :cond_10
    add-int/lit8 p1, p1, -0x2

    aget-object p1, p3, p1

    if-nez p1, :cond_17

    return v0

    :cond_17
    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->getAllowedContentIfSpace()I

    move-result p1

    return p1
.end method

.method public validateElementStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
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

    if-lt p2, v0, :cond_22

    invoke-static {p3}, Lcom/ctc/wstx/util/DataUtil;->growArrayBy50Pct(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [Lcom/ctc/wstx/dtd/DTDElement;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElems:[Lcom/ctc/wstx/dtd/DTDElement;

    :cond_22
    iget-object p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElems:[Lcom/ctc/wstx/dtd/DTDElement;

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrElem:Lcom/ctc/wstx/dtd/DTDElement;

    aput-object p1, p3, p2

    const/4 p2, 0x0

    iput p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    const/4 p3, -0x2

    iput p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mIdAttrIndex:I

    const/4 p3, 0x0

    if-nez p1, :cond_3c

    sget-object p1, Lcom/ctc/wstx/dtd/DTDValidatorBase;->NO_ATTRS:Ljava/util/HashMap;

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrAttrDefs:Ljava/util/HashMap;

    iput-boolean p2, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mHasAttrDefaults:Z

    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mCurrDefaultAttrs:Ljava/util/BitSet;

    iput-boolean p2, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mHasNormalizableAttrs:Z

    return-void

    :cond_3c
    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->getAttributes()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrAttrDefs:Ljava/util/HashMap;

    if-nez v0, :cond_4f

    sget-object p1, Lcom/ctc/wstx/dtd/DTDValidatorBase;->NO_ATTRS:Ljava/util/HashMap;

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrAttrDefs:Ljava/util/HashMap;

    iput-boolean p2, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mHasAttrDefaults:Z

    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mCurrDefaultAttrs:Ljava/util/BitSet;

    iput-boolean p2, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mHasNormalizableAttrs:Z

    return-void

    :cond_4f
    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mNormAttrs:Z

    if-nez v0, :cond_59

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->attrsNeedValidation()Z

    move-result v0

    if-eqz v0, :cond_5a

    :cond_59
    const/4 p2, 0x1

    :cond_5a
    iput-boolean p2, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mHasNormalizableAttrs:Z

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->hasAttrDefaultValues()Z

    move-result p2

    iput-boolean p2, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mHasAttrDefaults:Z

    if-eqz p2, :cond_7a

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->getSpecialCount()I

    move-result p1

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mTmpDefaultAttrs:Ljava/util/BitSet;

    if-nez p2, :cond_74

    new-instance p2, Ljava/util/BitSet;

    invoke-direct {p2, p1}, Ljava/util/BitSet;-><init>(I)V

    iput-object p2, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mTmpDefaultAttrs:Ljava/util/BitSet;

    goto :goto_77

    :cond_74
    invoke-virtual {p2}, Ljava/util/BitSet;->clear()V

    :goto_77
    iput-object p2, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mCurrDefaultAttrs:Ljava/util/BitSet;

    return-void

    :cond_7a
    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;->mCurrDefaultAttrs:Ljava/util/BitSet;

    return-void
.end method

.method public validationCompleted(Z)V
    .registers 2

    return-void
.end method
