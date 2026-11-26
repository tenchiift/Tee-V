###### Class com.ctc.wstx.dtd.DTDValidatorBase (com.ctc.wstx.dtd.DTDValidatorBase)
.class public abstract Lcom/ctc/wstx/dtd/DTDValidatorBase;
.super Lorg/codehaus/stax2/validation/XMLValidator;

# interfaces
.implements Lcom/ctc/wstx/sr/NsDefaultProvider;


# static fields
.field static final DEFAULT_STACK_SIZE:I = 0x10

.field protected static final EMPTY_MAP:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation
.end field

.field static final EXP_MAX_ATTRS:I = 0x10

.field protected static final NO_ATTRS:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDAttribute;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected mAttrCount:I

.field protected mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

.field final mContext:Lorg/codehaus/stax2/validation/ValidationContext;

.field protected mCurrAttrDefs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDAttribute;",
            ">;"
        }
    .end annotation
.end field

.field protected mCurrElem:Lcom/ctc/wstx/dtd/DTDElement;

.field protected mElemCount:I

.field final mElemSpecs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDElement;",
            ">;"
        }
    .end annotation
.end field

.field protected mElems:[Lcom/ctc/wstx/dtd/DTDElement;

.field final mGeneralEntities:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation
.end field

.field final mHasNsDefaults:Z

.field protected mIdAttrIndex:I

.field protected mNormAttrs:Z

.field final mSchema:Lcom/ctc/wstx/dtd/DTDSubset;

.field mTmpAttrValueBuffer:[C

.field protected final transient mTmpKey:Lcom/ctc/wstx/util/PrefixedName;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->NO_ATTRS:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->EMPTY_MAP:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/dtd/DTDSubset;Lorg/codehaus/stax2/validation/ValidationContext;ZLjava/util/Map;Ljava/util/Map;)V
    .registers 10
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

    invoke-direct {p0}, Lorg/codehaus/stax2/validation/XMLValidator;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrElem:Lcom/ctc/wstx/dtd/DTDElement;

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElems:[Lcom/ctc/wstx/dtd/DTDElement;

    const/4 v1, 0x0

    iput v1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElemCount:I

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrAttrDefs:Ljava/util/HashMap;

    const/16 v2, 0x10

    new-array v3, v2, [Lcom/ctc/wstx/dtd/DTDAttribute;

    iput-object v3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    iput v1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mIdAttrIndex:I

    new-instance v1, Lcom/ctc/wstx/util/PrefixedName;

    invoke-direct {v1, v0, v0}, Lcom/ctc/wstx/util/PrefixedName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpKey:Lcom/ctc/wstx/util/PrefixedName;

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpAttrValueBuffer:[C

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mSchema:Lcom/ctc/wstx/dtd/DTDSubset;

    iput-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    iput-boolean p3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mHasNsDefaults:Z

    if-eqz p4, :cond_33

    invoke-interface {p4}, Ljava/util/Map;->size()I

    move-result p1

    if-nez p1, :cond_30

    goto :goto_33

    :cond_30
    iput-object p4, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElemSpecs:Ljava/util/Map;

    goto :goto_37

    :cond_33
    :goto_33
    sget-object p1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElemSpecs:Ljava/util/Map;

    :goto_37
    iput-object p5, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mGeneralEntities:Ljava/util/Map;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mNormAttrs:Z

    new-array p1, v2, [Lcom/ctc/wstx/dtd/DTDElement;

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElems:[Lcom/ctc/wstx/dtd/DTDElement;

    return-void
.end method


# virtual methods
.method public checkNsDefaults(Lcom/ctc/wstx/sr/InputElementStack;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrElem:Lcom/ctc/wstx/dtd/DTDElement;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDElement;->getNsDefaults()Ljava/util/HashMap;

    move-result-object v0

    if-eqz v0, :cond_38

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/sr/InputElementStack;->isPrefixLocallyDeclared(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_10

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/dtd/DTDAttribute;

    iget-object v3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-virtual {v1, v3, p0}, Lcom/ctc/wstx/dtd/DTDAttribute;->getDefaultValue(Lorg/codehaus/stax2/validation/ValidationContext;Lorg/codehaus/stax2/validation/XMLValidator;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Lcom/ctc/wstx/sr/InputElementStack;->addNsBinding(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_10

    :cond_38
    return-void
.end method

.method public doAddDefaultValue(Lcom/ctc/wstx/dtd/DTDAttribute;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-virtual {p1, v0, p0}, Lcom/ctc/wstx/dtd/DTDAttribute;->getDefaultValue(Lorg/codehaus/stax2/validation/ValidationContext;Lorg/codehaus/stax2/validation/XMLValidator;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_d

    const-string v1, "null default attribute value"

    invoke-static {v1}, Lcom/ctc/wstx/util/ExceptionUtil;->throwInternal(Ljava/lang/String;)V

    :cond_d
    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDAttribute;->getName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ctc/wstx/util/PrefixedName;->getPrefix()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    if-eqz v2, :cond_35

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_35

    iget-object v4, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v4, v2}, Lorg/codehaus/stax2/validation/ValidationContext;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_30

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_2e

    goto :goto_30

    :cond_2e
    move-object v3, v4

    goto :goto_35

    :cond_30
    :goto_30
    const-string v4, "Unbound namespace prefix \"{0}\" for default attribute \"{1}\""

    invoke-virtual {p0, v4, v2, p1}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_35
    :goto_35
    iget-object v4, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/PrefixedName;->getLocalName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1, v3, v2, v0}, Lorg/codehaus/stax2/validation/ValidationContext;->addDefaultAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_42

    return-void

    :cond_42
    :goto_42
    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    array-length v2, v1

    if-lt v0, v2, :cond_50

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->growArrayBy50Pct(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/ctc/wstx/dtd/DTDAttribute;

    iput-object v1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    goto :goto_42

    :cond_50
    :goto_50
    iget v1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    if-ge v1, v0, :cond_5e

    iget-object v2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    const/4 v3, 0x0

    aput-object v3, v2, v1

    goto :goto_50

    :cond_5e
    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    aput-object p1, v1, v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    return-void
.end method

.method public doReportValidationProblem(Ljava/lang/String;Ljavax/xml/stream/Location;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-nez p2, :cond_6

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p2

    :cond_6
    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    const/4 v1, 0x2

    invoke-direct {v0, p2, p1, v1}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;I)V

    invoke-virtual {v0, p0}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->setReporter(Lorg/codehaus/stax2/validation/XMLValidator;)V

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {p1, v0}, Lorg/codehaus/stax2/validation/ValidationContext;->reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public getAttributeType(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    aget-object p1, v0, p1

    if-nez p1, :cond_9

    const-string p1, "CDATA"

    return-object p1

    :cond_9
    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDAttribute;->getValueTypeString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getElemName()Lcom/ctc/wstx/util/PrefixedName;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElems:[Lcom/ctc/wstx/dtd/DTDElement;

    iget v1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElemCount:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDElement;->getName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v0

    return-object v0
.end method

.method public getEntityMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mGeneralEntities:Ljava/util/Map;

    return-object v0
.end method

.method public getIdAttrIndex()I
    .registers 6

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mIdAttrIndex:I

    const/4 v1, -0x2

    if-ne v0, v1, :cond_21

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrElem:Lcom/ctc/wstx/dtd/DTDElement;

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDElement;->getIdAttribute()Lcom/ctc/wstx/dtd/DTDAttribute;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v2, :cond_1d

    aget-object v4, v1, v3

    if-ne v4, v0, :cond_1a

    goto :goto_1e

    :cond_1a
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_1d
    const/4 v3, -0x1

    :goto_1e
    iput v3, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mIdAttrIndex:I

    return v3

    :cond_21
    return v0
.end method

.method public abstract getIdMap()Lcom/ctc/wstx/util/ElementIdMap;
.end method

.method public getLocation()Ljavax/xml/stream/Location;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0}, Lorg/codehaus/stax2/validation/ValidationContext;->getValidationLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    return-object v0
.end method

.method public getNotationAttrIndex()I
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrCount:I

    const/4 v1, 0x0

    :goto_3
    if-ge v1, v0, :cond_13

    iget-object v2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mAttrSpecs:[Lcom/ctc/wstx/dtd/DTDAttribute;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/ctc/wstx/dtd/DTDAttribute;->typeIsNotation()Z

    move-result v2

    if-eqz v2, :cond_10

    return v1

    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_13
    const/4 v0, -0x1

    return v0
.end method

.method public final getSchema()Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mSchema:Lcom/ctc/wstx/dtd/DTDSubset;

    return-object v0
.end method

.method public getTempAttrValueBuffer(I)[C
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpAttrValueBuffer:[C

    if-eqz v0, :cond_7

    array-length v0, v0

    if-ge v0, p1, :cond_11

    :cond_7
    const/16 v0, 0x64

    if-ge p1, v0, :cond_d

    const/16 p1, 0x64

    :cond_d
    new-array p1, p1, [C

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpAttrValueBuffer:[C

    :cond_11
    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpAttrValueBuffer:[C

    return-object p1
.end method

.method public hasNsDefaults()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mHasNsDefaults:Z

    return v0
.end method

.method public mayHaveNsDefaults(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpKey:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/util/PrefixedName;->reset(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/util/PrefixedName;

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mElemSpecs:Ljava/util/Map;

    iget-object p2, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mTmpKey:Lcom/ctc/wstx/util/PrefixedName;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/dtd/DTDElement;

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mCurrElem:Lcom/ctc/wstx/dtd/DTDElement;

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->hasNsDefaults()Z

    move-result p1

    if-eqz p1, :cond_1b

    const/4 p1, 0x1

    return p1

    :cond_1b
    const/4 p1, 0x0

    return p1
.end method

.method public abstract reallyValidating()Z
.end method

.method public reportValidationProblem(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->doReportValidationProblem(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    return-void
.end method

.method public reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-static {p1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->doReportValidationProblem(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    return-void
.end method

.method public reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    invoke-static {p1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->doReportValidationProblem(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    return-void
.end method

.method public reportValidationProblem(Ljava/lang/String;Ljavax/xml/stream/Location;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->doReportValidationProblem(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    return-void
.end method

.method public setAttrValueNormalization(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDValidatorBase;->mNormAttrs:Z

    return-void
.end method

.method public abstract validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[CII)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract validateElementAndAttributes()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract validateElementEnd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract validateElementStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public validateText(Ljava/lang/String;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    return-void
.end method

.method public validateText([CIIZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    return-void
.end method

.method public abstract validationCompleted(Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method
