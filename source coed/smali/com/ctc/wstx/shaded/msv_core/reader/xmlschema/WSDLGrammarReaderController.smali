###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.WSDLGrammarReaderController (com.ctc.wstx.shaded.msv_core.reader.xmlschema.WSDLGrammarReaderController)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLGrammarReaderController;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;
.implements Lorg/w3c/dom/ls/LSResourceResolver;


# instance fields
.field private baseURI:Ljava/lang/String;

.field private nextController:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;

.field private schemas:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;Ljava/lang/String;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLGrammarReaderController;->nextController:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLGrammarReaderController;->baseURI:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLGrammarReaderController;->schemas:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLGrammarReaderController;->nextController:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;->error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V

    :cond_7
    return-void
.end method

.method public getLSResourceResolver()Lorg/w3c/dom/ls/LSResourceResolver;
    .registers 1

    return-object p0
.end method

.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public resolveResource(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/ls/LSInput;
    .registers 6

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLGrammarReaderController;->schemas:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;

    if-eqz p1, :cond_1a

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/DOMLSInputImpl;

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLGrammarReaderController;->baseURI:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;->getSystemId()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;->getSchemaElement()Lorg/w3c/dom/Element;

    move-result-object p1

    invoke-direct {p2, p3, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/DOMLSInputImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/w3c/dom/Element;)V

    return-object p2

    :cond_1a
    const/4 p1, 0x0

    return-object p1
.end method

.method public warning([Lorg/xml/sax/Locator;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLGrammarReaderController;->nextController:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;->warning([Lorg/xml/sax/Locator;Ljava/lang/String;)V

    :cond_7
    return-void
.end method
