###### Class com.ctc.wstx.shaded.msv_core.verifier.jarv.XSFactoryImpl (com.ctc.wstx.shaded.msv_core.verifier.jarv.XSFactoryImpl)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/XSFactoryImpl;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public parse(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->factory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-static {p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->parse(Lorg/xml/sax/InputSource;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    move-result-object p1

    return-object p1
.end method
