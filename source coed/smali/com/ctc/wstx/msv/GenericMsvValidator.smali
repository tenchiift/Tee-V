###### Class com.ctc.wstx.msv.GenericMsvValidator (com.ctc.wstx.msv.GenericMsvValidator)
.class public final Lcom/ctc/wstx/msv/GenericMsvValidator;
.super Lorg/codehaus/stax2/validation/XMLValidator;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;
.implements Ljavax/xml/stream/XMLStreamConstants;


# instance fields
.field final mAcceptors:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final mAttributeProxy:Lcom/ctc/wstx/msv/AttributeProxy;

.field final mContext:Lorg/codehaus/stax2/validation/ValidationContext;

.field mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

.field mCurrAttrLocalName:Ljava/lang/String;

.field mCurrAttrPrefix:Ljava/lang/String;

.field final mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

.field mIdDefs:Lcom/ctc/wstx/util/ElementIdMap;

.field final mParentSchema:Lorg/codehaus/stax2/validation/XMLValidationSchema;

.field mProblem:Lorg/codehaus/stax2/validation/XMLValidationProblem;

.field final mStartTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

.field protected mStartTagPrefix:Ljava/lang/String;

.field final mTextAccumulator:Lcom/ctc/wstx/util/TextAccumulator;

.field final mVGM:Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;


# direct methods
.method public constructor <init>(Lorg/codehaus/stax2/validation/XMLValidationSchema;Lorg/codehaus/stax2/validation/ValidationContext;Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;)V
    .registers 11

    invoke-direct {p0}, Lorg/codehaus/stax2/validation/XMLValidator;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mAcceptors:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    new-instance v0, Lcom/ctc/wstx/util/TextAccumulator;

    invoke-direct {v0}, Lcom/ctc/wstx/util/TextAccumulator;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mTextAccumulator:Lcom/ctc/wstx/util/TextAccumulator;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, ""

    const-string v3, ""

    const-string v4, ""

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;)V

    iput-object v1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mStartTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v0, ""

    iput-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mStartTagPrefix:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mParentSchema:Lorg/codehaus/stax2/validation/XMLValidationSchema;

    iput-object p2, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    iput-object p3, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mVGM:Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;

    invoke-interface {p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;->createAcceptor()Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    new-instance p1, Lcom/ctc/wstx/msv/AttributeProxy;

    invoke-direct {p1, p2}, Lcom/ctc/wstx/msv/AttributeProxy;-><init>(Lorg/codehaus/stax2/validation/ValidationContext;)V

    iput-object p1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mAttributeProxy:Lcom/ctc/wstx/msv/AttributeProxy;

    return-void
.end method

.method private _name(Ljavax/xml/namespace/QName;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    if-nez p1, :cond_5

    const-string p1, "UNKNOWN"

    return-object p1

    :cond_5
    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1b

    const-string v1, ":"

    invoke-static {p1, v1, v0}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1b
    invoke-static {p2, v0, p3}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private _qname(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;
    .registers 5

    const-string v0, ""

    if-nez p3, :cond_5

    move-object p3, v0

    :cond_5
    if-nez p1, :cond_8

    move-object p1, v0

    :cond_8
    if-nez p2, :cond_b

    move-object p2, v0

    :cond_b
    new-instance v0, Ljavax/xml/namespace/QName;

    invoke-direct {v0, p1, p2, p3}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private _startTagAsQName()Ljavax/xml/namespace/QName;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mStartTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mStartTagPrefix:Ljava/lang/String;

    invoke-direct {p0, v1, v0, v2}, Lcom/ctc/wstx/msv/GenericMsvValidator;->_qname(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object v0

    return-object v0
.end method

.method private reportError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;ILjavax/xml/namespace/QName;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_60

    :cond_d
    const/4 p1, 0x1

    const-string v0, "<"

    const-string v1, ">"

    const-string v2, ")"

    if-eq p2, p1, :cond_51

    const/4 p1, 0x2

    if-eq p2, p1, :cond_3f

    const/16 p1, 0xa

    if-eq p2, p1, :cond_2d

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unknown reason (at CDATA section, inside element "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p3, v0, v1}, Lcom/ctc/wstx/msv/GenericMsvValidator;->_name(Ljavax/xml/namespace/QName;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_60

    :cond_2d
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unknown reason (at attribute "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, "\'"

    invoke-direct {p0, p3, p2, p2}, Lcom/ctc/wstx/msv/GenericMsvValidator;->_name(Ljavax/xml/namespace/QName;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_60

    :cond_3f
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unknown reason (at end element "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, "</"

    invoke-direct {p0, p3, p2, v1}, Lcom/ctc/wstx/msv/GenericMsvValidator;->_name(Ljavax/xml/namespace/QName;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_60

    :cond_51
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unknown reason (at start element "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p3, v0, v1}, Lcom/ctc/wstx/msv/GenericMsvValidator;->_name(Ljavax/xml/namespace/QName;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_60
    :goto_60
    invoke-direct {p0, v0}, Lcom/ctc/wstx/msv/GenericMsvValidator;->reportError(Ljava/lang/String;)V

    return-void
.end method

.method private reportError(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0}, Lorg/codehaus/stax2/validation/ValidationContext;->getValidationLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/msv/GenericMsvValidator;->reportError(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    return-void
.end method

.method private reportError(Ljava/lang/String;Ljavax/xml/stream/Location;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    const/4 v1, 0x2

    invoke-direct {v0, p2, p1, v1}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;I)V

    invoke-virtual {v0, p0}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->setReporter(Lorg/codehaus/stax2/validation/XMLValidator;)V

    iget-object p1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {p1, v0}, Lorg/codehaus/stax2/validation/ValidationContext;->reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method


# virtual methods
.method public doValidateText(Lcom/ctc/wstx/util/TextAccumulator;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    if-eqz v0, :cond_24

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextAccumulator;->getAndClear()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iget-object v1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    const/4 v2, 0x0

    invoke-interface {v0, p1, p0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->onText2(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z

    move-result p1

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    if-eqz p1, :cond_24

    :cond_19
    iget-object p1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    const/16 v0, 0xc

    invoke-direct {p0}, Lcom/ctc/wstx/msv/GenericMsvValidator;->_startTagAsQName()Ljavax/xml/namespace/QName;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lcom/ctc/wstx/msv/GenericMsvValidator;->reportError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;ILjavax/xml/namespace/QName;)V

    :cond_24
    return-void
.end method

.method public getAttrPName()Lcom/ctc/wstx/util/PrefixedName;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/util/PrefixedName;

    iget-object v1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAttrPrefix:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAttrLocalName:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/util/PrefixedName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public getAttributeType(I)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public getBaseUri()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0}, Lorg/codehaus/stax2/validation/ValidationContext;->getBaseUri()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getElementPName()Lcom/ctc/wstx/util/PrefixedName;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0}, Lorg/codehaus/stax2/validation/ValidationContext;->getCurrentElementName()Ljavax/xml/namespace/QName;

    move-result-object v0

    invoke-static {v0}, Lcom/ctc/wstx/util/PrefixedName;->valueOf(Ljavax/xml/namespace/QName;)Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v0

    return-object v0
.end method

.method public getIdAttrIndex()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public getNotationAttrIndex()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public getSchema()Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mParentSchema:Lorg/codehaus/stax2/validation/XMLValidationSchema;

    return-object v0
.end method

.method public isNotation(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, p1}, Lorg/codehaus/stax2/validation/ValidationContext;->isNotationDeclared(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isUnparsedEntity(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, p1}, Lorg/codehaus/stax2/validation/ValidationContext;->isUnparsedEntityDeclared(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onID(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mIdDefs:Lcom/ctc/wstx/util/ElementIdMap;

    if-nez v0, :cond_b

    new-instance v0, Lcom/ctc/wstx/util/ElementIdMap;

    invoke-direct {v0}, Lcom/ctc/wstx/util/ElementIdMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mIdDefs:Lcom/ctc/wstx/util/ElementIdMap;

    :cond_b
    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->getIdType()I

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v1}, Lorg/codehaus/stax2/validation/ValidationContext;->getValidationLocation()Ljavax/xml/stream/Location;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ctc/wstx/msv/GenericMsvValidator;->getElementPName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v2

    invoke-virtual {p0}, Lcom/ctc/wstx/msv/GenericMsvValidator;->getAttrPName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v3

    const/4 v4, 0x1

    if-ne v0, v4, :cond_50

    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mIdDefs:Lcom/ctc/wstx/util/ElementIdMap;

    invoke-virtual {p2, p1, v1, v2, v3}, Lcom/ctc/wstx/util/ElementIdMap;->addDefined(Ljava/lang/String;Ljavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/util/ElementId;

    move-result-object p2

    invoke-virtual {p2}, Lcom/ctc/wstx/util/ElementId;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    if-eq v0, v1, :cond_79

    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    const-string v2, "Duplicate id \'"

    const-string v3, "\', first declared at "

    invoke-static {v2, p1, v3}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Lcom/ctc/wstx/util/ElementId;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mProblem:Lorg/codehaus/stax2/validation/XMLValidationProblem;

    invoke-virtual {v0, p0}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->setReporter(Lorg/codehaus/stax2/validation/XMLValidator;)V

    return-void

    :cond_50
    const/4 v4, 0x2

    if-ne v0, v4, :cond_5f

    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mIdDefs:Lcom/ctc/wstx/util/ElementIdMap;

    invoke-virtual {p2, p1, v1, v2, v3}, Lcom/ctc/wstx/util/ElementIdMap;->addReferenced(Ljava/lang/String;Ljavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/util/ElementId;

    return-void

    :cond_5f
    const/4 v4, 0x3

    if-ne v0, v4, :cond_7a

    new-instance p1, Ljava/util/StringTokenizer;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    :goto_69
    invoke-virtual {p1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p2

    if-eqz p2, :cond_79

    iget-object p2, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mIdDefs:Lcom/ctc/wstx/util/ElementIdMap;

    invoke-virtual {p1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, v1, v2, v3}, Lcom/ctc/wstx/util/ElementIdMap;->addReferenced(Ljava/lang/String;Ljavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/util/ElementId;

    goto :goto_69

    :cond_79
    return-void

    :cond_7a
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Internal error: unexpected ID datatype: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public resolveNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, p1}, Lorg/codehaus/stax2/validation/ValidationContext;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAttrLocalName:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAttrPrefix:Ljava/lang/String;

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    const/4 v8, 0x0

    if-eqz v0, :cond_38

    if-nez p2, :cond_d

    const-string p2, ""

    :cond_d
    move-object v1, p2

    iget-object v6, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    const/4 v7, 0x0

    move-object v3, p1

    move-object v5, p0

    move-object v2, p1

    move-object v4, p4

    invoke-interface/range {v0 .. v7}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->onAttribute2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z

    move-result p1

    if-eqz p1, :cond_21

    iget-object p1, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    if-eqz p1, :cond_2c

    :cond_21
    iget-object p1, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    const/16 p2, 0xa

    invoke-direct {p0, v1, v2, p3}, Lcom/ctc/wstx/msv/GenericMsvValidator;->_qname(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/msv/GenericMsvValidator;->reportError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;ILjavax/xml/namespace/QName;)V

    :cond_2c
    iget-object p1, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mProblem:Lorg/codehaus/stax2/validation/XMLValidationProblem;

    if-eqz p1, :cond_39

    iput-object v8, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mProblem:Lorg/codehaus/stax2/validation/XMLValidationProblem;

    iget-object p2, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {p2, p1}, Lorg/codehaus/stax2/validation/ValidationContext;->reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    goto :goto_39

    :cond_38
    move-object v5, p0

    :cond_39
    :goto_39
    return-object v8
.end method

.method public validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[CII)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    sub-int/2addr p6, p5

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p4, p5, p6}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/ctc/wstx/msv/GenericMsvValidator;->validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public validateElementAndAttributes()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, ""

    iput-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAttrPrefix:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAttrLocalName:Ljava/lang/String;

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    const/4 v1, 0x4

    if-eqz v0, :cond_42

    iget-object v2, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mStartTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v3, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-interface {v0, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->onEndAttributes(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    if-eqz v0, :cond_25

    :cond_1c
    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-direct {p0}, Lcom/ctc/wstx/msv/GenericMsvValidator;->_startTagAsQName()Ljavax/xml/namespace/QName;

    move-result-object v3

    invoke-direct {p0, v0, v2, v3}, Lcom/ctc/wstx/msv/GenericMsvValidator;->reportError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;ILjavax/xml/namespace/QName;)V

    :cond_25
    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->getStringCareLevel()I

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_41

    if-eq v0, v3, :cond_40

    if-ne v0, v2, :cond_34

    const/4 v0, 0x3

    return v0

    :cond_34
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Internal error: unexpected string care level value return by MSV: "

    invoke-static {v0, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_40
    return v1

    :cond_41
    return v3

    :cond_42
    return v1
.end method

.method public validateElementEnd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mTextAccumulator:Lcom/ctc/wstx/util/TextAccumulator;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/msv/GenericMsvValidator;->doValidateText(Lcom/ctc/wstx/util/TextAccumulator;)V

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mAcceptors:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    const/4 v2, 0x1

    if-gez v1, :cond_11

    return v2

    :cond_11
    iget-object v3, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mAcceptors:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    const/4 v4, 0x2

    if-eqz v3, :cond_33

    iget-object v5, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-interface {v3, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->isAcceptState(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result v5

    if-eqz v5, :cond_2a

    iget-object v5, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    if-eqz v5, :cond_33

    :cond_2a
    iget-object v5, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-direct {p0, p2, p1, p3}, Lcom/ctc/wstx/msv/GenericMsvValidator;->_qname(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object v6

    invoke-direct {p0, v5, v4, v6}, Lcom/ctc/wstx/msv/GenericMsvValidator;->reportError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;ILjavax/xml/namespace/QName;)V

    :cond_33
    if-nez v1, :cond_39

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    goto :goto_44

    :cond_39
    iget-object v1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mAcceptors:Ljava/util/ArrayList;

    sub-int/2addr v0, v4

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iput-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    :goto_44
    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    const/4 v1, 0x4

    if-eqz v0, :cond_7e

    if-eqz v3, :cond_7e

    iget-object v5, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-interface {v0, v3, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->stepForward(Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result v0

    if-eqz v0, :cond_59

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    if-eqz v0, :cond_62

    :cond_59
    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-direct {p0, p2, p1, p3}, Lcom/ctc/wstx/msv/GenericMsvValidator;->_qname(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object p1

    invoke-direct {p0, v0, v4, p1}, Lcom/ctc/wstx/msv/GenericMsvValidator;->reportError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;ILjavax/xml/namespace/QName;)V

    :cond_62
    iget-object p1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->getStringCareLevel()I

    move-result p1

    if-eqz p1, :cond_7d

    if-eq p1, v2, :cond_7c

    if-ne p1, v4, :cond_70

    const/4 p1, 0x3

    return p1

    :cond_70
    new-instance p2, Ljava/lang/IllegalArgumentException;

    const-string p3, "Internal error: unexpected string care level value return by MSV: "

    invoke-static {p1, p3}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_7c
    return v1

    :cond_7d
    return v2

    :cond_7e
    return v1
.end method

.method public validateElementStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mTextAccumulator:Lcom/ctc/wstx/util/TextAccumulator;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextAccumulator;->hasText()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mTextAccumulator:Lcom/ctc/wstx/util/TextAccumulator;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/msv/GenericMsvValidator;->doValidateText(Lcom/ctc/wstx/util/TextAccumulator;)V

    :cond_12
    if-nez p2, :cond_16

    const-string p2, ""

    :cond_16
    move-object v1, p2

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mStartTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v4, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mAttributeProxy:Lcom/ctc/wstx/msv/AttributeProxy;

    move-object v3, p1

    move-object v5, p0

    move-object v2, p1

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->reinit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;)V

    iput-object p3, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mStartTagPrefix:Ljava/lang/String;

    iget-object p1, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iget-object p2, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mStartTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v0, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-interface {p1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->createChildAcceptor(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    iput-object p1, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iget-object p1, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mErrorRef:Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    iget-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    if-eqz p2, :cond_3d

    const/4 p2, 0x1

    invoke-direct {p0, v1, v2, p3}, Lcom/ctc/wstx/msv/GenericMsvValidator;->_qname(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/msv/GenericMsvValidator;->reportError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;ILjavax/xml/namespace/QName;)V

    :cond_3d
    iget-object p1, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mProblem:Lorg/codehaus/stax2/validation/XMLValidationProblem;

    if-eqz p1, :cond_49

    const/4 p2, 0x0

    iput-object p2, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mProblem:Lorg/codehaus/stax2/validation/XMLValidationProblem;

    iget-object p2, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {p2, p1}, Lorg/codehaus/stax2/validation/ValidationContext;->reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    :cond_49
    iget-object p1, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mAcceptors:Ljava/util/ArrayList;

    iget-object p2, v5, Lcom/ctc/wstx/msv/GenericMsvValidator;->mCurrAcceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public validateText(Ljava/lang/String;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mTextAccumulator:Lcom/ctc/wstx/util/TextAccumulator;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/TextAccumulator;->addText(Ljava/lang/String;)V

    if-eqz p2, :cond_c

    iget-object p1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mTextAccumulator:Lcom/ctc/wstx/util/TextAccumulator;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/msv/GenericMsvValidator;->doValidateText(Lcom/ctc/wstx/util/TextAccumulator;)V

    :cond_c
    return-void
.end method

.method public validateText([CIIZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mTextAccumulator:Lcom/ctc/wstx/util/TextAccumulator;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ctc/wstx/util/TextAccumulator;->addText([CII)V

    if-eqz p4, :cond_c

    iget-object p1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mTextAccumulator:Lcom/ctc/wstx/util/TextAccumulator;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/msv/GenericMsvValidator;->doValidateText(Lcom/ctc/wstx/util/TextAccumulator;)V

    :cond_c
    return-void
.end method

.method public validationCompleted(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_42

    iget-object p1, p0, Lcom/ctc/wstx/msv/GenericMsvValidator;->mIdDefs:Lcom/ctc/wstx/util/ElementIdMap;

    if-eqz p1, :cond_42

    invoke-virtual {p1}, Lcom/ctc/wstx/util/ElementIdMap;->getFirstUndefined()Lcom/ctc/wstx/util/ElementId;

    move-result-object p1

    if-eqz p1, :cond_42

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Undefined ID \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ctc/wstx/util/ElementId;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\': referenced from element <"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/ElementId;->getElemName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ">, attribute \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/ElementId;->getAttrName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/ctc/wstx/util/ElementId;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/msv/GenericMsvValidator;->reportError(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    :cond_42
    return-void
.end method
