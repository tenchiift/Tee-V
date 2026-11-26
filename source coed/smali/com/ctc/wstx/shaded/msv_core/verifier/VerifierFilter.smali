###### Class com.ctc.wstx.shaded.msv_core.verifier.VerifierFilter (com.ctc.wstx.shaded.msv_core.verifier.VerifierFilter)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;
.super Lorg/xml/sax/helpers/XMLFilterImpl;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;


# instance fields
.field private final verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;Lorg/xml/sax/ErrorHandler;)V
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;Lorg/xml/sax/ErrorHandler;)V

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;)V
    .registers 2

    invoke-direct {p0}, Lorg/xml/sax/helpers/XMLFilterImpl;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0, p1, p2, p3}, Lorg/xml/sax/ContentHandler;->characters([CII)V

    invoke-super {p0, p1, p2, p3}, Lorg/xml/sax/helpers/XMLFilterImpl;->characters([CII)V

    return-void
.end method

.method public endDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0}, Lorg/xml/sax/ContentHandler;->endDocument()V

    invoke-super {p0}, Lorg/xml/sax/helpers/XMLFilterImpl;->endDocument()V

    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0, p1, p2, p3}, Lorg/xml/sax/ContentHandler;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1, p2, p3}, Lorg/xml/sax/helpers/XMLFilterImpl;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public endPrefixMapping(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0, p1}, Lorg/xml/sax/ContentHandler;->endPrefixMapping(Ljava/lang/String;)V

    invoke-super {p0, p1}, Lorg/xml/sax/helpers/XMLFilterImpl;->endPrefixMapping(Ljava/lang/String;)V

    return-void
.end method

.method public getCurrentElementType()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;->getCurrentElementType()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final getErrorHandler()Lorg/xml/sax/ErrorHandler;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;->getErrorHandler()Lorg/xml/sax/ErrorHandler;

    move-result-object v0

    return-object v0
.end method

.method public getLastCharacterType()[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;->getLastCharacterType()[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object v0

    return-object v0
.end method

.method public final getLocator()Lorg/xml/sax/Locator;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v0

    return-object v0
.end method

.method public getVerifier()Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    return-object v0
.end method

.method public ignorableWhitespace([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0, p1, p2, p3}, Lorg/xml/sax/ContentHandler;->ignorableWhitespace([CII)V

    invoke-super {p0, p1, p2, p3}, Lorg/xml/sax/helpers/XMLFilterImpl;->ignorableWhitespace([CII)V

    return-void
.end method

.method public isValid()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;->isValid()Z

    move-result v0

    return v0
.end method

.method public processingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0, p1, p2}, Lorg/xml/sax/ContentHandler;->processingInstruction(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1, p2}, Lorg/xml/sax/helpers/XMLFilterImpl;->processingInstruction(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setDocumentLocator(Lorg/xml/sax/Locator;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0, p1}, Lorg/xml/sax/ContentHandler;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    invoke-super {p0, p1}, Lorg/xml/sax/helpers/XMLFilterImpl;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public final setErrorHandler(Lorg/xml/sax/ErrorHandler;)V
    .registers 3

    invoke-super {p0, p1}, Lorg/xml/sax/helpers/XMLFilterImpl;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    return-void
.end method

.method public final setPanicMode(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;->setPanicMode(Z)V

    return-void
.end method

.method public skippedEntity(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0, p1}, Lorg/xml/sax/ContentHandler;->skippedEntity(Ljava/lang/String;)V

    invoke-super {p0, p1}, Lorg/xml/sax/helpers/XMLFilterImpl;->skippedEntity(Ljava/lang/String;)V

    return-void
.end method

.method public startDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0}, Lorg/xml/sax/ContentHandler;->startDocument()V

    invoke-super {p0}, Lorg/xml/sax/helpers/XMLFilterImpl;->startDocument()V

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/xml/sax/ContentHandler;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    invoke-super {p0, p1, p2, p3, p4}, Lorg/xml/sax/helpers/XMLFilterImpl;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    return-void
.end method

.method public startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/VerifierFilter;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0, p1, p2}, Lorg/xml/sax/ContentHandler;->startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1, p2}, Lorg/xml/sax/helpers/XMLFilterImpl;->startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
