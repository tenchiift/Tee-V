###### Class com.ctc.wstx.shaded.msv_core.verifier.jarv.RELAXNGFactoryImpl (com.ctc.wstx.shaded.msv_core.verifier.jarv.RELAXNGFactoryImpl)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXNGFactoryImpl;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;


# static fields
.field private static final PROP_NAME:Ljava/lang/String; = "datatypeLibraryFactory"


# instance fields
.field private datatypeLibraryFactory:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXNGFactoryImpl;->datatypeLibraryFactory:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;

    return-void
.end method


# virtual methods
.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    const-string v0, "datatypeLibraryFactory"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXNGFactoryImpl;->datatypeLibraryFactory:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;

    return-object p1

    :cond_b
    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public parse(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->factory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-direct {v0, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)V

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXNGFactoryImpl;->datatypeLibraryFactory:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;

    if-eqz p2, :cond_e

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->setDatatypeLibraryFactory(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;)V

    :cond_e
    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Lorg/xml/sax/InputSource;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object p1

    return-object p1
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    const-string v0, "datatypeLibraryFactory"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    check-cast p2, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXNGFactoryImpl;->datatypeLibraryFactory:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;

    return-void

    :cond_d
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->setProperty(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
