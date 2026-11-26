###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.MultiSchemaReader (com.ctc.wstx.shaded.msv_core.reader.xmlschema.MultiSchemaReader)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;
.super Ljava/lang/Object;


# instance fields
.field private finalized:Z

.field private final reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->finalized:Z

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    new-instance v0, Lorg/xml/sax/helpers/LocatorImpl;

    invoke-direct {v0}, Lorg/xml/sax/helpers/LocatorImpl;-><init>()V

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    return-void
.end method


# virtual methods
.method public finish()V
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->finalized:Z

    if-nez v0, :cond_c

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->finalized:Z

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->wrapUp()V

    :cond_c
    return-void
.end method

.method public final getReader()Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    return-object v0
.end method

.method public final getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->finish()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    move-result-object v0

    return-object v0
.end method

.method public final parse(Ljava/lang/String;)V
    .registers 2

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/util/Util;->getInputSource(Ljava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->parse(Lorg/xml/sax/InputSource;)V

    return-void
.end method

.method public parse(Ljavax/xml/transform/Source;)V
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootIncludedSchemaState;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->schemaHead(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootIncludedSchemaState;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    invoke-virtual {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->switchSource(Ljavax/xml/transform/Source;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    return-void
.end method

.method public parse(Lorg/xml/sax/InputSource;)V
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootIncludedSchemaState;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->schemaHead(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootIncludedSchemaState;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    invoke-virtual {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->switchSource(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    return-void
.end method
