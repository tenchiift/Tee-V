###### Class com.ctc.wstx.shaded.msv_core.verifier.psvi.TypeDetector (com.ctc.wstx.shaded.msv_core.verifier.psvi.TypeDetector)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;


# instance fields
.field private final characterType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

.field protected handler:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;

.field private text:Ljava/lang/StringBuffer;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;Lorg/xml/sax/ErrorHandler;)V
    .registers 4

    invoke-direct {p0, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;Lorg/xml/sax/ErrorHandler;)V

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->setContentHandler(Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;Lorg/xml/sax/ErrorHandler;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;Lorg/xml/sax/ErrorHandler;)V

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->text:Ljava/lang/StringBuffer;

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->characterType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    return-void
.end method

.method private reportCharacterChunks(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-eqz p2, :cond_34

    array-length v0, p2

    if-eqz v0, :cond_33

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2c

    new-instance v0, Ljava/util/StringTokenizer;

    invoke-direct {v0, p1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    :goto_e
    array-length p1, p2

    if-ge v1, p1, :cond_1f

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->handler:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;

    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    aget-object v3, p2, v1

    invoke-interface {p1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;->characterChunk(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_1f
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-nez p1, :cond_26

    goto :goto_33

    :cond_26
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1

    :cond_2c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->handler:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;

    aget-object p2, p2, v1

    invoke-interface {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;->characterChunk(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    :cond_33
    :goto_33
    return-void

    :cond_34
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector$AmbiguousDocumentException;

    invoke-direct {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector$AmbiguousDocumentException;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;)V

    throw p1
.end method


# virtual methods
.method public characters([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    return-void
.end method

.method public endDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->endDocument()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->handler:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;->endDocument()V

    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    invoke-super {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;

    if-eqz v1, :cond_e

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;->owner:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    goto :goto_1f

    :cond_e
    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;

    if-eqz v1, :cond_2b

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;->getSatisfiedOwners()[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_25

    const/4 v1, 0x0

    aget-object v0, v0, v1

    :goto_1f
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->handler:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;

    invoke-interface {v1, p1, p2, p3, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    return-void

    :cond_25
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector$AmbiguousDocumentException;

    invoke-direct {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector$AmbiguousDocumentException;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;)V

    throw p1

    :cond_2b
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public feedAttribute(Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->handler:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;

    invoke-interface {v0, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;->startAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-super/range {p0 .. p5}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->feedAttribute(Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object p1

    move-object v0, p5

    move-object p5, p4

    move-object p4, p3

    move-object p3, p2

    move-object p2, p0

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->reportCharacterChunks(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->handler:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;

    iget-object v1, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->attToken:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->matchedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    invoke-interface {v0, p3, p4, p5, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;->endAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V

    return-object p1
.end method

.method public ignorableWhitespace([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    return-void
.end method

.method public onNextAcceptorReady(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->handler:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    invoke-interface {p2, v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setContentHandler(Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->handler:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;

    return-void
.end method

.method public startDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->startDocument()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->handler:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;

    invoke-interface {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;->startDocument(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->handler:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypedContentHandler;->endAttributePart()V

    return-void
.end method

.method public verifyText()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-eqz v0, :cond_49

    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->text:Ljava/lang/StringBuffer;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/StringBuffer;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->characterType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    const/4 v3, 0x0

    invoke-interface {v1, v0, p0, v3, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->onText2(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z

    move-result v1

    if-nez v1, :cond_3b

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;-><init>()V

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    invoke-interface {v2, v0, p0, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->onText2(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->errorHandler:Lorg/xml/sax/ErrorHandler;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->locator:Lorg/xml/sax/Locator;

    const-string v5, "Verifier.Error.UnexpectedText"

    invoke-static {v5, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadText;

    invoke-direct {v5, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadText;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v4, v3, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;-><init>(Lorg/xml/sax/Locator;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)V

    invoke-interface {v1, v2}, Lorg/xml/sax/ErrorHandler;->error(Lorg/xml/sax/SAXParseException;)V

    :cond_3b
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->characterType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->reportCharacterChunks(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;->text:Ljava/lang/StringBuffer;

    :cond_49
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.psvi.TypeDetector.AmbiguousDocumentException (com.ctc.wstx.shaded.msv_core.verifier.psvi.TypeDetector$AmbiguousDocumentException)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector$AmbiguousDocumentException;
.super Lorg/xml/sax/SAXException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AmbiguousDocumentException"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector$AmbiguousDocumentException;->this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;

    const-string p1, ""

    invoke-direct {p0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getLocation()Lorg/xml/sax/Locator;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector$AmbiguousDocumentException;->this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/psvi/TypeDetector;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v0

    return-object v0
.end method
