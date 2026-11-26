###### Class com.ctc.wstx.sr.InputElementStack (com.ctc.wstx.sr.InputElementStack)
.class public final Lcom/ctc/wstx/sr/InputElementStack;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/codehaus/stax2/AttributeInfo;
.implements Ljavax/xml/namespace/NamespaceContext;
.implements Lorg/codehaus/stax2/validation/ValidationContext;


# static fields
.field static final ID_ATTR_NONE:I = -0x1


# instance fields
.field protected final mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

.field protected final mConfig:Lcom/ctc/wstx/api/ReaderConfig;

.field protected mCurrElement:Lcom/ctc/wstx/sr/Element;

.field protected mDepth:I

.field protected mFreeElement:Lcom/ctc/wstx/sr/Element;

.field protected mIdAttrIndex:I

.field protected mLastLocalName:Ljava/lang/String;

.field protected mLastName:Ljavax/xml/namespace/QName;

.field protected mLastNsContext:Lcom/ctc/wstx/util/BaseNsContext;

.field protected mLastNsURI:Ljava/lang/String;

.field protected mLastPrefix:Ljava/lang/String;

.field protected mMayHaveNsDefaults:Z

.field protected final mNamespaces:Lcom/ctc/wstx/util/StringVector;

.field protected final mNsAware:Z

.field protected mNsDefaultProvider:Lcom/ctc/wstx/sr/NsDefaultProvider;

.field protected mReporter:Lcom/ctc/wstx/sr/InputProblemReporter;

.field protected mTotalElements:J

.field protected mValidator:Lorg/codehaus/stax2/validation/XMLValidator;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/api/ReaderConfig;Z)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mReporter:Lcom/ctc/wstx/sr/InputProblemReporter;

    const/4 v1, 0x0

    iput v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mTotalElements:J

    new-instance v2, Lcom/ctc/wstx/util/StringVector;

    const/16 v3, 0x40

    invoke-direct {v2, v3}, Lcom/ctc/wstx/util/StringVector;-><init>(I)V

    iput-object v2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    iput-boolean v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mMayHaveNsDefaults:Z

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    const/4 v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mIdAttrIndex:I

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastLocalName:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastPrefix:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastNsURI:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastName:Ljavax/xml/namespace/QName;

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastNsContext:Lcom/ctc/wstx/util/BaseNsContext;

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mFreeElement:Lcom/ctc/wstx/sr/Element;

    iput-object p1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    iput-boolean p2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNsAware:Z

    new-instance v0, Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/sr/AttributeCollector;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Z)V

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    return-void
.end method

.method private throwIllegalIndex(II)V
    .registers 6

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal namespace index "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    shr-int/lit8 p1, p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "; current scope only has "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 p1, p2, 0x1

    const-string p2, " namespace declarations."

    invoke-static {v1, p1, p2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public addDefaultAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/ctc/wstx/sr/AttributeCollector;->addDefaultAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public addNsBinding(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x0

    if-eqz p2, :cond_9

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    :cond_9
    move-object p2, v0

    :cond_a
    if-eqz p1, :cond_12

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_17

    :cond_12
    iget-object p1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iput-object p2, p1, Lcom/ctc/wstx/sr/Element;->mDefaultNsURI:Ljava/lang/String;

    move-object p1, v0

    :cond_17
    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/util/StringVector;->addStrings(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public addValidator(Lorg/codehaus/stax2/validation/XMLValidator;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-nez v0, :cond_7

    iput-object p1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    return-object p1

    :cond_7
    new-instance v1, Lorg/codehaus/stax2/validation/ValidatorPair;

    invoke-direct {v1, v0, p1}, Lorg/codehaus/stax2/validation/ValidatorPair;-><init>(Lorg/codehaus/stax2/validation/XMLValidator;Lorg/codehaus/stax2/validation/XMLValidator;)V

    iput-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    return-object p1
.end method

.method public connectReporter(Lcom/ctc/wstx/sr/InputProblemReporter;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mReporter:Lcom/ctc/wstx/sr/InputProblemReporter;

    return-void
.end method

.method public createNonTransientNsContext(Ljavax/xml/stream/Location;)Lcom/ctc/wstx/util/BaseNsContext;
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastNsContext:Lcom/ctc/wstx/util/BaseNsContext;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/StringVector;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_15

    invoke-static {}, Lcom/ctc/wstx/util/EmptyNamespaceContext;->getInstance()Lcom/ctc/wstx/util/EmptyNamespaceContext;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastNsContext:Lcom/ctc/wstx/util/BaseNsContext;

    return-object p1

    :cond_15
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/InputElementStack;->getCurrentNsCount()I

    move-result v2

    shl-int/lit8 v1, v2, 0x1

    new-instance v2, Lcom/ctc/wstx/sr/CompactNsContext;

    iget-object v3, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v3}, Lcom/ctc/wstx/util/StringVector;->asArray()[Ljava/lang/String;

    move-result-object v3

    sub-int v4, v0, v1

    invoke-direct {v2, p1, v3, v0, v4}, Lcom/ctc/wstx/sr/CompactNsContext;-><init>(Ljavax/xml/stream/Location;[Ljava/lang/String;II)V

    if-nez v1, :cond_2c

    iput-object v2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastNsContext:Lcom/ctc/wstx/util/BaseNsContext;

    :cond_2c
    return-object v2
.end method

.method public final findAttributeIndex(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/sr/AttributeCollector;->findIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public final getAttrCollector()Lcom/ctc/wstx/sr/AttributeCollector;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    return-object v0
.end method

.method public final getAttributeCount()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/AttributeCollector;->getCount()I

    move-result v0

    return v0
.end method

.method public getAttributeLocalName(I)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/InputElementStack;->getAttrCollector()Lcom/ctc/wstx/sr/AttributeCollector;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getLocalName(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getAttributeNamespace(I)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/InputElementStack;->getAttrCollector()Lcom/ctc/wstx/sr/AttributeCollector;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getURI(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getAttributePrefix(I)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/InputElementStack;->getAttrCollector()Lcom/ctc/wstx/sr/AttributeCollector;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getPrefix(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getAttributeType(I)Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mIdAttrIndex:I

    if-ne p1, v0, :cond_9

    if-ltz p1, :cond_9

    const-string p1, "ID"

    return-object p1

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-nez v0, :cond_10

    const-string p1, "CDATA"

    return-object p1

    :cond_10
    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/validation/XMLValidator;->getAttributeType(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getAttributeValue(I)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/InputElementStack;->getAttrCollector()Lcom/ctc/wstx/sr/AttributeCollector;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sr/InputElementStack;->findAttributeIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->getAttributeValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getBaseUri()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getCurrentElementName()Ljavax/xml/namespace/QName;
    .registers 5

    iget v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object v1, v0, Lcom/ctc/wstx/sr/Element;->mPrefix:Ljava/lang/String;

    if-nez v1, :cond_e

    const-string v1, ""

    :cond_e
    iget-object v2, v0, Lcom/ctc/wstx/sr/Element;->mNamespaceURI:Ljava/lang/String;

    iget-object v0, v0, Lcom/ctc/wstx/sr/Element;->mLocalName:Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastLocalName:Ljava/lang/String;

    if-eq v0, v3, :cond_1d

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastLocalName:Ljava/lang/String;

    iput-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastPrefix:Ljava/lang/String;

    iput-object v2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastNsURI:Ljava/lang/String;

    goto :goto_2c

    :cond_1d
    iget-object v3, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastPrefix:Ljava/lang/String;

    if-eq v1, v3, :cond_26

    iput-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastPrefix:Ljava/lang/String;

    iput-object v2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastNsURI:Ljava/lang/String;

    goto :goto_2c

    :cond_26
    iget-object v3, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastNsURI:Ljava/lang/String;

    if-eq v2, v3, :cond_34

    iput-object v2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastNsURI:Ljava/lang/String;

    :goto_2c
    new-instance v3, Ljavax/xml/namespace/QName;

    invoke-direct {v3, v2, v0, v1}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v3, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastName:Ljavax/xml/namespace/QName;

    return-object v3

    :cond_34
    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastName:Ljavax/xml/namespace/QName;

    return-object v0
.end method

.method public final getCurrentNsCount()I
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/StringVector;->size()I

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget v1, v1, Lcom/ctc/wstx/sr/Element;->mNsOffset:I

    sub-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final getDefaultNsURI()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object v0, v0, Lcom/ctc/wstx/sr/Element;->mDefaultNsURI:Ljava/lang/String;

    return-object v0

    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Illegal access, empty stack."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getDepth()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    return v0
.end method

.method public final getIdAttributeIndex()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mIdAttrIndex:I

    if-ltz v0, :cond_5

    return v0

    :cond_5
    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-nez v0, :cond_b

    const/4 v0, -0x1

    return v0

    :cond_b
    invoke-virtual {v0}, Lorg/codehaus/stax2/validation/XMLValidator;->getIdAttrIndex()I

    move-result v0

    return v0
.end method

.method public final getLocalName()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object v0, v0, Lcom/ctc/wstx/sr/Element;->mLocalName:Ljava/lang/String;

    return-object v0

    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Illegal access, empty stack."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getLocalNsPrefix(I)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget v0, v0, Lcom/ctc/wstx/sr/Element;->mNsOffset:I

    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/StringVector;->size()I

    move-result v1

    sub-int/2addr v1, v0

    shl-int/lit8 p1, p1, 0x1

    if-ltz p1, :cond_11

    if-lt p1, v1, :cond_18

    :cond_11
    shr-int/lit8 v2, p1, 0x1

    shr-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v2, v1}, Lcom/ctc/wstx/sr/InputElementStack;->throwIllegalIndex(II)V

    :cond_18
    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    add-int/2addr v0, p1

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/util/StringVector;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getLocalNsURI(I)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget v0, v0, Lcom/ctc/wstx/sr/Element;->mNsOffset:I

    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/StringVector;->size()I

    move-result v1

    sub-int/2addr v1, v0

    shl-int/lit8 p1, p1, 0x1

    if-ltz p1, :cond_11

    if-lt p1, v1, :cond_18

    :cond_11
    shr-int/lit8 v2, p1, 0x1

    shr-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v2, v1}, Lcom/ctc/wstx/sr/InputElementStack;->throwIllegalIndex(II)V

    :cond_18
    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/util/StringVector;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_31

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_14

    iget p1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    if-nez p1, :cond_f

    const-string p1, ""

    return-object p1

    :cond_f
    iget-object p1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object p1, p1, Lcom/ctc/wstx/sr/Element;->mDefaultNsURI:Ljava/lang/String;

    return-object p1

    :cond_14
    const-string v0, "xml"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const-string p1, "http://www.w3.org/XML/1998/namespace"

    return-object p1

    :cond_1f
    const-string v0, "xmlns"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    const-string p1, "http://www.w3.org/2000/xmlns/"

    return-object p1

    :cond_2a
    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/StringVector;->findLastNonInterned(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_31
    new-instance p1, Ljava/lang/IllegalArgumentException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NULL_ARG:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final getNotationAttributeIndex()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-nez v0, :cond_6

    const/4 v0, -0x1

    return v0

    :cond_6
    invoke-virtual {v0}, Lorg/codehaus/stax2/validation/XMLValidator;->getNotationAttrIndex()I

    move-result v0

    return v0
.end method

.method public final getNsURI()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object v0, v0, Lcom/ctc/wstx/sr/Element;->mNamespaceURI:Ljava/lang/String;

    return-object v0

    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Illegal access, empty stack."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getPrefix()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object v0, v0, Lcom/ctc/wstx/sr/Element;->mPrefix:Ljava/lang/String;

    return-object v0

    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Illegal access, empty stack."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    if-eqz p1, :cond_51

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_51

    const-string v0, "http://www.w3.org/XML/1998/namespace"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string p1, "xml"

    return-object p1

    :cond_13
    const-string v0, "http://www.w3.org/2000/xmlns/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string p1, "xmlns"

    return-object p1

    :cond_1e
    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/StringVector;->getInternalArray()[Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/StringVector;->size()I

    move-result v1

    add-int/lit8 v2, v1, -0x1

    :goto_2c
    if-lez v2, :cond_4f

    aget-object v3, v0, v2

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4c

    add-int/lit8 v3, v2, -0x1

    aget-object v3, v0, v3

    add-int/lit8 v4, v2, 0x1

    :goto_3c
    if-ge v4, v1, :cond_46

    aget-object v5, v0, v4

    if-ne v5, v3, :cond_43

    goto :goto_4c

    :cond_43
    add-int/lit8 v4, v4, 0x2

    goto :goto_3c

    :cond_46
    if-nez v3, :cond_4b

    const-string p1, ""

    return-object p1

    :cond_4b
    return-object v3

    :cond_4c
    :goto_4c
    add-int/lit8 v2, v2, -0x2

    goto :goto_2c

    :cond_4f
    const/4 p1, 0x0

    return-object p1

    :cond_51
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Illegal to pass null/empty prefix as argument."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final getPrefixes(Ljava/lang/String;)Ljava/util/Iterator;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_68

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_68

    const-string v0, "http://www.w3.org/XML/1998/namespace"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string p1, "xml"

    invoke-static {p1}, Lcom/ctc/wstx/util/DataUtil;->singletonIterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p1

    return-object p1

    :cond_17
    const-string v0, "http://www.w3.org/2000/xmlns/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    const-string p1, "xmlns"

    invoke-static {p1}, Lcom/ctc/wstx/util/DataUtil;->singletonIterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p1

    return-object p1

    :cond_26
    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/StringVector;->getInternalArray()[Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/StringVector;->size()I

    move-result v1

    add-int/lit8 v2, v1, -0x1

    const/4 v3, 0x0

    :goto_35
    if-lez v2, :cond_5c

    aget-object v4, v0, v2

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_59

    add-int/lit8 v4, v2, -0x1

    aget-object v4, v0, v4

    add-int/lit8 v5, v2, 0x1

    :goto_45
    if-ge v5, v1, :cond_4f

    aget-object v6, v0, v5

    if-ne v6, v4, :cond_4c

    goto :goto_59

    :cond_4c
    add-int/lit8 v5, v5, 0x2

    goto :goto_45

    :cond_4f
    if-nez v3, :cond_56

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :cond_56
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_59
    :goto_59
    add-int/lit8 v2, v2, -0x2

    goto :goto_35

    :cond_5c
    if-nez v3, :cond_63

    invoke-static {}, Lcom/ctc/wstx/util/DataUtil;->emptyIterator()Ljava/util/Iterator;

    move-result-object p1

    return-object p1

    :cond_63
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    return-object p1

    :cond_68
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Illegal to pass null/empty prefix as argument."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final getTopElementDesc()Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object v1, v0, Lcom/ctc/wstx/sr/Element;->mLocalName:Ljava/lang/String;

    iget-object v0, v0, Lcom/ctc/wstx/sr/Element;->mPrefix:Ljava/lang/String;

    if-nez v0, :cond_d

    return-object v1

    :cond_d
    const-string v2, ":"

    invoke-static {v0, v2, v1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Illegal access, empty stack."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getTotalNsCount()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/StringVector;->size()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getValidationLocation()Ljavax/xml/stream/Location;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mReporter:Lcom/ctc/wstx/sr/InputProblemReporter;

    invoke-interface {v0}, Lcom/ctc/wstx/sr/InputProblemReporter;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    return-object v0
.end method

.method public final getXmlVersion()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->isXml11()Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "1.1"

    return-object v0

    :cond_b
    const-string v0, "1.0"

    return-object v0
.end method

.method public final isEmpty()Z
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final isNamespaceAware()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNsAware:Z

    return v0
.end method

.method public isNotationDeclared(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public isPrefixLocallyDeclared(Ljava/lang/String;)Z
    .registers 5

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    const/4 p1, 0x0

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget v0, v0, Lcom/ctc/wstx/sr/Element;->mNsOffset:I

    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/StringVector;->size()I

    move-result v1

    :goto_13
    if-ge v0, v1, :cond_22

    iget-object v2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v2, v0}, Lcom/ctc/wstx/util/StringVector;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-ne v2, p1, :cond_1f

    const/4 p1, 0x1

    return p1

    :cond_1f
    add-int/lit8 v0, v0, 0x2

    goto :goto_13

    :cond_22
    const/4 p1, 0x0

    return p1
.end method

.method public isUnparsedEntityDeclared(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public final matches(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    iget v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object v0, v0, Lcom/ctc/wstx/sr/Element;->mPrefix:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_12

    goto :goto_1b

    :cond_12
    if-eq v0, p1, :cond_24

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_24

    return v1

    :cond_1b
    :goto_1b
    if-eqz v0, :cond_24

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_24

    return v1

    :cond_24
    iget-object p1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object p1, p1, Lcom/ctc/wstx/sr/Element;->mLocalName:Ljava/lang/String;

    if-eq p1, p2, :cond_32

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_31

    goto :goto_32

    :cond_31
    return v1

    :cond_32
    :goto_32
    const/4 p1, 0x1

    return p1

    :cond_34
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Illegal access, empty stack."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final pop()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    if-eqz v0, :cond_2d

    iget v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    iget-object v1, v0, Lcom/ctc/wstx/sr/Element;->mParent:Lcom/ctc/wstx/sr/Element;

    iput-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object v3, p0, Lcom/ctc/wstx/sr/InputElementStack;->mFreeElement:Lcom/ctc/wstx/sr/Element;

    invoke-virtual {v0, v3}, Lcom/ctc/wstx/sr/Element;->relink(Lcom/ctc/wstx/sr/Element;)V

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mFreeElement:Lcom/ctc/wstx/sr/Element;

    iget-object v3, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v3}, Lcom/ctc/wstx/util/StringVector;->size()I

    move-result v3

    iget v0, v0, Lcom/ctc/wstx/sr/Element;->mNsOffset:I

    sub-int/2addr v3, v0

    if-lez v3, :cond_28

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastNsContext:Lcom/ctc/wstx/util/BaseNsContext;

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0, v3}, Lcom/ctc/wstx/util/StringVector;->removeLast(I)V

    :cond_28
    if-eqz v1, :cond_2b

    return v2

    :cond_2b
    const/4 v0, 0x0

    return v0

    :cond_2d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Popping from empty stack"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final push(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v1}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxElementDepth()I

    move-result v1

    const-string v2, ") Exceeded"

    if-gt v0, v1, :cond_a3

    iget-wide v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mTotalElements:J

    const-wide/16 v3, 0x1

    add-long/2addr v0, v3

    iput-wide v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mTotalElements:J

    iget-object v3, p0, Lcom/ctc/wstx/sr/InputElementStack;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v3}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxElementCount()J

    move-result-wide v3

    cmp-long v5, v0, v3

    if-gtz v5, :cond_86

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    if-nez v0, :cond_28

    const-string v1, ""

    goto :goto_2a

    :cond_28
    iget-object v1, v0, Lcom/ctc/wstx/sr/Element;->mDefaultNsURI:Ljava/lang/String;

    :goto_2a
    if-eqz v0, :cond_4d

    iget v3, v0, Lcom/ctc/wstx/sr/Element;->mChildCount:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v0, Lcom/ctc/wstx/sr/Element;->mChildCount:I

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxChildrenPerElement()I

    move-result v0

    if-lez v0, :cond_4d

    iget-object v3, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget v3, v3, Lcom/ctc/wstx/sr/Element;->mChildCount:I

    if-gt v3, v0, :cond_41

    goto :goto_4d

    :cond_41
    new-instance p1, Ljavax/xml/stream/XMLStreamException;

    const-string p2, "Maximum Number of Child Elements limit ("

    invoke-static {v0, p2, v2}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4d
    :goto_4d
    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mFreeElement:Lcom/ctc/wstx/sr/Element;

    if-nez v0, :cond_61

    new-instance v0, Lcom/ctc/wstx/sr/Element;

    iget-object v2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object v3, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v3}, Lcom/ctc/wstx/util/StringVector;->size()I

    move-result v3

    invoke-direct {v0, v2, v3, p1, p2}, Lcom/ctc/wstx/sr/Element;-><init>(Lcom/ctc/wstx/sr/Element;ILjava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    goto :goto_72

    :cond_61
    iget-object v2, v0, Lcom/ctc/wstx/sr/Element;->mParent:Lcom/ctc/wstx/sr/Element;

    iput-object v2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mFreeElement:Lcom/ctc/wstx/sr/Element;

    iget-object v2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object v3, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v3}, Lcom/ctc/wstx/util/StringVector;->size()I

    move-result v3

    invoke-virtual {v0, v2, v3, p1, p2}, Lcom/ctc/wstx/sr/Element;->reset(Lcom/ctc/wstx/sr/Element;ILjava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    :goto_72
    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iput-object v1, v0, Lcom/ctc/wstx/sr/Element;->mDefaultNsURI:Ljava/lang/String;

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/AttributeCollector;->reset()V

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNsDefaultProvider:Lcom/ctc/wstx/sr/NsDefaultProvider;

    if-eqz v0, :cond_85

    invoke-interface {v0, p1, p2}, Lcom/ctc/wstx/sr/NsDefaultProvider;->mayHaveNsDefaults(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mMayHaveNsDefaults:Z

    :cond_85
    return-void

    :cond_86
    new-instance p1, Ljavax/xml/stream/XMLStreamException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Maximum Element Count limit ("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxElementCount()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a3
    new-instance p1, Ljavax/xml/stream/XMLStreamException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Maximum Element Depth limit ("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxElementDepth()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public reallyValidating()Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    instance-of v1, v0, Lcom/ctc/wstx/dtd/DTDValidatorBase;

    if-nez v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    check-cast v0, Lcom/ctc/wstx/dtd/DTDValidatorBase;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->reallyValidating()Z

    move-result v0

    return v0
.end method

.method public reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mReporter:Lcom/ctc/wstx/sr/InputProblemReporter;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/sr/InputProblemReporter;->reportValidationProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public resolveAndValidateElement()I
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    if-eqz v0, :cond_f1

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/AttributeCollector;->getNsCount()I

    move-result v1

    const-string v2, "xml"

    const/4 v3, 0x0

    const-string v4, "http://www.w3.org/XML/1998/namespace"

    const/4 v5, 0x0

    if-lez v1, :cond_8c

    iput-object v5, p0, Lcom/ctc/wstx/sr/InputElementStack;->mLastNsContext:Lcom/ctc/wstx/util/BaseNsContext;

    iget-object v6, p0, Lcom/ctc/wstx/sr/InputElementStack;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v6}, Lcom/ctc/wstx/api/ReaderConfig;->willInternNsURIs()Z

    move-result v6

    const/4 v7, 0x0

    :goto_1b
    if-ge v7, v1, :cond_8c

    invoke-virtual {v0, v7, v6}, Lcom/ctc/wstx/sr/AttributeCollector;->resolveNamespaceDecl(IZ)Lcom/ctc/wstx/sr/Attribute;

    move-result-object v8

    iget-object v9, v8, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    iget-object v8, v8, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    const-string v10, "xmlns"

    if-ne v8, v10, :cond_31

    iget-object v8, p0, Lcom/ctc/wstx/sr/InputElementStack;->mReporter:Lcom/ctc/wstx/sr/InputProblemReporter;

    sget-object v9, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XMLNS:Ljava/lang/String;

    invoke-interface {v8, v9}, Lcom/ctc/wstx/sr/InputProblemReporter;->throwParseError(Ljava/lang/String;)V

    goto :goto_89

    :cond_31
    if-ne v8, v2, :cond_41

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_89

    iget-object v8, p0, Lcom/ctc/wstx/sr/InputElementStack;->mReporter:Lcom/ctc/wstx/sr/InputProblemReporter;

    sget-object v10, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XML:Ljava/lang/String;

    invoke-interface {v8, v10, v9, v5}, Lcom/ctc/wstx/sr/InputProblemReporter;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_89

    :cond_41
    if-eqz v9, :cond_49

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_4b

    :cond_49
    const-string v9, ""

    :cond_4b
    if-nez v8, :cond_51

    iget-object v10, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iput-object v9, v10, Lcom/ctc/wstx/sr/Element;->mDefaultNsURI:Ljava/lang/String;

    :cond_51
    const-string v10, "http://www.w3.org/2000/xmlns/"

    if-eqz v6, :cond_69

    if-ne v9, v4, :cond_5f

    iget-object v10, p0, Lcom/ctc/wstx/sr/InputElementStack;->mReporter:Lcom/ctc/wstx/sr/InputProblemReporter;

    sget-object v11, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XML_URI:Ljava/lang/String;

    invoke-interface {v10, v11, v8, v5}, Lcom/ctc/wstx/sr/InputProblemReporter;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_84

    :cond_5f
    if-ne v9, v10, :cond_84

    iget-object v10, p0, Lcom/ctc/wstx/sr/InputElementStack;->mReporter:Lcom/ctc/wstx/sr/InputProblemReporter;

    sget-object v11, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XMLNS_URI:Ljava/lang/String;

    invoke-interface {v10, v11}, Lcom/ctc/wstx/sr/InputProblemReporter;->throwParseError(Ljava/lang/String;)V

    goto :goto_84

    :cond_69
    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_77

    iget-object v10, p0, Lcom/ctc/wstx/sr/InputElementStack;->mReporter:Lcom/ctc/wstx/sr/InputProblemReporter;

    sget-object v11, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XML_URI:Ljava/lang/String;

    invoke-interface {v10, v11, v8, v5}, Lcom/ctc/wstx/sr/InputProblemReporter;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_84

    :cond_77
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_84

    iget-object v10, p0, Lcom/ctc/wstx/sr/InputElementStack;->mReporter:Lcom/ctc/wstx/sr/InputProblemReporter;

    sget-object v11, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XMLNS_URI:Ljava/lang/String;

    invoke-interface {v10, v11}, Lcom/ctc/wstx/sr/InputProblemReporter;->throwParseError(Ljava/lang/String;)V

    :cond_84
    :goto_84
    iget-object v10, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v10, v8, v9}, Lcom/ctc/wstx/util/StringVector;->addStrings(Ljava/lang/String;Ljava/lang/String;)V

    :cond_89
    :goto_89
    add-int/lit8 v7, v7, 0x1

    goto :goto_1b

    :cond_8c
    iget-boolean v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mMayHaveNsDefaults:Z

    if-eqz v1, :cond_95

    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNsDefaultProvider:Lcom/ctc/wstx/sr/NsDefaultProvider;

    invoke-interface {v1, p0}, Lcom/ctc/wstx/sr/NsDefaultProvider;->checkNsDefaults(Lcom/ctc/wstx/sr/InputElementStack;)V

    :cond_95
    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object v6, v1, Lcom/ctc/wstx/sr/Element;->mPrefix:Ljava/lang/String;

    if-nez v6, :cond_9e

    iget-object v4, v1, Lcom/ctc/wstx/sr/Element;->mDefaultNsURI:Ljava/lang/String;

    goto :goto_b6

    :cond_9e
    if-ne v6, v2, :cond_a1

    goto :goto_b6

    :cond_a1
    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v1, v6}, Lcom/ctc/wstx/util/StringVector;->findLastFromMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_af

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b6

    :cond_af
    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mReporter:Lcom/ctc/wstx/sr/InputProblemReporter;

    sget-object v2, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_UNDECLARED:Ljava/lang/String;

    invoke-interface {v1, v2, v6, v5}, Lcom/ctc/wstx/sr/InputProblemReporter;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_b6
    :goto_b6
    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iput-object v4, v1, Lcom/ctc/wstx/sr/Element;->mNamespaceURI:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mReporter:Lcom/ctc/wstx/sr/InputProblemReporter;

    iget-object v2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNamespaces:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/sr/AttributeCollector;->resolveNamespaces(Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/util/StringVector;)I

    move-result v1

    iput v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mIdAttrIndex:I

    iget-object v2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-nez v2, :cond_cf

    if-ltz v1, :cond_cd

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/sr/AttributeCollector;->normalizeSpacesInValue(I)V

    :cond_cd
    const/4 v0, 0x4

    return v0

    :cond_cf
    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object v4, v1, Lcom/ctc/wstx/sr/Element;->mLocalName:Ljava/lang/String;

    iget-object v5, v1, Lcom/ctc/wstx/sr/Element;->mNamespaceURI:Ljava/lang/String;

    iget-object v1, v1, Lcom/ctc/wstx/sr/Element;->mPrefix:Ljava/lang/String;

    invoke-virtual {v2, v4, v5, v1}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/AttributeCollector;->getCount()I

    move-result v1

    if-lez v1, :cond_ea

    :goto_e0
    if-ge v3, v1, :cond_ea

    iget-object v2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-virtual {v0, v3, v2}, Lcom/ctc/wstx/sr/AttributeCollector;->validateAttribute(ILorg/codehaus/stax2/validation/XMLValidator;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_e0

    :cond_ea
    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-virtual {v0}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementAndAttributes()I

    move-result v0

    return v0

    :cond_f1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Calling validate() on empty stack."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setAutomaticDTDValidator(Lorg/codehaus/stax2/validation/XMLValidator;Lcom/ctc/wstx/sr/NsDefaultProvider;)V
    .registers 3

    iput-object p2, p0, Lcom/ctc/wstx/sr/InputElementStack;->mNsDefaultProvider:Lcom/ctc/wstx/sr/NsDefaultProvider;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->addValidator(Lorg/codehaus/stax2/validation/XMLValidator;)Lorg/codehaus/stax2/validation/XMLValidator;

    return-void
.end method

.method public stopValidatingAgainst(Lorg/codehaus/stax2/validation/XMLValidationSchema;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Lorg/codehaus/stax2/validation/XMLValidator;

    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-static {v1, p1, v0}, Lorg/codehaus/stax2/validation/ValidatorPair;->removeValidator(Lorg/codehaus/stax2/validation/XMLValidator;Lorg/codehaus/stax2/validation/XMLValidationSchema;[Lorg/codehaus/stax2/validation/XMLValidator;)Z

    move-result p1

    if-eqz p1, :cond_17

    const/4 p1, 0x0

    aget-object v1, v0, p1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-virtual {v1, p1}, Lorg/codehaus/stax2/validation/XMLValidator;->validationCompleted(Z)V

    return-object v1

    :cond_17
    const/4 p1, 0x0

    return-object p1
.end method

.method public stopValidatingAgainst(Lorg/codehaus/stax2/validation/XMLValidator;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Lorg/codehaus/stax2/validation/XMLValidator;

    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-static {v1, p1, v0}, Lorg/codehaus/stax2/validation/ValidatorPair;->removeValidator(Lorg/codehaus/stax2/validation/XMLValidator;Lorg/codehaus/stax2/validation/XMLValidator;[Lorg/codehaus/stax2/validation/XMLValidator;)Z

    move-result p1

    if-eqz p1, :cond_17

    const/4 p1, 0x0

    aget-object v1, v0, p1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    iput-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-virtual {v1, p1}, Lorg/codehaus/stax2/validation/XMLValidator;->validationCompleted(Z)V

    return-object v1

    :cond_17
    const/4 p1, 0x0

    return-object p1
.end method

.method public validateAgainst(Lorg/codehaus/stax2/validation/XMLValidationSchema;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-interface {p1, p0}, Lorg/codehaus/stax2/validation/XMLValidationSchema;->createValidator(Lorg/codehaus/stax2/validation/ValidationContext;)Lorg/codehaus/stax2/validation/XMLValidator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->addValidator(Lorg/codehaus/stax2/validation/XMLValidator;)Lorg/codehaus/stax2/validation/XMLValidator;

    move-result-object p1

    return-object p1
.end method

.method public validateEndElement()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-nez v0, :cond_6

    const/4 v0, 0x4

    return v0

    :cond_6
    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mCurrElement:Lcom/ctc/wstx/sr/Element;

    iget-object v2, v1, Lcom/ctc/wstx/sr/Element;->mLocalName:Ljava/lang/String;

    iget-object v3, v1, Lcom/ctc/wstx/sr/Element;->mNamespaceURI:Ljava/lang/String;

    iget-object v1, v1, Lcom/ctc/wstx/sr/Element;->mPrefix:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v1}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementEnd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mDepth:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1c

    iget-object v1, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-virtual {v1, v2}, Lorg/codehaus/stax2/validation/XMLValidator;->validationCompleted(Z)V

    :cond_1c
    return v0
.end method

.method public final validateText(Lcom/ctc/wstx/util/TextBuffer;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-virtual {p1, v0, p2}, Lcom/ctc/wstx/util/TextBuffer;->validateText(Lorg/codehaus/stax2/validation/XMLValidator;Z)V

    return-void
.end method

.method public final validateText(Ljava/lang/String;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/InputElementStack;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-virtual {v0, p1, p2}, Lorg/codehaus/stax2/validation/XMLValidator;->validateText(Ljava/lang/String;Z)V

    return-void
.end method
