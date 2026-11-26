###### Class com.ctc.wstx.msv.W3CSchemaFactory (com.ctc.wstx.msv.W3CSchemaFactory)
.class public Lcom/ctc/wstx/msv/W3CSchemaFactory;
.super Lcom/ctc/wstx/msv/BaseSchemaFactory;


# instance fields
.field protected final mDummyController:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "http://www.w3.org/2001/XMLSchema"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/msv/BaseSchemaFactory;-><init>(Ljava/lang/String;)V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/util/IgnoreController;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/IgnoreController;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/msv/W3CSchemaFactory;->mDummyController:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;

    return-void
.end method


# virtual methods
.method public loadSchema(Lorg/xml/sax/InputSource;Ljava/lang/Object;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {}, Lcom/ctc/wstx/msv/BaseSchemaFactory;->getSaxFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    new-instance v1, Lcom/ctc/wstx/msv/BaseSchemaFactory$MyGrammarController;

    invoke-direct {v1}, Lcom/ctc/wstx/msv/BaseSchemaFactory$MyGrammarController;-><init>()V

    invoke-static {p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->parse(Lorg/xml/sax/InputSource;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    move-result-object p1

    if-nez p1, :cond_32

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Failed to load W3C Schema from \'"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "\'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, v1, Lcom/ctc/wstx/msv/BaseSchemaFactory$MyGrammarController;->mErrorMsg:Ljava/lang/String;

    if-eqz p2, :cond_2c

    const-string v0, ": "

    invoke-static {p1, v0, p2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_2c
    new-instance p2, Ljavax/xml/stream/XMLStreamException;

    invoke-direct {p2, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_32
    new-instance p2, Lcom/ctc/wstx/msv/W3CSchema;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/msv/W3CSchema;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;)V

    return-object p2
.end method
