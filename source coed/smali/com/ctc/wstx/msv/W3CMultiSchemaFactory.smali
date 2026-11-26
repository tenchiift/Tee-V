###### Class com.ctc.wstx.msv.W3CMultiSchemaFactory (com.ctc.wstx.msv.W3CMultiSchemaFactory)
.class public Lcom/ctc/wstx/msv/W3CMultiSchemaFactory;
.super Ljava/lang/Object;


# instance fields
.field private final parserFactory:Ljavax/xml/parsers/SAXParserFactory;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory;->parserFactory:Ljavax/xml/parsers/SAXParserFactory;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    return-void
.end method


# virtual methods
.method public createSchema(Ljava/lang/String;Ljava/util/Map;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljavax/xml/transform/Source;",
            ">;)",
            "Lorg/codehaus/stax2/validation/XMLValidationSchema;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_57

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Ljavax/xml/transform/dom/DOMSource;

    if-eqz v4, :cond_d

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljavax/xml/transform/dom/DOMSource;

    invoke-virtual {v4}, Ljavax/xml/transform/dom/DOMSource;->getNode()Lorg/w3c/dom/Node;

    move-result-object v4

    instance-of v5, v4, Lorg/w3c/dom/Element;

    if-eqz v5, :cond_34

    move-object v3, v4

    check-cast v3, Lorg/w3c/dom/Element;

    goto :goto_3e

    :cond_34
    instance-of v5, v4, Lorg/w3c/dom/Document;

    if-eqz v5, :cond_3e

    check-cast v4, Lorg/w3c/dom/Document;

    invoke-interface {v4}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v3

    :cond_3e
    :goto_3e
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljavax/xml/transform/Source;

    invoke-interface {v2}, Ljavax/xml/transform/Source;->getSystemId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;-><init>(Ljava/lang/String;Lorg/w3c/dom/Element;)V

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    :cond_57
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLGrammarReaderController;

    invoke-direct {v1, v3, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLGrammarReaderController;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;Ljava/lang/String;Ljava/util/Map;)V

    new-instance p1, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;

    iget-object v0, p0, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory;->parserFactory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-direct {p1, v1, v0}, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;)V

    invoke-interface {p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_70
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_80

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljavax/xml/transform/Source;

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->parse(Ljavax/xml/transform/Source;)V

    goto :goto_70

    :cond_80
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    move-result-object p1

    if-eqz p1, :cond_8c

    new-instance p2, Lcom/ctc/wstx/msv/W3CSchema;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/msv/W3CSchema;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;)V

    return-object p2

    :cond_8c
    new-instance p1, Ljavax/xml/stream/XMLStreamException;

    const-string p2, "Failed to load schemas"

    invoke-direct {p1, p2}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.ctc.wstx.msv.W3CMultiSchemaFactory.RecursiveAllowedXMLSchemaReader (com.ctc.wstx.msv.W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader)
.class Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;
.super Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RecursiveAllowedXMLSchemaReader"
.end annotation


# instance fields
.field sysIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)V
    .registers 5

    new-instance v0, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1;

    invoke-direct {v0}, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1;-><init>()V

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;-><init>()V

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    new-instance p1, Ljava/util/TreeSet;

    invoke-direct {p1}, Ljava/util/TreeSet;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;->sysIds:Ljava/util/Set;

    return-void
.end method

.method public static synthetic access$002(Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    return-object p1
.end method

.method public static synthetic access$100(Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    return-object p0
.end method

.method public static synthetic access$202(Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    return-object p1
.end method

.method public static synthetic access$300(Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    return-object p0
.end method

.method public static synthetic access$400(Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    return-object p0
.end method


# virtual methods
.method public setLocator(Lorg/xml/sax/Locator;)V
    .registers 4

    if-nez p1, :cond_1f

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v0

    invoke-interface {v0}, Lorg/xml/sax/Locator;->getSystemId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;->sysIds:Ljava/util/Set;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v1

    invoke-interface {v1}, Lorg/xml/sax/Locator;->getSystemId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1f
    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setLocator(Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public switchSource(Ljavax/xml/transform/Source;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    .registers 5

    invoke-interface {p1}, Ljavax/xml/transform/Source;->getSystemId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;->sysIds:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    :cond_f
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->switchSource(Ljavax/xml/transform/Source;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    return-void
.end method

###### Class com.ctc.wstx.msv.W3CMultiSchemaFactory.RecursiveAllowedXMLSchemaReader.AnonymousClass1 (com.ctc.wstx.msv.W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1)
.class Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1;
.super Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public schemaHead(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1$1;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1$1;-><init>(Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1;Ljava/lang/String;)V

    return-object v0
.end method

###### Class com.ctc.wstx.msv.W3CMultiSchemaFactory.RecursiveAllowedXMLSchemaReader.AnonymousClass1.C00801 (com.ctc.wstx.msv.W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1$1)
.class Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1$1;
.super Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field private old:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

.field final synthetic this$1:Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1$1;->this$1:Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1;

    invoke-direct {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaState;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public endSelf()V
    .registers 3

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaState;->endSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1$1;->old:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-static {v0, v1}, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;->access$002(Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    return-void
.end method

.method public onTargetNamespaceResolved(Ljava/lang/String;Z)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;

    invoke-static {v0}, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;->access$100(Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader$1$1;->old:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getOrCreateSchema(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;->access$202(Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    if-eqz p2, :cond_14

    goto :goto_25

    :cond_14
    invoke-static {v0}, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;->access$300(Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->isSchemaDefined(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Z

    move-result p1

    if-nez p1, :cond_25

    invoke-static {v0}, Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;->access$400(Lcom/ctc/wstx/msv/W3CMultiSchemaFactory$RecursiveAllowedXMLSchemaReader;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->markSchemaAsDefined(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V

    :cond_25
    :goto_25
    return-void
.end method
