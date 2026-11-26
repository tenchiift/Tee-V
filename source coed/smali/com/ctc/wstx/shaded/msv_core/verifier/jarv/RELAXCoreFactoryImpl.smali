###### Class com.ctc.wstx.shaded.msv_core.verifier.jarv.RELAXCoreFactoryImpl (com.ctc.wstx.shaded.msv_core.verifier.jarv.RELAXCoreFactoryImpl)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXCoreFactoryImpl;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public parse(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->factory:Ljavax/xml/parsers/SAXParserFactory;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;-><init>()V

    invoke-static {p1, v0, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->parse(Lorg/xml/sax/InputSource;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    move-result-object p1

    return-object p1
.end method
